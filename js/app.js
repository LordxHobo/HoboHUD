import { COLOURS, SIZES, SIZE_MIN, SIZE_MAX, FONTS, BACKGROUNDS, texOpacity, defaults, hex2rgb } from './settings.js?v=6fbc46bde6';
import { decodeText, encodeText, recolourText, setNamedColour, fontTalls, scaleFonts, swapFont, backpack4k, lowHealthAndCharge, backgroundAlpha } from './patch.js?v=6fbc46bde6';
import { recolourVtf } from './vtf.js?v=6fbc46bde6';
import { fontFamily, fontMetrics } from './fontname.js?v=6fbc46bde6';
import { Preview } from './preview.js?v=6fbc46bde6';
import { LABELS, hidden as hiddenOptions, choiceOf, optionEdits, insertBases } from './options.js?v=6fbc46bde6';
import { MENU_PARTS, layoutOf, setMenuDefaults, movedText, rewriteCfg } from './menu.js?v=6fbc46bde6';
import { registerParts, BLOCKS, byId, blocksFor, keyOf, H, posOf, toAbs, fromAbs, anchorsFor, fmt, isMoved, isMovedKey, applyPositions } from './layout.js?v=6fbc46bde6';

const HUD = 'hud/hoboHUD/';
const STORE = 'hobohud-customizer-v1';
const $ = s => document.querySelector(s);

let manifest, preview, talls = {};
const fonts = { head: null, body: null };   // { family, file, buf } of uploaded fonts (this visit only)
let state = load();

const groupOf = {};
for (const g of SIZES) for (const f of g.fonts) groupOf[f] = g.id;

// ------------------------------------------------------------------ settings, kept in this browser
function load() {
  const d = defaults();
  try {
    const s = JSON.parse(localStorage.getItem(STORE) || 'null');
    if (s) return { format: s.format || d.format, colours: { ...d.colours, ...s.colours }, sizes: { ...d.sizes, ...s.sizes },
                    positions: s.positions || {}, mode: s.mode || 'normal', options: s.options || {},
                    videos: s.videos !== false, backgrounds: s.backgrounds || {} };
  } catch { /* storage unavailable */ }
  return d;
}
function save() {
  try {
    localStorage.setItem(STORE, JSON.stringify(shareable()));
  } catch { /* ignore */ }
}
// everything the page remembers / shares (not uploaded fonts)
function shareable() {
  const { format, colours, sizes, positions, mode, options, videos, backgrounds } = state;
  return { format, colours, sizes, positions, mode, options, videos: videos !== false, backgrounds: backgrounds || {} };
}
// grid and snap: a viewing aid kept in this browser only (not part of shared settings)
const GRID_STORE = 'hobohud-grid';
const grid = (() => {
  try { return { on: false, size: 10, snap: false, parts: false, ...JSON.parse(localStorage.getItem(GRID_STORE) || '{}') }; }
  catch { return { on: false, size: 10, snap: false, parts: false }; }
})();
function saveGrid() { try { localStorage.setItem(GRID_STORE, JSON.stringify(grid)); } catch {} }
// move a part's start (x, length w) so whichever of its start, middle or end is closest to a grid
// line lands on it; lines run every `size` units from `origin` (screen centre sideways, top downwards)
function snapAxis(v, w, origin, size) {
  let best = v, gap = Infinity;
  for (const off of [0, w / 2, w]) {
    const p = v + off, q = origin + Math.round((p - origin) / size) * size;
    if (Math.abs(q - p) < gap) { gap = Math.abs(q - p); best = q - off; }
  }
  return Math.round(best);
}
// snap a part's start v (length w) to the nearest of `targets` with its start, middle or end, if one
// is within `reach` units; returns [new start, line it snapped to] or null
function snapToTargets(v, w, targets, reach) {
  let best = null, gap = reach;
  for (const off of [0, w / 2, w]) for (const t of targets) {
    const d = Math.abs(t - (v + off));
    if (d <= gap) { gap = d; best = [Math.round(t - off), t]; }
  }
  return best;
}
const ui = { selected: null, showBlocks: false, guides: [], view: 'hud', hp: 'normal', menuCtx: 'menu', game: 'normal' };

async function fetchBytes(path) {
  const r = await fetch(HUD + path + (manifest && manifest.build ? `?v=${manifest.build}` : ''));
  if (!r.ok) throw new Error(`${path}: ${r.status}`);
  return r.arrayBuffer();
}

// ------------------------------------------------------------------ preview
let queued = false;
function redraw() {
  // the chat box is smaller with the small chat option (hoboHUD basechat.res / chat_size option)
  const big = manifest && optOn('chat_size') === 'big';
  byId.chat.w = big ? 250 : 220; byId.chat.h = big ? 134 : 118;
  if (queued) return;
  queued = true;
  requestAnimationFrame(() => {
    queued = false;
    fitCanvas();
    preview.draw({ colours: state.colours, sizes: state.sizes, talls, groupOf,
                   mode: state.mode || 'normal', positions: state.positions || {},
                   teamStatus: choiceOf(manifest, state.options, 'team_status') !== 'off',
                   chatTall: choiceOf(manifest, state.options, 'chat_font') === 'big' ? 14 : 11,
                   selected: ui.selected, showBlocks: ui.showBlocks, grid: grid.on ? grid.size : 0, guides: ui.guides,
                   view: ui.view, hp: ui.hp, optOn, menuBg: optOn('menu_bg'), game: ui.game,
                   menuCtx: ui.menuCtx, menuLayout: layoutOf(optOn('menu_bg')), menuBlocks: currentBlocks(),
                   fonts: { head: fonts.head, body: fonts.body }, backgrounds: state.backgrounds || {} });
  });
}
function changed() { save(); redraw(); }
// fit the preview into the room its box has (when the page is laid out to fit the window)
function fitCanvas() {
  const cv = $('#preview'), wrap = cv.parentElement;
  if (getComputedStyle(wrap).display !== 'flex') { cv.style.width = ''; return; }
  const aspect = preview.aspect || 16 / 9;
  const w = Math.floor(Math.min(wrap.clientWidth, wrap.clientHeight * aspect));
  cv.style.width = Math.max(200, w - 2) + 'px';
}

