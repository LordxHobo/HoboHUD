// Text edits on hoboHUD's .res / .txt files.

import { literalMap, SIZES, hex2rgb, BACKGROUNDS } from './settings.js?v=3a7402d729';

// ---- text in / out (TF2 files are UTF-8, a few stock copies are UTF-16 with a BOM)
export function decodeText(buf) {
  const b = new Uint8Array(buf);
  if (b[0] === 0xff && b[1] === 0xfe) return { text: new TextDecoder('utf-16le').decode(b.subarray(2)), utf16: true };
  return { text: new TextDecoder('utf-8').decode(b), utf16: false };
}
export function encodeText(text, utf16) {
  if (!utf16) return new TextEncoder().encode(text);
  const out = new Uint8Array(2 + text.length * 2);
  out[0] = 0xff; out[1] = 0xfe;
  for (let i = 0; i < text.length; i++) { const c = text.charCodeAt(i); out[2 + i * 2] = c & 255; out[3 + i * 2] = c >> 8; }
  return out;
}

// ---- colours: every quoted "R G B" / "R G B A" that is one of hoboHUD's colours
const RGB = /"(\s*)(\d{1,3})\s+(\d{1,3})\s+(\d{1,3})((?:\s+\d{1,3})?)(\s*)"/g;
export function recolourText(text, colours) {
  const map = literalMap(colours);
  return text.replace(RGB, (all, a, r, g, b, alpha, z) => {
    const to = map[`${+r} ${+g} ${+b}`];
    return to ? `"${a}${to.join(' ')}${alpha}${z}"` : all;
  });
}

// a named colour in a scheme's Colors block:  "HoboWhite"  "255 255 255 255"
export function setNamedColour(text, name, rgb) {
  const re = new RegExp(`("${name}"\\s+")(\\d+\\s+\\d+\\s+\\d+)((?:\\s+\\d+)?")`, 'g');
  return text.replace(re, (all, a, _, z) => a + rgb.join(' ') + z);
}

// ---- blocks:  "Name" { ... }   -> [start of '{', index after matching '}']
function blockRange(text, name, from = 0) {
  const re = new RegExp(`"${name}"[^{"\\n]*(?://[^\\n]*)?\\s*\\{`, 'g');
  re.lastIndex = from;
  const m = re.exec(text);
  if (!m) return null;
  let i = m.index + m[0].length, depth = 1, inStr = false;
  for (; i < text.length && depth; i++) {
    const ch = text[i];
    if (inStr) { if (ch === '"') inStr = false; continue; }
    if (ch === '"') inStr = true;
    else if (ch === '/' && text[i + 1] === '/') { const nl = text.indexOf('\n', i); i = nl < 0 ? text.length : nl; }
    else if (ch === '{') depth++;
    else if (ch === '}') depth--;
  }
  return [m.index, i];
}

// default "tall" of each font, read from clientscheme.res (first value in the font's block)
export function fontTalls(scheme) {
  const out = {};
  for (const g of SIZES) for (const f of g.fonts) {
    const r = blockRange(scheme, f);
    if (!r) continue;
    const m = /"tall"\s+"(\d+)"/.exec(scheme.slice(r[0], r[1]));
    if (m) out[f] = +m[1];
  }
  return out;
}

// scale every "tall" (and tall_minmode / _hidef ...) inside each font's block
export function scaleFonts(scheme, sizes) {
  for (const g of SIZES) {
    const pct = sizes[g.id];
    if (!pct || pct === 100) continue;
    for (const f of g.fonts) {
      const r = blockRange(scheme, f);
      if (!r) continue;
      const block = scheme.slice(r[0], r[1]).replace(/("tall[a-z_]*"\s+")(\d+)(")/g,
        (all, a, v, z) => a + Math.max(1, Math.round(+v * pct / 100)) + z);
      scheme = scheme.slice(0, r[0]) + block + scheme.slice(r[1]);
    }
  }
  return scheme;
}

// point the schemes at an uploaded font:  "name" "Daydream" -> family,  font file path -> new file
export function swapFont(text, schemeName, oldFile, family, newFile) {
  text = text.replace(new RegExp(`("name"\\s+")${schemeName}(")`, 'g'), `$1${family}$2`);
  return text.replace(new RegExp(`("font"\\s+"resource/fonts/)${oldFile.replace('.', '\\.')}(")`, 'g'), `$1${newFile}$2`);
}

// 4K: stock-sized backpack item pictures
export function backpack4k(text) {
  return text
    .replace(/("model_xpos"\s+")6(")/, '$110$2')
    .replace(/("model_ypos"\s+")4(")/, '$16$2')
    .replace(/("model_wide"\s+")58(")/, '$150$2')
    .replace(/("model_tall"\s+")41(")/, '$135$2');
}

// low-health flash (hudanimations) and charge bars use named colours shared with other things:
// only those lines are changed
export function lowHealthAndCharge(path, text, colours) {
  if (/scripts\/hudanimations_tf\.txt$/i.test(path) && colours.lowhp !== '#d84040') {
    const rgb = hex2rgb(colours.lowhp).join(' ') + ' 255';
    text = text.replace(/(Animate\s+(?:HoboMiniHealth|PlayerStatusHealthValue)\s+FgColor\s+)"HoboRed"/g, `$1"${rgb}"`);
  }
  if (/resource\/ui\/(hudmediccharge|huddemomancharge|hudbowcharge)\.res$/i.test(path) && colours.charge !== '#ffffff') {
    const rgb = hex2rgb(colours.charge).join(' ') + ' 255';
    text = text.replace(/("fgcolor_override"\s+")HoboWhite(")/g, `$1${rgb}$2`);
  }
  return text;
}

// see-through text backgrounds kept in .res files: scale the alpha of that colour
export function backgroundAlpha(path, text, backgrounds) {
  for (const b of BACKGROUNDS) {
    const v = backgrounds && backgrounds[b.id];
    if (!b.res || !v || v.fill === 100) continue;
    for (const [file, key] of b.res) {
      if (!path.toLowerCase().endsWith(file.toLowerCase())) continue;
      const re = new RegExp(`("${key}"\\s+")(\\d+\\s+\\d+\\s+\\d+)\\s+(\\d+)(")`, 'g');
      text = text.replace(re, (all, a, rgb, alpha, z) => `${a}${rgb} ${Math.round(+alpha * v.fill / 100)}${z}`);
    }
  }
  return text;
}
