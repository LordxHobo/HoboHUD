// Movable HUD blocks: where each one is, and how a move is written into the HUD's .res files.
//
// A position is { ax, x, ay, y }: ax / ay say which edge (or the centre) x / y count from, the way
// TF2 writes them:  ax 'l' -> "12",  'c' -> "c-143",  'r' -> "r192"  (and the same for y, where
// 'b' (bottom) is written "r...").  So a block keeps its place on any screen shape.

export const H = 480;

// rect: size of the visible block in the preview (TF2 units). x / y: its default position.
// targets: the panels in the HUD files that move with it.
// mode: 'normal' (box HUD only), 'min' (TF2's minimal HUD only, written to the *_minmode keys), or both.
export const BLOCKS = [
  { id: 'health', label: 'Health', mode: 'normal', w: 95, h: 41, x: 'c-143', y: '393',
    targets: [{ file: 'resource/ui/hudplayerhealth.res', block: 'HudPlayerHealth' }] },
  { id: 'ammo', label: 'Ammo', mode: 'normal', w: 95, h: 41, x: 'c48', y: '393',
    targets: [{ file: 'scripts/hudlayout.res', block: 'HudWeaponAmmo' }] },
  // minimal HUD: health number right-aligned 14 left of the crosshair, ammo 14 right of it
  { id: 'minHealth', label: 'Health', mode: 'min', w: 60, h: 20, x: 'c-74', y: 'c-10',
    targets: [{ file: 'resource/ui/hudplayerhealth.res', block: 'HudPlayerHealth', minmode: true }] },
  { id: 'minAmmo', label: 'Ammo', mode: 'min', w: 52, h: 20, x: 'c14', y: 'c-10',
    targets: [{ file: 'scripts/hudlayout.res', block: 'HudWeaponAmmo', minmode: true }] },
  { id: 'meter', label: 'Item meter', hint: 'Charge meters for most weapons', w: 90, h: 30, x: 'c-45', y: '400',
    meters: true },   // every huditemeffectmeter*.res that sits at the default spot
  { id: 'killfeed', label: 'Killfeed', hint: 'In the left third, rows line up on the left', w: 180, h: 48, x: 'r192', y: '18',
    killfeed: true, targets: [{ file: 'scripts/hudlayout.res', block: 'HudDeathNotice' }] },
  { id: 'chat', label: 'Chat', w: 250, h: 134, x: '10', y: '250',
    targets: [{ file: 'resource/ui/basechat.res', block: 'HudChat', ypos: '250' }] },
  { id: 'target', label: 'Target name', hint: 'Who you aim at. TF2 keeps it centred sideways', axes: 'y',
    w: 132, h: 24, x: 'c-66', y: '252',
    targets: [{ file: 'scripts/hudlayout.res', block: 'CMainTargetID' }] },
  { id: 'healer', label: 'Healer / Healing', hint: 'Medic pop-up. TF2 keeps it centred sideways', axes: 'y',
    w: 132, h: 24, x: 'c-66', y: '294',
    targets: [{ file: 'scripts/hudlayout.res', block: 'CSecondaryTargetID' }] },
];
export const byId = Object.fromEntries(BLOCKS.map(b => [b.id, b]));
export const blocksFor = mode => BLOCKS.filter(b => !b.mode || b.mode === mode);

// ---- position strings
export function parse(s, axis) {
  s = String(s).trim();
  const a = s[0] === 'c' ? 'c' : s[0] === 'r' ? (axis === 'y' ? 'b' : 'r') : (axis === 'y' ? 't' : 'l');
  const v = parseFloat(a === 'l' || a === 't' ? s : s.slice(1)) || 0;
  return { a, v };
}
export function fmt(a, v) {
  v = Math.round(v);
  return a === 'c' ? `c${v}` : a === 'r' || a === 'b' ? `r${v}` : `${v}`;
}
// anchored value -> distance from the left / top edge, on a screen W (or H) wide
export function toAbs(a, v, size) { return a === 'c' ? size / 2 + v : a === 'r' || a === 'b' ? size - v : v; }
export function fromAbs(a, abs, size) { return a === 'c' ? abs - size / 2 : a === 'r' || a === 'b' ? size - abs : abs; }

export function defaultPos(b) {
  const x = parse(b.x, 'x'), y = parse(b.y, 'y');
  return { ax: x.a, x: x.v, ay: y.a, y: y.v };
}
export function posOf(state, b) { return (state.positions && state.positions[b.id]) || defaultPos(b); }

// block rect (absolute) on a W x H screen
export function rectOf(state, b, W) {
  const p = posOf(state, b);
  return { x: toAbs(p.ax, p.x, W), y: toAbs(p.ay, p.y, H), w: b.w, h: b.h };
}

// the anchor a block gets after a drag: whichever third of the screen its centre is in
export function anchorsFor(x, y, w, h, W) {
  const cx = x + w / 2, cy = y + h / 2;
  return { ax: cx < W / 3 ? 'l' : cx > W * 2 / 3 ? 'r' : 'c', ay: cy < H / 3 ? 't' : cy > H * 2 / 3 ? 'b' : 'c' };
}