// ------------------------------------------------------------------ controls
function seg(id, key, onPick) {
  const el = $(id);
  el.addEventListener('click', e => {
    const b = e.target.closest('button'); if (!b) return;
    el.querySelectorAll('button').forEach(x => x.classList.toggle('on', x === b));
    onPick(b.dataset[key]);
  });
  return el;
}
function setSeg(id, key, value) {
  $(id).querySelectorAll('button').forEach(b => b.classList.toggle('on', b.dataset[key] === value));
}

function buildColours() {
  const box = $('#colours'); box.innerHTML = '';
  let group = null;
  for (const c of COLOURS) {
    if (c.group !== group) {
      group = c.group;
      const h = document.createElement('div'); h.className = 'group-head'; h.textContent = group;
      box.appendChild(h);
    }
    const row = document.createElement('div'); row.className = 'row';
    row.innerHTML = `<label for="col-${c.id}">${c.label}<span class="hint">${c.hint}</span></label>
                     <input type="color" id="col-${c.id}" value="${state.colours[c.id]}">`;
    row.querySelector('input').addEventListener('input', e => { state.colours[c.id] = e.target.value; changed(); });
    box.appendChild(row);
  }
}

function buildSizes() {
  const box = $('#sizes'); box.innerHTML = '';
  for (const s of SIZES) {
    const base = talls[s.fonts[0]];
    const row = document.createElement('div'); row.className = 'size-row'; row.id = `sizerow-${s.id}`;
    row.innerHTML = `<div class="head"><label for="size-${s.id}">${s.label}</label><span></span></div>
                     <input type="range" id="size-${s.id}" min="${SIZE_MIN}" max="${SIZE_MAX}" step="5" value="${state.sizes[s.id]}">`;
    const out = row.querySelector('.head span'), input = row.querySelector('input');
    const show = () => {
      const pct = +input.value;
      out.textContent = `${pct}%` + (base ? ` · size ${Math.max(1, Math.round(base * pct / 100))}` : '');
    };
    input.addEventListener('input', () => { state.sizes[s.id] = +input.value; show(); changed(); });
    show();
    box.appendChild(row);
  }
}

// load a font file into the preview and the zip
async function useFont(id, buf, ext) {
  const family = fontFamily(buf);
  const face = new FontFace(`hobo-${id}`, buf);
  await face.load();
  document.fonts.add(face);
  fonts[id] = { family, buf, metrics: fontMetrics(buf), file: `${family.replace(/[^A-Za-z0-9 _-]/g, '').trim() || id}.${ext}` };
}

// uploaded fonts are kept in this browser (IndexedDB: font files are too big for localStorage).
// Like the other settings they stay on this device; share links and settings files don't carry them.
const fontStore = (() => {
  let dbp = null;
  const db = () => dbp || (dbp = new Promise((res, rej) => {
    const r = indexedDB.open('hobohud-customizer', 1);
    r.onupgradeneeded = () => r.result.createObjectStore('fonts');
    r.onsuccess = () => res(r.result);
    r.onerror = () => rej(r.error);
  }));
  const tx = async (mode, fn) => {
    try {
      const d = await db();
      return await new Promise((res, rej) => {
        const t = d.transaction('fonts', mode), req = fn(t.objectStore('fonts'));
        t.oncomplete = () => res(req && req.result);
        t.onerror = () => rej(t.error);
      });
    } catch { return undefined; }     // private mode / storage blocked: fonts just aren't remembered
  };
  return {
    put: (id, v) => tx('readwrite', s => s.put(v, id)),
    get: id => tx('readonly', s => s.get(id)),
    del: id => tx('readwrite', s => s.delete(id)),
  };
})();

async function restoreFonts() {
  for (const f of FONTS) {
    const saved = await fontStore.get(f.id);
    if (!saved || !saved.buf) continue;
    try { await useFont(f.id, saved.buf, saved.ext || 'ttf'); } catch { fontStore.del(f.id); }
  }
}

