// Movable HUD blocks: where each one is, and how a move is written into the HUD's .res files.
//
// The page shows plain X / Y (from the top-left, in TF2 units). Behind that, a position is kept as
// { ax, x, ay, y }: ax / ay say which edge (or the centre) x / y count from, the way TF2 writes
// them:  'l' -> "12",  'c' -> "c-143",  'r' -> "r192"  ('t' / 'b' for y; bottom is "r...").
// The anchor is picked from the third of the screen the block is in, so it keeps its place on any
// screen shape.
//
// The normal HUD and TF2's minimal HUD (cl_hud_minmode 1) each have their own positions: the
// minimal ones are written to the *_minmode keys.

export const H = 480;

// mode: 'normal' / 'min' for blocks that only exist in one HUD, absent for blocks in both.
// w / h: the block's size in the preview. x / y: default position.
// targets: the panels that move with it.  opt: only shown while that HUD option is on.
export const BLOCKS = [
  { id: 'topbar', label: 'Timer + team boxes', mode: 'normal', noMvm: true, w: 364, h: 41, x: 'c-181', y: '2', topbar: true,
    hint: 'Moves the KOTH timers too' },
  { id: 'timer', label: 'Timer', mode: 'min', noMvm: true, w: 66, h: 26, x: 'c-33', y: '17', topbar: true,
    hint: 'The minimal HUD hides the team boxes. Moves the KOTH timers too' },
  { id: 'health', label: 'Health', mode: 'normal', w: 95, h: 41, x: 'c-143', y: '393',
    targets: [{ file: 'resource/ui/hudplayerhealth.res', block: 'HudPlayerHealth' }] },
  { id: 'ammo', label: 'Ammo', mode: 'normal', w: 95, h: 41, x: 'c48', y: '393',
    targets: [{ file: 'scripts/hudlayout.res', block: 'HudWeaponAmmo' }] },
  { id: 'minHealth', label: 'Health', mode: 'min', w: 60, h: 20, x: 'c-74', y: 'c-10',
    targets: [{ file: 'resource/ui/hudplayerhealth.res', block: 'HudPlayerHealth' }] },
  { id: 'minAmmo', label: 'Ammo', mode: 'min', w: 52, h: 20, x: 'c14', y: 'c-10',
    targets: [{ file: 'scripts/hudlayout.res', block: 'HudWeaponAmmo' }] },
  { id: 'meter', label: 'Item meter', hint: 'Charge meters for most weapons', w: 90, h: 30, x: 'c-45', y: '400',
    meters: true },
  { id: 'canteen', label: 'MvM canteen', hint: 'Power-up canteen and its hint (Mann vs. Machine)', w: 220, h: 30,
    x: 'c-206', y: '361', game: 'mvm',
    targets: [{ file: 'resource/ui/huditemeffectmeter_powerupbottle.res', block: 'HudItemEffectMeter' }] },
  { id: 'uber', label: 'Uber bar', opt: ['crosshair_uber', 'on'], hint: 'Medic: ubercharge bar by the crosshair',
    w: 40, h: 2, x: 'c-20', y: 'c14',
    targets: [{ file: 'resource/ui/hudmediccharge.res', block: 'HoboUberCrosshairBar' }] },
  { id: 'killstreak', label: 'Killstreak', mode: 'normal', opt: ['killstreak', 'on'], hint: 'Killstreak count',
    w: 34, h: 12, x: 'c-180', y: '407',
    targets: [{ file: 'resource/ui/huditemeffectmeter_killstreak.res', block: 'HudItemEffectMeter' }] },
  { id: 'killfeed', label: 'Killfeed', w: 180, h: 48, x: 'r192', y: '18', killfeed: true,
    hint: 'In the left third its rows line up on the left (set by the normal HUD, used by both)',
    targets: [{ file: 'scripts/hudlayout.res', block: 'HudDeathNotice' }] },
  { id: 'chat', label: 'Chat', w: 220, h: 118, x: '10', y: '250',   // big chat: 250 x 134 (app.js)
    targets: [{ file: 'resource/ui/basechat.res', block: 'HudChat', ypos: '250' }] },
  { id: 'target', label: 'Target name', axes: 'y', hint: 'Who you aim at. TF2 keeps it centred sideways',
    w: 132, h: 24, x: 'c-66', y: '252',
    targets: [{ file: 'scripts/hudlayout.res', block: 'CMainTargetID' }] },
  { id: 'healer', label: 'Healer / Healing', axes: 'y', hint: 'Medic pop-up. TF2 keeps it centred sideways',
    w: 132, h: 24, x: 'c-66', y: '294',
    targets: [{ file: 'scripts/hudlayout.res', block: 'CSecondaryTargetID' }] },
];
// Mann vs. Machine only (the preview's MvM view). The ready-up parts sit in a 500-wide panel centred
// on the screen, so they count from the centre and stay within it (inX: -250..250).
BLOCKS.push(
  { id: 'mvmWave', label: 'Wave bar', game: 'mvm', w: 200, h: 35, x: 'c-150', y: '2',
    hint: 'Wave count, robot icons and progress',
    targets: [{ file: 'resource/ui/hudmannvsmachinestatus.res', block: 'WaveStatusPanel' }] },
  { id: 'mvmCredits', label: 'Credits', game: 'mvm', w: 60, h: 18, x: '26', y: 'r29',
    targets: [{ file: 'scripts/hudlayout.res', block: 'CurrencyStatusPanel' }] },
  { id: 'mvmReady', label: 'Ready-up hint', game: 'mvm', w: 190, h: 20, x: 'c-95', y: '105', lockAx: 'c', inX: [-250, 250],
    hint: '"Press F4 to ready up", between waves',
    targets: [{ file: 'resource/ui/hudtournament.res', block: 'TournamentInstructionsLabel/if_mvm' },
              { file: 'resource/ui/hudtournament.res', block: 'TournamentReadyHintIcon/if_mvm' }] },
  { id: 'mvmCountdown', label: 'Ready-up countdown', game: 'mvm', w: 40, h: 40, x: 'c-20', y: 'r55', lockAx: 'c', inX: [-250, 250],
    hint: 'Counts down once everyone is ready',
    targets: [{ file: 'resource/ui/hudtournament.res', block: 'CountdownBG/if_mvm' },
              { file: 'resource/ui/hudtournament.res', block: 'CountdownLabel/if_mvm' }] },
  { id: 'mvmBoss', label: 'Boss health bar', game: 'mvm', w: 200, h: 50, x: 'c-100', y: '42',
    hint: 'Tanks and bosses (Halloween bosses use it too)',
    targets: [{ file: 'scripts/hudlayout.res', block: 'HudBossHealth' }] },
);
export const byId = Object.fromEntries(BLOCKS.map(b => [b.id, b]));