export function isMoved(state, id) {
  const p = state.positions && state.positions[id];
  if (!p) return false;
  const d = defaultPos(byId[id]);
  return p.ax !== d.ax || p.ay !== d.ay || Math.round(p.x) !== Math.round(d.x) || Math.round(p.y) !== Math.round(d.y);
}

// ---------------------------------------------------------------- writing into the files
function blockRange(text, name) {
  const re = new RegExp(`"${name}"\\s*(?://[^\\n]*\\s*)*\\{`, 'i');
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
  return { open: m.index + m[0].length, close: i - 1 };   // inside: text[open .. close)
}

// keys directly inside a block (not in its sub-blocks): [{ key, value, vStart, vEnd }]
function topKeys(text, r) {
  const out = [];
  const tok = /"([^"]*)"|\{|\}|\/\/[^\n]*/g;
  tok.lastIndex = r.open;
  let depth = 0, pendingKey = null, m;
  while ((m = tok.exec(text)) && m.index < r.close) {
    const t = m[0];
    if (t.startsWith('//')) continue;
    if (t === '{') { depth++; pendingKey = null; continue; }
    if (t === '}') { depth--; pendingKey = null; continue; }
    if (depth !== 0) continue;
    if (pendingKey === null) pendingKey = { key: m[1] };
    else { out.push({ key: pendingKey.key, value: m[1], vStart: m.index + 1, vEnd: m.index + 1 + m[1].length }); pendingKey = null; }
  }
  return out;
}

export function getTopKey(text, block, key) {
  const r = blockRange(text, block);
  if (!r) return null;
  const k = topKeys(text, r).find(e => e.key.toLowerCase() === key.toLowerCase());
  return k ? k.value : null;
}

// set "key" "value" directly inside a block (every copy of the key at that level); add it if missing
export function setTopKey(text, block, key, value) {
  const r = blockRange(text, block);
  if (!r) return text;
  const hits = topKeys(text, r).filter(e => e.key.toLowerCase() === key.toLowerCase());
  if (!hits.length) return text.slice(0, r.open) + `\n\t\t"${key}"\t\t"${value}"` + text.slice(r.open);
  for (const h of hits.reverse()) text = text.slice(0, h.vStart) + value + text.slice(h.vEnd);
  return text;
}

const REF_W = 480 * 16 / 9;   // any width works: every offset below is kept in the block's own anchor

// move one panel by the same amount its block moved, writing it in the block's new anchors
function movePanel(text, t, b, pos, def) {
  const kx = t.minmode ? 'xpos_minmode' : 'xpos', ky = t.minmode ? 'ypos_minmode' : 'ypos';
  const oldX = getTopKey(text, t.block, kx) ?? t.xpos, oldY = getTopKey(text, t.block, ky) ?? t.ypos;
  if (oldX == null || oldY == null) return text;
  const px = parse(oldX, 'x'), py = parse(oldY, 'y');
  const dX = toAbs(def.ax, def.x, REF_W) - toAbs(px.a, px.v, REF_W);     // block offset inside the panel
  const dY = toAbs(def.ay, def.y, H) - toAbs(py.a, py.v, H);
  const nx = toAbs(pos.ax, pos.x, REF_W) - dX, ny = toAbs(pos.ay, pos.y, H) - dY;
  if (b.axes !== 'y') text = setTopKey(text, t.block, kx, fmt(pos.ax, fromAbs(pos.ax, nx, REF_W)));
  text = setTopKey(text, t.block, ky, fmt(pos.ay, fromAbs(pos.ay, ny, H)));
  return text;
}

const METER = /resource\/ui\/huditemeffectmeter[a-z_]*\.res$/i;

// all position edits for one file
export function applyPositions(path, text, state) {
  for (const b of BLOCKS) {
    if (!isMoved(state, b.id)) continue;
    const pos = posOf(state, b), def = defaultPos(b);
    if (b.meters) {
      if (!METER.test(path) || /killstreak/i.test(path)) continue;
      const x = getTopKey(text, 'HudItemEffectMeter', 'xpos'), y = getTopKey(text, 'HudItemEffectMeter', 'ypos');
      if (x !== b.x || y !== b.y) continue;      // meters that sit elsewhere (heads, organs...) stay put
      text = movePanel(text, { block: 'HudItemEffectMeter' }, b, pos, def);
      continue;
    }
    for (const t of b.targets) {
      if (!path.toLowerCase().endsWith(t.file.toLowerCase())) continue;
      if (b.killfeed) text = moveKillfeed(text, t, pos);
      else text = movePanel(text, t, b, pos, def);
    }
  }
  return text;
}

// killfeed panel is 628 wide; rows hug its right edge (RightJustify 1) or its left edge
function moveKillfeed(text, t, pos) {
  const b = byId.killfeed;
  const wide = parseFloat(getTopKey(text, t.block, 'wide')) || 628;
  const left = pos.ax === 'l';
  const blockLeft = toAbs(pos.ax, pos.x, REF_W);
  const panelLeft = left ? blockLeft : blockLeft + b.w - wide;
  text = setTopKey(text, t.block, 'xpos', fmt(pos.ax, fromAbs(pos.ax, panelLeft, REF_W)));
  text = setTopKey(text, t.block, 'ypos', fmt(pos.ay, pos.y));
  return setTopKey(text, t.block, 'RightJustify', left ? '0' : '1');
}