function buildFonts() {
  const box = $('#fonts'); box.innerHTML = '';
  for (const f of FONTS) {
    const slot = document.createElement('div'); slot.className = 'font-slot';
    const up = fonts[f.id];
    slot.innerHTML = `
      <div class="name">${f.label}</div>
      <div class="muted small">${f.uses}</div>
      <div class="small">${f.id === 'head'
        ? `Default: <a href="${f.url}" target="_blank" rel="noopener">${f.def}</a>, not included (free for personal use only).
           Until you upload it, the preview uses the free Tiny5 font drawn at Daydream's exact letter sizes.`
        : `Default: <a href="${f.url}" target="_blank" rel="noopener">${f.def}</a> by zK4rim, included.`}</div>
      <div class="actions">
        <label class="btn" for="font-${f.id}">Upload .ttf / .otf</label>
        <input type="file" id="font-${f.id}" accept=".ttf,.otf,font/ttf,font/otf">
        ${up ? `<span>Using <b>${up.family}</b> <span class="muted">(kept in this browser)</span></span> <button class="link" data-clear="${f.id}">Remove</button>` : ''}
      </div>
      <p class="notice small" hidden></p>`;
    const note = slot.querySelector('.notice');
    slot.querySelector('input').addEventListener('change', async e => {
      const file = e.target.files[0]; if (!file) return;
      try {
        const buf = await file.arrayBuffer();
        const ext = file.name.toLowerCase().endsWith('.otf') ? 'otf' : 'ttf';
        await useFont(f.id, buf, ext);
        fontStore.put(f.id, { buf, ext });
        buildFonts(); redraw();
        if (ext === 'otf') {
          const n = $(`#font-${f.id}`).closest('.font-slot').querySelector('.notice');
          n.hidden = false;
          n.textContent = 'TF2 is most reliable with .ttf files. If this font doesn\'t show up in game, convert it to .ttf and upload that instead.';
        }
      } catch (err) {
        note.hidden = false; note.textContent = `Couldn't use that file: ${err.message}`;
      }
    });
    const clear = slot.querySelector('[data-clear]');
    if (clear) clear.addEventListener('click', () => { fonts[f.id] = null; fontStore.del(f.id); buildFonts(); redraw(); });
    box.appendChild(slot);
  }
  const p = document.createElement('p'); p.className = 'notice';
  p.innerHTML = `Without an uploaded heading font, put <code>Daydream.ttf</code> in
    <code>hoboHUD/resource/fonts/</code> after unzipping, or TF2 shows its own font for headings.`;
  box.appendChild(p);
}

// ------------------------------------------------------------------ see-through backgrounds
// one background's sliders (fill, and outline / frame for boxes)
function bgRow(b) {
  state.backgrounds = state.backgrounds || {};
  const v = state.backgrounds[b.id] || {};
  const row = document.createElement('div'); row.className = 'bg-row'; row.id = `bgrow-${b.id}`;
  const slider = (key, label) => `
    <div class="head"><label for="bg-${b.id}-${key}">${label}</label><span>${v[key] ?? 100}%</span></div>
    <input type="range" id="bg-${b.id}-${key}" data-k="${key}" min="0" max="100" step="5" value="${v[key] ?? 100}">`;
  row.innerHTML = `<div class="bg-title">${b.label}${b.hint ? `<span class="hint">${b.hint}</span>` : ''}</div>` +
    slider('fill', b.outline ? 'Background' : 'Opacity') + (b.outline ? slider('outline', b.outlineLabel || 'Outline') : '');
  row.querySelectorAll('input').forEach(inp => inp.addEventListener('input', () => {
    const cur = { fill: 100, outline: 100, ...state.backgrounds[b.id] };
    cur[inp.dataset.k] = +inp.value;
    inp.previousElementSibling.querySelector('span').textContent = `${inp.value}%`;
    if (cur.fill === 100 && cur.outline === 100) delete state.backgrounds[b.id]; else state.backgrounds[b.id] = cur;
    changed();
  }));
  return row;
}
// backgrounds that belong to a movable part are edited with it; the rest sit under the parts list
const PART_BGS = {
  health: ['health'], ammo: ['ammo'], topbar: ['timer', 'teams'], timer: ['timer'],
  killfeed: ['killfeed', 'killfeedLocal'], chat: ['chat'], target: ['popups'], healer: ['popups'],
};
const OTHER_BGS = BACKGROUNDS.filter(b => !Object.values(PART_BGS).flat().includes(b.id)).map(b => b.id);
function buildBackgrounds() { buildPositions(); }

// ------------------------------------------------------------------ HUD options
function buildOptions() {
  const box = $('#options'); box.innerHTML = '';
  const skip = hiddenOptions(manifest);
  if (state.videos === false && state.options && state.options.menu_bg) delete state.options.menu_bg;
  for (const o of manifest.options) {
    if (skip.has(o.name)) continue;
    const L = LABELS[o.name] || { label: o.name, choices: {} };
    const cur = choiceOf(manifest, state.options, o.name);
    const row = document.createElement('div'); row.className = 'opt-row';
    row.innerHTML = `<div>${L.label}${L.hint ? `<span class="hint">${L.hint}</span>` : ''}</div>
      <div class="seg" role="group" aria-label="${L.label}">${Object.keys(o.choices).map(c =>
        `<button data-c="${c}" class="${c === cur ? 'on' : ''}"${o.name === 'menu_bg' && c !== o.default && state.videos === false
          ? ' disabled title="Needs the menu videos (Download section)"' : ''}>${L.choices[c] || c}</button>`).join('')}</div>`;
    row.querySelector('.seg').addEventListener('click', e => {
      const b = e.target.closest('button'); if (!b || b.disabled) return;
      state.options = state.options || {};
      if (b.dataset.c === o.default) delete state.options[o.name]; else state.options[o.name] = b.dataset.c;
      buildOptions(); buildPositions(); changed();
    });
    box.appendChild(row);
  }
}

// ------------------------------------------------------------------ positions
const W = () => preview.W || 480 * 16 / 9;
// in the Main menu view, positions belong to the layout of the chosen background (flat / video)
const MODE = () => ui.view === 'menu' ? layoutOf(optOn('menu_bg')) : (state.mode || 'normal');
function currentBlocks() {
  if (ui.view === 'menu') return MENU_PARTS.filter(p => !p.where || p.where === ui.menuCtx);
  return blocksFor(state.mode || 'normal', optOn, ui.game);
}
const optOn = name => choiceOf(manifest, state.options, name);

