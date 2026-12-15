// hoboHUD's textures are uncompressed BGRA8888 VTFs (one frame, no mipmaps), so recolouring is a
// pass over the pixels with the header kept as it is.

import { hex2rgb } from './settings.js?v=cb20e60093';

// hoboHUD's own colours, as drawn into its textures
const SRC = {
  accent: [216, 64, 64], blu: [88, 128, 152], panel: [54, 50, 45], outline: [236, 227, 203],
  dim: [104, 100, 97], white: [255, 255, 255], black: [0, 0, 0],
};
const KEYS = Object.keys(SRC);
const PAIRS = [];
for (let i = 0; i < KEYS.length; i++) for (let j = i + 1; j < KEYS.length; j++) PAIRS.push([KEYS[i], KEYS[j]]);
const TOL2 = 11 * 11;     // how far off a pixel may be from a blend of two hoboHUD colours

// the colour each source colour becomes in this texture
function targets(colours, team) {
  return {
    accent: hex2rgb(team === 'red' ? colours.red : colours.accent),
    blu: hex2rgb(colours.blu), panel: hex2rgb(colours.panel), outline: hex2rgb(colours.outline),
    dim: hex2rgb(colours.dim), white: SRC.white, black: SRC.black,
  };
}

// Each pixel is matched to the closest blend of two hoboHUD colours (an outline edge fading into
// the box, the antialiased rim of a red button...) and rebuilt from the same blend of the new
// colours. Pixels that are no such blend are left alone.
function mapper(colours, team, op) {
  const to = targets(colours, team);
  const fillOp = op ? op.fill : 1, outOp = op ? op.outline : 1, scaleA = fillOp !== 1 || outOp !== 1;
  const isOut = new Set(op && op.outlineKeys ? op.outlineKeys : ['outline']);
  const cache = new Map();
  return (r, g, b) => {
    const key = (r << 16) | (g << 8) | b;
    let hit = cache.get(key);
    if (hit !== undefined) return hit;
    let best = TOL2, out = null;
    for (const [ka, kb] of PAIRS) {
      const A = SRC[ka], B = SRC[kb];
      const dx = A[0] - B[0], dy = A[1] - B[1], dz = A[2] - B[2];
      const len2 = dx * dx + dy * dy + dz * dz;
      let t = ((r - B[0]) * dx + (g - B[1]) * dy + (b - B[2]) * dz) / len2;
      t = t < 0 ? 0 : t > 1 ? 1 : t;
      const er = r - (B[0] + t * dx), eg = g - (B[1] + t * dy), eb = b - (B[2] + t * dz);
      const e = er * er + eg * eg + eb * eb;
      if (e < best) {
        best = e;
        let NA = to[ka], NB = to[kb], wa = t, wb = 1 - t, af = 1;
        if (scaleA) {
          // outline (cream) part and fill part fade separately; the colour is what's left of them
          const oa = isOut.has(ka) ? outOp : fillOp, ob = isOut.has(kb) ? outOp : fillOp;
          af = wa * oa + wb * ob;
          if (af > 0) { wa = wa * oa / af; wb = wb * ob / af; }
        }
        // keep the pixel's small difference from the ideal blend (soft edges, noise)
        out = [NB[0] * wb + NA[0] * wa + er, NB[1] * wb + NA[1] * wa + eg, NB[2] * wb + NA[2] * wa + eb]
          .map(v => v < 0 ? 0 : v > 255 ? 255 : Math.round(v));
        out[3] = af;
      }
    }
    // pixels that are no blend of hoboHUD's colours (ringing at a box's inner edge) fade with the fill
    if (!out && scaleA) out = [r, g, b, fillOp];
    hit = out && (out[0] !== r || out[1] !== g || out[2] !== b || out[3] !== 1) ? out : null;
    cache.set(key, hit);
    return hit;
  };
}

export function isDefault(colours) {
  return colours.accent === '#d84040' && colours.red === '#d84040' && colours.blu === '#588098' &&
    colours.panel === '#36322d' && colours.outline === '#ece3cb' && colours.dim === '#68645f';
}

// new VTF bytes with the pixels recoloured
// op: { fill, outline } opacity (0..1) for see-through backgrounds, or none
export function recolourVtf(buf, info, colours, op) {
  const out = new Uint8Array(buf.byteLength);
  out.set(new Uint8Array(buf));
  const opDefault = !op || (op.fill === 1 && op.outline === 1);
  if (isDefault(colours) && opDefault) return out;
  const map = mapper(colours, info.team, opDefault ? null : op);
  const end = info.hsize + info.w * info.h * 4;
  for (let i = info.hsize; i < end; i += 4) {
    if (out[i + 3] === 0) continue;
    const m = map(out[i + 2], out[i + 1], out[i]);      // BGRA
    if (m) { out[i] = m[2]; out[i + 1] = m[1]; out[i + 2] = m[0]; if (m[3] !== 1) out[i + 3] = Math.round(out[i + 3] * m[3]); }
  }
  return out;
}

// VTF bytes -> canvas (for the preview)
export function vtfToCanvas(bytes, info) {
  const c = document.createElement('canvas');
  c.width = info.w; c.height = info.h;
  const ctx = c.getContext('2d');
  const img = ctx.createImageData(info.w, info.h);
  const d = img.data, n = info.w * info.h * 4, o = info.hsize;
  for (let i = 0; i < n; i += 4) {
    d[i] = bytes[o + i + 2]; d[i + 1] = bytes[o + i + 1]; d[i + 2] = bytes[o + i]; d[i + 3] = bytes[o + i + 3];
  }
  ctx.putImageData(img, 0, 0);
  return c;
}