// blocks shown for a HUD mode, given which HUD options are on
export function blocksFor(mode, optOn = () => true, game = 'normal') {
  return BLOCKS.filter(b => (!b.mode || b.mode === mode) && (!b.opt || optOn(b.opt[0]) === b.opt[1]) &&
    (game === 'mvm' ? !b.noMvm : b.game !== 'mvm'));
}

// the key a block's position is stored under: blocks in both HUDs keep one per mode
export const keyOf = (b, mode) => b.menu ? `${b.id}@${mode}` : (b.mode || mode !== 'min') ? b.id : `${b.id}@min`;
// main menu parts (menu.js) share the position handling
export function registerParts(parts) { for (const p of parts) byId[p.id] = p; }
const isMin = (b, mode) => b.mode === 'min' || (!b.mode && mode === 'min');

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
export function toAbs(a, v, size) { return a === 'c' ? size / 2 + v : a === 'r' || a === 'b' ? size - v : v; }
export function fromAbs(a, abs, size) { return a === 'c' ? abs - size / 2 : a === 'r' || a === 'b' ? size - abs : abs; }

export function defaultPos(b, mode) {
  if (b.defs) return b.defs[mode] || b.defs.flat;
  const x = parse(b.x, 'x'), y = parse(b.y, 'y');
  return { ax: x.a, x: x.v, ay: y.a, y: y.v };
}
export function posOf(state, b, mode) { return (state.positions && state.positions[keyOf(b, mode)]) || defaultPos(b, mode); }

export function rectOf(state, b, W, mode) {
  const p = posOf(state, b, mode);
  return { x: toAbs(p.ax, p.x, W), y: toAbs(p.ay, p.y, H), w: b.w, h: b.h };
}