// store a block's spot from its top-left corner (absolute units); the anchors follow the screen third
function placeAbs(b, x, y) {
  const mode = MODE(), cur = posOf(state, b, mode);
  const x0 = b.inX ? W() / 2 + b.inX[0] : 0, x1 = b.inX ? W() / 2 + b.inX[1] : W();
  [x, y] = [Math.max(x0, Math.min(x1 - b.w, x)), Math.max(0, Math.min(H - b.h, y))];
  const a = anchorsFor(x, y, b.w, b.h, W());
  if (b.lockAx) a.ax = b.lockAx;
  const p = b.axes === 'y'
    ? { ax: cur.ax, x: cur.x, ay: a.ay, y: Math.round(fromAbs(a.ay, y, H)) }
    : { ax: a.ax, x: Math.round(fromAbs(a.ax, x, W())), ay: a.ay, y: Math.round(fromAbs(a.ay, y, H)) };
  state.positions = state.positions || {};
  const key = keyOf(b, mode);
  state.positions[key] = p;
  if (!isMovedKey(state, key)) delete state.positions[key];
}
function absOf(b) {
  const p = posOf(state, b, MODE());
  return [toAbs(p.ax, p.x, W()), toAbs(p.ay, p.y, H)];
}

// settings that belong to a part, shown as links under its position
const RELATED = {
  health: [['sizerow-numbers', 'Text size']],
  canteen: [['sizerow-menu', 'Text size']],
  mvmWave: [['sizerow-menu', 'Text size']], mvmCredits: [['sizerow-timer', 'Text size']],
  mvmReady: [['sizerow-body', 'Text size']], mvmCountdown: [['sizerow-menu', 'Text size']],
  ammo: [['sizerow-numbers', 'Text size'], ['sizerow-reserve', 'Reserve size']],
  minHealth: [['sizerow-mini', 'Text size']], minAmmo: [['sizerow-mini', 'Text size']],
  topbar: [['sizerow-timer', 'Timer size']],
  timer: [['sizerow-timer', 'Text size']],
  killfeed: [['sizerow-kill', 'Text size']],
  target: [['sizerow-body', 'Text size']],
  healer: [['sizerow-body', 'Text size']],
  meter: [['sizerow-menu', 'Text size']],
  mButtons: [['sizerow-menu', 'Text size']], mStoreQuit: [['sizerow-menu', 'Text size']],
  mMatchButtons: [['sizerow-menu', 'Text size']], mHudOptions: [['sizerow-menu', 'Text size']],
};
function relatedLinks(id) {
  const r = RELATED[id];
  if (!r) return '';
  return `<div class="related">Also: ${r.map(([t, l]) => `<button class="link" data-goto="${t}">${l}</button>`).join(' · ')}</div>`;
}

// open the section holding an element, scroll it into view and flash it
function reveal(target) {
  requestAnimationFrame(() => {
    const el = target === 'pos-edit' ? $('#positions .pos-edit') : document.getElementById(target);
    if (!el) return;
    const sec = el.closest('details');
    if (sec) sec.open = true;
    el.scrollIntoView({ block: 'nearest', behavior: 'smooth' });
    el.classList.remove('flash'); void el.offsetWidth; el.classList.add('flash');
  });
}

function select(id) {
  ui.selected = id;
  // zoomed in and the part is out of view (picked from the list): bring it into the middle
  const r = id && preview.rects && preview.rects[id], z = preview.zoom || 1;
  if (r && z > 1) {
    const vw = preview.W / z, vh = preview.H / z;
    if (r.x + r.w < preview.panX || r.x > preview.panX + vw || r.y + r.h < preview.panY || r.y > preview.panY + vh) {
      preview.panX = r.x + r.w / 2 - vw / 2; preview.panY = r.y + r.h / 2 - vh / 2; preview.clampPan();
    }
  }
  buildPositions(); redraw();
}

function buildPositions() {
  const box = $('#positions'); box.innerHTML = '';
  const list = document.createElement('div'); list.className = 'block-list';
  const blocks = currentBlocks();
  if (ui.selected && !blocks.find(b => b.id === ui.selected)) ui.selected = null;
  for (const b of blocks) {
    const btn = document.createElement('button');
    btn.className = b.id === ui.selected ? 'on' : '';
    btn.innerHTML = b.label + (isMoved(state, b, MODE()) ? '<span class="dot" title="Moved"></span>' : '');
    btn.addEventListener('click', () => select(b.id === ui.selected ? null : b.id));
    list.appendChild(btn);
  }
  box.appendChild(list);
  const b = ui.selected && byId[ui.selected];
  if (!b) {
    const p = document.createElement('p'); p.className = 'muted small';
    const which = ui.view === 'menu'
      ? `the ${MODE() === 'flat' ? 'flat' : 'day / night'} main menu's positions (switch the background under HUD options for the other layout)`
      : `the ${MODE() === 'min' ? 'minimal' : 'normal'} HUD's positions`;
    p.textContent = `Pick a part here or click it in the preview, then drag it, type a position or change its background. These are ${which}.` +
      (ui.view === 'hud' && ui.game === 'mvm' ? ' In MvM, health, ammo and the other shared parts keep their normal-match positions: TF2 has no MvM-only setting for them.' : '');
    box.appendChild(p);
    if (ui.view === 'hud') {
      const o = document.createElement('div'); o.className = 'other-bgs';
      o.innerHTML = '<div class="group-head">Other backgrounds</div>';
      OTHER_BGS.forEach(id => o.appendChild(bgRow(BACKGROUNDS.find(x => x.id === id))));
      box.appendChild(o);
    }
    return;
  }
  const [x, y] = absOf(b), p = posOf(state, b, MODE());
  const ed = document.createElement('div'); ed.className = 'pos-edit';
  ed.innerHTML = `
    <div class="title">${b.label}${MODE() === 'min' ? ' (minimal HUD)' : MODE() === 'flat' ? ' (flat menu)' : MODE() === 'video' ? ' (day / night menu)' : ''}</div>
    ${b.hint ? `<div class="hint">${b.hint}</div>` : ''}
    <div class="pos-grid xy">
      <label for="px">X</label><input id="px" type="number" step="1" value="${Math.round(x)}"${b.axes === 'y' ? ' disabled' : ''}>
      <label for="py">Y</label><input id="py" type="number" step="1" value="${Math.round(y)}">
    </div>
    <div class="tf">xpos "${fmt(p.ax, p.x)}"  ypos "${fmt(p.ay, p.y)}"</div>
    ${relatedLinks(b.id)}
    <div class="centre-row">
      <button class="btn" id="centreX"${b.axes === 'y' ? ' disabled title="TF2 keeps it centred sideways"' : ''}>Centre horizontally</button>
      <button class="btn" id="centreY">Centre vertically</button>
    </div>
    <button class="link" id="resetOne">Reset ${b.label.toLowerCase()}</button>`;
  const bgs = (ui.view === 'hud' && PART_BGS[b.id]) || [];
  if (bgs.length) {
    const wrap = document.createElement('div'); wrap.className = 'part-bgs';
    bgs.forEach(id => wrap.appendChild(bgRow(BACKGROUNDS.find(x => x.id === id))));
    ed.insertBefore(wrap, ed.querySelector('.related') || ed.querySelector('#resetOne'));
  }
  box.appendChild(ed);
  const upd = () => {
    placeAbs(b, +ed.querySelector('#px').value, +ed.querySelector('#py').value);
    changed(); buildPositions();
  };
  ed.querySelectorAll('input').forEach(el => el.addEventListener('change', upd));
  ed.querySelectorAll('[data-goto]').forEach(el => el.addEventListener('click', () => reveal(el.dataset.goto)));
  const centre = axis => {
    const [cx, cy] = absOf(b);
    placeAbs(b, axis === 'x' ? Math.round((W() - b.w) / 2) : cx, axis === 'y' ? Math.round((H - b.h) / 2) : cy);
    changed(); buildPositions();
  };
  ed.querySelector('#centreX').addEventListener('click', () => centre('x'));
  ed.querySelector('#centreY').addEventListener('click', () => centre('y'));
  ed.querySelector('#resetOne').addEventListener('click', () => {
    delete state.positions[keyOf(b, MODE())]; changed(); buildPositions();
  });
}