// the anchors a block gets: whichever third of the screen its centre is in
export function anchorsFor(x, y, w, h, W) {
  const cx = x + w / 2, cy = y + h / 2;
  return { ax: cx < W / 3 ? 'l' : cx > W * 2 / 3 ? 'r' : 'c', ay: cy < H / 3 ? 't' : cy > H * 2 / 3 ? 'b' : 'c' };
}

function same(p, d) {
  return p.ax === d.ax && p.ay === d.ay && Math.round(p.x) === Math.round(d.x) && Math.round(p.y) === Math.round(d.y);
}
export function isMovedKey(state, key) {
  const p = state.positions && state.positions[key];
  if (!p) return false;
  const [id, mode] = key.split('@');
  return !same(p, defaultPos(byId[id], mode));
}
export const isMoved = (state, b, mode) => isMovedKey(state, keyOf(b, mode));

// ---------------------------------------------------------------- reading / writing .res keys
function blockRange(text, name, from = 0, to = text.length) {
  const re = new RegExp(`"${name}"\\s*(?://[^\\n]*\\s*)*\\{`, 'gi');
  re.lastIndex = from;
  const m = re.exec(text);
  if (!m || m.index >= to) return null;
  let i = m.index + m[0].length, depth = 1, inStr = false;
  for (; i < text.length && depth; i++) {
    const ch = text[i];
    if (inStr) { if (ch === '"') inStr = false; continue; }
    if (ch === '"') inStr = true;
    else if (ch === '/' && text[i + 1] === '/') { const nl = text.indexOf('\n', i); i = nl < 0 ? text.length : nl; }
    else if (ch === '{') depth++;
    else if (ch === '}') depth--;
  }
  return { open: m.index + m[0].length, close: i - 1 };
}

// a block, or a block inside a block: 'ObjectiveStatusTimePanel/if_match'
function rangeOf(text, path) {
  let r = { open: 0, close: text.length };
  for (const part of path.split('/')) {
    r = blockRange(text, part, r.open, r.close);
    if (!r) return null;
  }
  return r;
}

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
  const r = rangeOf(text, block);
  if (!r) return null;
  const k = topKeys(text, r).find(e => e.key.toLowerCase() === key.toLowerCase());
  return k ? k.value : null;
}

export function setTopKey(text, block, key, value) {
  const r = rangeOf(text, block);
  if (!r) return text;
  const hits = topKeys(text, r).filter(e => e.key.toLowerCase() === key.toLowerCase());
  if (!hits.length) return text.slice(0, r.open) + `\n\t\t"${key}"\t\t"${value}"` + text.slice(r.open);
  for (const h of hits.reverse()) text = text.slice(0, h.vStart) + value + text.slice(h.vEnd);
  return text;
}

const REF_W = 480 * 16 / 9;   // any width works: offsets stay in the block's own anchor

// move a panel by as much as its block moved (block offset inside the panel stays the same)
function movePanel(text, orig, t, b, pos, min) {
  const def = defaultPos(b);
  const kx = min ? 'xpos_minmode' : 'xpos', ky = min ? 'ypos_minmode' : 'ypos';
  // the panel's default spot: its *_minmode keys in the minimal HUD if it has them
  const oldX = (min && b.mode === 'min' ? getTopKey(orig, t.block, kx) : null) ?? getTopKey(orig, t.block, 'xpos') ?? t.xpos;
  const oldY = (min && b.mode === 'min' ? getTopKey(orig, t.block, ky) : null) ?? getTopKey(orig, t.block, 'ypos') ?? t.ypos;
  if (oldX == null || oldY == null) return text;
  const px = parse(oldX, 'x'), py = parse(oldY, 'y');
  const dX = toAbs(def.ax, def.x, REF_W) - toAbs(px.a, px.v, REF_W);
  const dY = toAbs(def.ay, def.y, H) - toAbs(py.a, py.v, H);
  const nx = toAbs(pos.ax, pos.x, REF_W) - dX, ny = toAbs(pos.ay, pos.y, H) - dY;
  if (b.axes !== 'y') text = setTopKey(text, t.block, kx, fmt(pos.ax, fromAbs(pos.ax, nx, REF_W)));
  text = setTopKey(text, t.block, ky, fmt(pos.ay, fromAbs(pos.ay, ny, H)));
  return text;
}