function setupDrag() {
  const cv = $('#preview');
  let drag = null, pan = null, space = false, over = false;
  // CSS px on the canvas -> TF2 units at the current zoom
  const unitsPerPx = () => preview.W / (cv.getBoundingClientRect().width * (preview.zoom || 1));
  const cursor = () => cv.classList.toggle('pan', space && over || !!pan);
  cv.addEventListener('pointerdown', e => {
    if (e.button === 1 || (e.button === 0 && space)) {          // pan: middle button or Space + drag
      e.preventDefault();
      pan = { x: e.clientX, y: e.clientY };
      cv.setPointerCapture(e.pointerId); cursor();
      return;
    }
    if (e.button !== 0) return;
    const [x, y] = preview.toUnits(e);
    const id = preview.hit(x, y);
    if (!id) { if (ui.selected) select(null); return; }
    const [ox, oy] = absOf(byId[id]);
    drag = { id, sx: x, sy: y, ox, oy };
    cv.setPointerCapture(e.pointerId);
    cv.classList.add('moving');
    if (ui.selected !== id) { select(id); reveal('pos-edit'); }
    cv.focus();
  });
  cv.addEventListener('pointermove', e => {
    if (pan) {
      const k = unitsPerPx();
      preview.panBy(-(e.clientX - pan.x) * k, -(e.clientY - pan.y) * k);
      pan = { x: e.clientX, y: e.clientY };
      redraw(); return;
    }
    const [x, y] = preview.toUnits(e);
    if (!drag) {
      const id = preview.hit(x, y);
      if (id !== preview.hover) { preview.hover = id; cv.classList.toggle('can-move', !!id); redraw(); }
      return;
    }
    let dx = x - drag.sx, dy = y - drag.sy;
    // Shift: stay on the same line, along whichever way the drag has gone furthest
    if (e.shiftKey) { if (Math.abs(dx) >= Math.abs(dy)) dy = 0; else dx = 0; }
    const b = byId[drag.id];
    let nx = Math.round(drag.ox + dx), ny = Math.round(drag.oy + dy);
    const moveX = b.axes !== 'y' && dx !== 0, moveY = dy !== 0;
    ui.guides = [];
    // snapping (Alt places freely): other parts' and the screen's edges and middles first, within
    // about 6 screen pixels; otherwise the grid
    if (!e.altKey) {
      let sx = null, sy = null;
      if (grid.parts) {
        const t = preview.snapTargets(drag.id), reach = 6 * unitsPerPx();
        if (moveX) sx = snapToTargets(drag.ox + dx, b.w, t.xs, reach);
        if (moveY) sy = snapToTargets(drag.oy + dy, b.h, t.ys, reach);
        if (sx) { nx = sx[0]; ui.guides.push({ x: sx[1] }); }
        if (sy) { ny = sy[0]; ui.guides.push({ y: sy[1] }); }
      }
      if (grid.snap) {
        if (moveX && !sx) nx = snapAxis(drag.ox + dx, b.w, W() / 2, grid.size);
        if (moveY && !sy) ny = snapAxis(drag.oy + dy, b.h, 0, grid.size);
      }
    }
    placeAbs(b, nx, ny);
    redraw();
  });
  const end = () => {
    if (pan) { pan = null; cursor(); return; }
    if (drag) { drag = null; ui.guides = []; cv.classList.remove('moving'); save(); buildPositions(); redraw(); }
  };
  cv.addEventListener('pointerup', end);
  cv.addEventListener('pointercancel', end);
  cv.addEventListener('pointerenter', () => { over = true; cursor(); });
  cv.addEventListener('pointerleave', () => { over = false; cursor(); if (!drag && preview.hover) { preview.hover = null; redraw(); } });
  cv.addEventListener('auxclick', e => { if (e.button === 1) e.preventDefault(); });

  // zoom: Ctrl + scroll / trackpad pinch at the cursor; plain scroll pans while zoomed in
  cv.addEventListener('wheel', e => {
    const box = cv.getBoundingClientRect();
    if (e.ctrlKey || e.metaKey) {
      e.preventDefault();
      const [ux, uy] = preview.toUnits(e);
      const step = e.deltaMode === 1 ? e.deltaY * 33 : e.deltaY;
      preview.zoomTo((preview.zoom || 1) * Math.exp(-step * 0.0025), ux, uy);
      zoomChanged(); return;
    }
    if ((preview.zoom || 1) > 1) {
      e.preventDefault();
      const k = unitsPerPx(), m = e.deltaMode === 1 ? 33 : 1;
      if (e.shiftKey && !e.deltaX) preview.panBy(e.deltaY * m * k, 0);
      else preview.panBy(e.deltaX * m * k, e.deltaY * m * k);
      redraw();
    }
  }, { passive: false });
  window.addEventListener('keydown', e => {
    if (e.code === 'Space' && (over || document.activeElement === cv) && !/INPUT|SELECT|TEXTAREA/.test(document.activeElement.tagName)) {
      e.preventDefault(); if (!space) { space = true; cursor(); }
    }
  });
  window.addEventListener('keyup', e => { if (e.code === 'Space') { space = false; cursor(); } });

  cv.addEventListener('keydown', e => {
    if ((e.ctrlKey || e.metaKey) && ['=', '+', '-', '0'].includes(e.key)) {
      e.preventDefault();
      if (e.key === '0') zoomFit(); else zoomStep(e.key === '-' ? -1 : 1);
      return;
    }
    if (!ui.selected) return;
    if (e.key === 'Escape') { select(null); return; }
    const step = e.shiftKey ? 10 : 1;
    const d = { ArrowLeft: [-step, 0], ArrowRight: [step, 0], ArrowUp: [0, -step], ArrowDown: [0, step] }[e.key];
    if (!d) return;
    e.preventDefault();
    const b = byId[ui.selected], [x, y] = absOf(b);
    placeAbs(b, x + d[0], y + d[1]);
    changed(); buildPositions();
  });
}

// zoom steps for the buttons and Ctrl + / -, Photoshop-style
const ZOOMS = [1, 1.5, 2, 3, 4, 6, 8, 12, 16];
function zoomChanged() {
  const z = preview.zoom || 1;
  $('#zoomLevel').textContent = `${Math.round(z * 100)}%`;
  $('#zoomOut').disabled = z <= 1; $('#zoomIn').disabled = z >= 16; $('#zoomFit').disabled = z <= 1;
  redraw();
}
function zoomStep(dir) {
  const z = preview.zoom || 1;
  const next = dir > 0 ? ZOOMS.find(v => v > z + 1e-6) ?? 16 : [...ZOOMS].reverse().find(v => v < z - 1e-6) ?? 1;
  // zoom in on the selected part if there is one, else on the middle of the view
  const r = ui.selected && preview.rects && preview.rects[ui.selected];
  if (r && dir > 0) preview.zoomTo(next, r.x + r.w / 2, r.y + r.h / 2); else preview.zoomTo(next);
  zoomChanged();
}
function zoomFit() { preview.zoomTo(1); zoomChanged(); }

// ------------------------------------------------------------------ sharing settings
const enc = o => btoa(unescape(encodeURIComponent(JSON.stringify(o)))).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
const dec = s => JSON.parse(decodeURIComponent(escape(atob(s.replace(/-/g, '+').replace(/_/g, '/')))));

function applyShared(o) {
  const d = defaults();
  state = { format: o.format || d.format, colours: { ...d.colours, ...o.colours }, sizes: { ...d.sizes, ...o.sizes },
            positions: o.positions || {}, mode: o.mode || 'normal', options: o.options || {}, videos: o.videos !== false,
            backgrounds: o.backgrounds || {} };
  save();
}
function loadSharedLink() {
  const m = /[#&]s=([A-Za-z0-9_-]+)/.exec(location.hash);
  if (!m) return;
  try {
    applyShared(dec(m[1]));
    history.replaceState(null, '', location.pathname + location.search);
    ui.notice = 'Loaded the settings from the link you opened.';
  } catch { ui.notice = 'That settings link looks broken, so your own settings were kept.'; }
}
function setupSharing() {
  const note = $('#shareNote');
  if (ui.notice) { note.textContent = ui.notice; note.closest('details').open = true; }
  $('#shareLink').addEventListener('click', async () => {
    const url = `${location.origin}${location.pathname}#s=${enc(shareable())}`;
    try { await navigator.clipboard.writeText(url); note.textContent = 'Link copied. Uploaded fonts are not part of it.'; }
    catch { prompt('Copy this link:', url); }
  });
  $('#shareSave').addEventListener('click', () => {
    const blob = new Blob([JSON.stringify(shareable(), null, 2)], { type: 'application/json' });
    const a = document.createElement('a');
    a.href = URL.createObjectURL(blob); a.download = 'hoboHUD-settings.json';
    document.body.appendChild(a); a.click(); a.remove();
    setTimeout(() => URL.revokeObjectURL(a.href), 10000);
  });
  $('#shareLoad').addEventListener('change', async e => {
    const f = e.target.files[0]; if (!f) return;
    try {
      applyShared(JSON.parse(await f.text()));
      rebuildAll(); note.textContent = `Loaded ${f.name}.`;
    } catch { note.textContent = 'That file isn\'t a hoboHUD settings file.'; }
    e.target.value = '';
  });
}
function rebuildAll() {
  setSeg('#formatSeg', 'format', state.format);
  setSeg('#modeSeg', 'mode', state.mode || 'normal');
  $('#videos').checked = state.videos !== false;
  buildColours(); buildSizes(); buildPositions(); buildOptions(); buildBackgrounds(); redraw();
}

// ------------------------------------------------------------------ the zip
const TEXT_EXT = /\.(res|txt)$/i;

function patchText(path, text) {
  const c = state.colours;
  text = recolourText(text, c);
  if (/resource\/(clientscheme|sourcescheme)\.res$/i.test(path)) {
    const t = hex2rgb(c.text);
    for (const n of ['HoboWhite', 'MenuColor']) text = setNamedColour(text, n, t);
  }
  if (/resource\/clientscheme\.res$/i.test(path)) text = scaleFonts(text, state.sizes);
  if (/resource\/(clientscheme|sourcescheme|chatscheme)\.res$/i.test(path)) {
    for (const f of FONTS) {
      const up = fonts[f.id];
      if (up) text = swapFont(text, f.scheme, f.file, up.family, up.file);
    }
  }
  if (state.format === '4k' && /resource\/ui\/econ\/backpackpanel\.res$/i.test(path)) text = backpack4k(text);
  text = lowHealthAndCharge(path, text, c);
  text = backgroundAlpha(path, text, state.backgrounds);
  text = applyPositions(path, text, state);
  text = insertBases(path, text, zipOptions.bases);
  return text;
}

let zipOptions = { files: {}, bases: [] };

// main menu layouts: moved parts are written into the menu_bg / menu_dash option texts (default
// file = flat layout, the in-game choices in hobohud_init.cfg, and the site's starting choice)
function menuEdits() {
  const moved = (p, layout) => isMoved(state, p, layout);
  const pos = (p, layout) => posOf(state, p, layout);
  const any = MENU_PARTS.some(p => moved(p, 'flat') || moved(p, 'video'));
  if (!any) return { manifest, files: {}, cfg: null };
  const files = {}, texts = {};
  const options = manifest.options.map(o => {
    if (o.name !== 'menu_bg' && o.name !== 'menu_dash') return o;
    const choices = Object.fromEntries(Object.entries(o.choices).map(([c, t]) =>
      [c, movedText(t, o.name, c === 'flat' ? 'flat' : 'video', pos, moved)]));
    texts[o.name] = choices;
    files[o.opt] = `// hoboHUD - default for the "${o.name}" option, with the main menu layout from the\n` +
                   `// customizer site. A choice saved in game (cfg/hobohud/${o.name}.txt) wins over this.\n` +
                   choices[o.default] + '\n';
    return { ...o, choices };
  });
  const cfg = text => {
    for (const [name, choices] of Object.entries(texts))
      for (const [c, t] of Object.entries(choices)) text = rewriteCfg(text, name, c, t);
    return text;
  };
  return { manifest: { ...manifest, options }, files, cfg };
}
const VIDEO = /\/menu_bg_(day|night)_[lr]\.vtf$/i;

async function download() {
  const btn = $('#download'), bar = $('.progress'), fill = $('.progress .bar'), status = $('#status');
  btn.disabled = true; bar.hidden = false; fill.style.width = '0%';
  try {
    const zip = new JSZip();
    const root = zip.folder('hoboHUD');
    const total = manifest.files.filter(([p]) => state.videos !== false || !VIDEO.test(p)).reduce((a, [, s]) => a + s, 0);
    let done = 0;
    const noVideos = state.videos === false;
    const queue = manifest.files.filter(([p]) => !(noVideos && VIDEO.test(p)));
    const menu = menuEdits();
    zipOptions = optionEdits(menu.manifest, state.options);
    Object.assign(zipOptions.files, menu.files);
    for (const [path, text] of Object.entries(zipOptions.files)) root.file(path, text);
    status.textContent = 'Downloading hoboHUD files...';

    async function worker() {
      while (queue.length) {
        const [path, size] = queue.shift();
        if (zipOptions.files[path] != null) { done += size; continue; }   // replaced by a menu layout file
        let data = await fetchBytes(path);
        if (path === 'cfg/hobohud_init.cfg' && menu.cfg) {
          data = encodeText(menu.cfg(decodeText(data).text), false);
        } else if (TEXT_EXT.test(path)) {
          const { text, utf16 } = decodeText(data);
          data = encodeText(patchText(path, text), utf16);
        } else if (manifest.textures[path]) {
          data = recolourVtf(data, manifest.textures[path], state.colours,
                             texOpacity(path.split('/').pop().replace(/\.vtf$/i, ''), state.backgrounds));
        }
        root.file(path, data, size > 4e6 ? { compression: 'STORE' } : { compression: 'DEFLATE', compressionOptions: { level: 6 } });
        done += size;
        fill.style.width = `${(done / total * 85).toFixed(1)}%`;
      }
    }
    await Promise.all(Array.from({ length: 6 }, worker));

    for (const f of FONTS) if (fonts[f.id]) root.file(`resource/fonts/${fonts[f.id].file}`, fonts[f.id].buf);

    status.textContent = 'Packing the zip...';
    const blob = await zip.generateAsync({ type: 'blob', streamFiles: true },
      m => { fill.style.width = `${(85 + m.percent * 0.15).toFixed(1)}%`; });
    const a = document.createElement('a');
    a.href = URL.createObjectURL(blob);
    a.download = state.format === '4k' ? 'hoboHUD_4k.zip' : 'hoboHUD.zip';
    document.body.appendChild(a); a.click(); a.remove();
    setTimeout(() => URL.revokeObjectURL(a.href), 60000);
    status.textContent = `Done: ${a.download} (${(blob.size / 1e6).toFixed(0)} MB).`;
  } catch (err) {
    status.textContent = `Something went wrong: ${err.message}`;
  } finally {
    btn.disabled = false;
    setTimeout(() => { bar.hidden = true; }, 1500);
  }
}

// ------------------------------------------------------------------ start
async function start() {
  manifest = await (await fetch('hud/manifest.json?v=6fbc46bde6')).json();
  loadSharedLink();
  setMenuDefaults(manifest);
  registerParts(MENU_PARTS);
  $('#version').textContent = `hoboHUD ${manifest.version}`;
  talls = fontTalls(decodeText(await fetchBytes('resource/clientscheme.res')).text);

  preview = new Preview($('#preview'), manifest, fetchBytes);
  await preview.load();

  seg('#teamSeg', 'team', t => { preview.team = t; redraw(); });
  seg('#aspectSeg', 'aspect', a => { const [w, h] = a.split(':'); preview.aspect = w / h; preview.W = 480 * preview.aspect; buildPositions(); redraw(); });
  seg('#formatSeg', 'format', f => { state.format = f; save(); });
  seg('#modeSeg', 'mode', m => { state.mode = m; save(); buildPositions(); redraw(); });
  setSeg('#modeSeg', 'mode', state.mode || 'normal');
  $('#showBlocks').addEventListener('change', e => { ui.showBlocks = e.target.checked; redraw(); });
  const gridUi = () => { $('#grid').checked = grid.on; $('#snap').checked = grid.snap; $('#gridSize').value = String(grid.size);
                         $('#gridSize').disabled = !grid.on && !grid.snap; };
  gridUi();
  $('#grid').addEventListener('change', e => { grid.on = e.target.checked; saveGrid(); gridUi(); redraw(); });
  $('#snap').addEventListener('change', e => { grid.snap = e.target.checked; saveGrid(); gridUi(); });
  $('#snapParts').checked = grid.parts;
  $('#snapParts').addEventListener('change', e => { grid.parts = e.target.checked; saveGrid(); });
  $('#zoomIn').addEventListener('click', () => zoomStep(1));
  $('#zoomOut').addEventListener('click', () => zoomStep(-1));
  $('#zoomFit').addEventListener('click', zoomFit);
  zoomChanged();
  $('#gridSize').addEventListener('change', e => { grid.size = +e.target.value || 10; saveGrid(); redraw(); });
  seg('#gameSeg', 'game', g => { ui.game = g; ui.selected = null; buildPositions(); redraw(); });
  $('#resetPositions').addEventListener('click', () => { state.positions = {}; changed(); buildPositions(); });
  setupDrag();
  setSeg('#formatSeg', 'format', state.format);

  await restoreFonts();
  buildColours(); buildSizes(); buildFonts(); buildPositions(); buildOptions(); buildBackgrounds();
  $('#resetBackgrounds').addEventListener('click', () => { state.backgrounds = {}; buildPositions(); changed(); });
  $('#resetColours').addEventListener('click', () => { state.colours = defaults().colours; buildColours(); changed(); });
  $('#resetSizes').addEventListener('click', () => { state.sizes = defaults().sizes; buildSizes(); changed(); });
  $('#download').addEventListener('click', download);
  seg('#viewSeg', 'view', v => {
    ui.view = v; ui.selected = null;
    document.querySelectorAll('.hud-only').forEach(el => { el.hidden = v !== 'hud'; });
    document.querySelectorAll('.menu-only').forEach(el => { el.hidden = v !== 'menu'; });
    buildPositions(); redraw();
  });
  seg('#hpSeg', 'hp', h => { ui.hp = h; redraw(); });
  seg('#ctxSeg', 'ctx', c => { ui.menuCtx = c; ui.selected = null; buildPositions(); redraw(); });
  const vid = $('#videos');
  vid.checked = state.videos !== false;
  vid.addEventListener('change', () => { state.videos = vid.checked; buildOptions(); changed(); });
  setupSharing();
  window.addEventListener('resize', redraw);
  // the tips under the preview open and close: refit
  if (window.ResizeObserver) new ResizeObserver(() => redraw()).observe($('#preview').parentElement);
  redraw();
}

start().catch(err => { $('#status').textContent = `Couldn't load hoboHUD: ${err.message}`; });