// killfeed: 628-wide panel; rows hug its right edge (RightJustify 1) or its left edge
function moveKillfeed(text, t, pos, min, leftRows) {
  const b = byId.killfeed;
  const wide = parseFloat(getTopKey(text, t.block, 'wide')) || 628;
  const blockLeft = toAbs(pos.ax, pos.x, REF_W);
  const panelLeft = leftRows ? blockLeft : blockLeft + b.w - wide;
  text = setTopKey(text, t.block, min ? 'xpos_minmode' : 'xpos', fmt(pos.ax, fromAbs(pos.ax, panelLeft, REF_W)));
  text = setTopKey(text, t.block, min ? 'ypos_minmode' : 'ypos', fmt(pos.ay, pos.y));
  if (!min) text = setTopKey(text, t.block, 'RightJustify', leftRows ? '0' : '1');
  return text;
}

// timer + team boxes: the timer panel, the team strip and the KOTH timers shift together
function moveTopBar(path, text, b, pos, min) {
  const def = defaultPos(b);
  const dx = Math.round(toAbs(pos.ax, pos.x, REF_W) - toAbs(def.ax, def.x, REF_W));
  const dy = Math.round(toAbs(pos.ay, pos.y, H) - toAbs(def.ay, def.y, H));
  const sfx = min ? '_minmode' : '';
  const c = v => `c${v}`;
  if (/resource\/ui\/hudmatchstatus\.res$/i.test(path)) {
    text = setTopKey(text, 'ObjectiveStatusTimePanel', 'xpos' + sfx, c(-55 + dx));
    text = setTopKey(text, 'ObjectiveStatusTimePanel', 'ypos' + sfx, `${dy}`);
    text = setTopKey(text, 'ObjectiveStatusTimePanel/if_match', 'xpos' + sfx, c(-65 + dx));
    text = setTopKey(text, 'ObjectiveStatusTimePanel/if_match', 'ypos' + sfx, `${dy}`);
    if (!min) {
      text = setTopKey(text, 'TeamStatus', 'xpos', `${dx}`);
      text = setTopKey(text, 'TeamStatus', 'ypos', `${dy}`);
    }
  }
  if (/scripts\/hudlayout\.res$/i.test(path)) {
    text = setTopKey(text, 'HudKothTimeStatus', 'xpos' + sfx, c(-100 + dx));
    text = setTopKey(text, 'HudKothTimeStatus', 'ypos' + sfx, `${dy}`);
  }
  return text;
}

const METER = /resource\/ui\/huditemeffectmeter[a-z_]*\.res$/i;

// all position edits for one file. A block that exists in both HUDs and was moved in either gets
// both its normal and its minimal keys written, so moving it in one HUD doesn't move it in the other.
export function applyPositions(path, text, state) {
  const orig = text;
  const leftRows = posOf(state, byId.killfeed, 'normal').ax === 'l';
  for (const b of BLOCKS) {
    if (b.id === 'timer') continue;                       // written together with 'topbar'
    if (b.topbar) {                                       // same panels, normal + minimal keys
      if (!isMoved(state, b, 'normal') && !isMoved(state, byId.timer, 'min')) continue;
      text = moveTopBar(path, text, b, posOf(state, b, 'normal'), false);
      text = moveTopBar(path, text, byId.timer, posOf(state, byId.timer, 'min'), true);
      continue;
    }
    const modes = b.mode ? [b.mode] : ['normal', 'min'];
    const moved = modes.some(m => isMoved(state, b, m));
    if (!moved && !(b.killfeed && leftRows)) continue;
    if (b.meters) {
      if (!METER.test(path) || /killstreak/i.test(path)) continue;
      // only meters at the default spot move (heads, organs... sit elsewhere)
      if (getTopKey(orig, 'HudItemEffectMeter', 'xpos') !== b.x || getTopKey(orig, 'HudItemEffectMeter', 'ypos') !== b.y) continue;
    }
    for (const mode of modes) {
      const pos = posOf(state, b, mode), min = isMin(b, mode);
      if (b.meters) { text = movePanel(text, orig, { block: 'HudItemEffectMeter' }, b, pos, min); continue; }
      for (const t of b.targets) {
        if (!path.toLowerCase().endsWith(t.file.toLowerCase())) continue;
        text = b.killfeed ? moveKillfeed(text, t, pos, min, leftRows) : movePanel(text, orig, t, b, pos, min);
      }
    }
  }
  return text;
}
