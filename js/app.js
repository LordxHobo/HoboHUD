import { COLOURS, SIZES, SIZE_MIN, SIZE_MAX, FONTS, defaults, hex2rgb } from './settings.js';
import { decodeText, encodeText, recolourText, setNamedColour, fontTalls, scaleFonts, swapFont, backpack4k } from './patch.js';
import { recolourVtf } from './vtf.js';
import { fontFamily } from './fontname.js';
import { Preview } from './preview.js';
import { LABELS, hidden as hiddenOptions, choiceOf, optionEdits, insertBases } from './options.js';
import { BLOCKS, byId, blocksFor, H, posOf, defaultPos, toAbs, fromAbs, anchorsFor, fmt, isMoved, applyPositions } from './layout.js';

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
                    positions: s.positions || {}, mode: s.mode || 'normal', options: s.options || {} };
  } catch { /* storage unavailable */ }
  return d;
}
function save() {
  try {
    const { format, colours, sizes, positions, mode, options } = state;
    localStorage.setItem(STORE, JSON.stringify({ format, colours, sizes, positions, mode, options }));
  } catch { /* ignore */ }
}
const ui = { selected: null, showBlocks: false };

async function fetchBytes(path) {
  const r = await fetch(HUD + path);
  if (!r.ok) throw new Error(`${path}: ${r.status}`);
  return r.arrayBuffer();
}

// ------------------------------------------------------------------ preview
let queued = false;
function redraw() {
  if (queued) return;
  queued = true;
  requestAnimationFrame(() => {
    queued = false;
    preview.draw({ colours: state.colours, sizes: state.sizes, talls, groupOf,
                   mode: state.mode || 'normal', positions: state.positions || {},
                   teamStatus: choiceOf(manifest, state.options, 'team_status') !== 'off',
                   chatTall: choiceOf(manifest, state.options, 'chat_font') === 'big' ? 14 : 11,
                   selected: ui.selected, showBlocks: ui.showBlocks,
                   fonts: { head: fonts.head && fonts.head.family, body: fonts.body && fonts.body.family } });
  });
}
function changed() { save(); redraw(); }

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
  for (const c of COLOURS) {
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
    const row = document.createElement('div'); row.className = 'size-row';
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

function buildFonts() {
  const box = $('#fonts'); box.innerHTML = '';
  for (const f of FONTS) {
    const slot = document.createElement('div'); slot.className = 'font-slot';
    const up = fonts[f.id];
    slot.innerHTML = `
      <div class="name">${f.label}</div>
      <div class="muted small">${f.uses}</div>
      <div class="small">Default: <a href="${f.url}" target="_blank" rel="noopener">${f.def}</a>
        (not included: preview shows Comic Sans until you upload a font)</div>
      <div class="actions">
        <label class="btn" for="font-${f.id}">Upload .ttf / .otf</label>
        <input type="file" id="font-${f.id}" accept=".ttf,.otf,font/ttf,font/otf">
        ${up ? `<span>Using <b>${up.family}</b></span> <button class="link" data-clear="${f.id}">Remove</button>` : ''}
      </div>
      <p class="notice small" hidden></p>`;
    const note = slot.querySelector('.notice');
    slot.querySelector('input').addEventListener('change', async e => {
      const file = e.target.files[0]; if (!file) return;
      try {
        const buf = await file.arrayBuffer();
        const family = fontFamily(buf);
        const face = new FontFace(`hobo-${f.id}`, buf);
        await face.load();
        document.fonts.add(face);
        const ext = file.name.toLowerCase().endsWith('.otf') ? 'otf' : 'ttf';
        fonts[f.id] = { family, buf, file: `${family.replace(/[^A-Za-z0-9 _-]/g, '').trim() || f.id}.${ext}` };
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
    if (clear) clear.addEventListener('click', () => { fonts[f.id] = null; buildFonts(); redraw(); });
    box.appendChild(slot);
  }
  const p = document.createElement('p'); p.className = 'notice';
  p.innerHTML = `Without an uploaded font, put <code>Daydream.ttf</code> and <code>CutePixel.ttf</code> in
    <code>hoboHUD/resource/fonts/</code> after unzipping, or TF2 shows its own font instead.`;
  box.appendChild(p);
}

// ------------------------------------------------------------------ HUD options
function buildOptions() {
  const box = $('#options'); box.innerHTML = '';
  const skip = hiddenOptions(manifest);
  for (const o of manifest.options) {
    if (skip.has(o.name)) continue;
    const L = LABELS[o.name] || { label: o.name, choices: {} };
    const cur = choiceOf(manifest, state.options, o.name);
    const row = document.createElement('div'); row.className = 'opt-row';
    row.innerHTML = `<div>${L.label}${L.hint ? `<span class="hint">${L.hint}</span>` : ''}</div>
      <div class="seg" role="group" aria-label="${L.label}">${Object.keys(o.choices).map(c =>
        `<button data-c="${c}" class="${c === cur ? 'on' : ''}">${L.choices[c] || c}</button>`).join('')}</div>`;
    row.querySelector('.seg').addEventListener('click', e => {
      const b = e.target.closest('button'); if (!b) return;
      state.options = state.options || {};
      if (b.dataset.c === o.default) delete state.options[o.name]; else state.options[o.name] = b.dataset.c;
      buildOptions(); changed();
    });
    box.appendChild(row);
  }
}

// ------------------------------------------------------------------ positions
const ANCH_X = [['l', 'Left'], ['c', 'Centre'], ['r', 'Right']];
const ANCH_Y = [['t', 'Top'], ['c', 'Centre'], ['b', 'Bottom']];
const W = () => preview.W || 480 * 16 / 9;

function setPos(id, p) {
  state.positions = state.positions || {};
  state.positions[id] = { ax: p.ax, x: Math.round(p.x), ay: p.ay, y: Math.round(p.y) };
  if (!isMoved(state, id)) delete state.positions[id];
}

// keep a block on screen
function clampAbs(b, x, y) {
  return [Math.max(0, Math.min(W() - b.w, x)), Math.max(0, Math.min(H - b.h, y))];
}

function select(id) { ui.selected = id; buildPositions(); redraw(); }

function buildPositions() {
  const box = $('#positions'); box.innerHTML = '';
  const list = document.createElement('div'); list.className = 'block-list';
  const blocks = blocksFor(state.mode || 'normal');
  if (ui.selected && !blocks.find(b => b.id === ui.selected)) ui.selected = null;
  for (const b of blocks) {
    const btn = document.createElement('button');
    btn.className = b.id === ui.selected ? 'on' : '';
    btn.innerHTML = b.label + (isMoved(state, b.id) ? '<span class="dot" title="Moved"></span>' : '');
    btn.addEventListener('click', () => select(b.id === ui.selected ? null : b.id));
    list.appendChild(btn);
  }
  box.appendChild(list);
  const b = ui.selected && byId[ui.selected];
  if (!b) {
    const p = document.createElement('p'); p.className = 'muted small';
    p.textContent = 'Pick a part here or click it in the preview, then drag it or type a position.';
    box.appendChild(p); return;
  }
  const p = posOf(state, b);
  const ed = document.createElement('div'); ed.className = 'pos-edit';
  const opts = (list, v) => list.map(([k, n]) => `<option value="${k}"${k === v ? ' selected' : ''}>${n}</option>`).join('');
  ed.innerHTML = `
    <div class="title">${b.label}${b.mode === 'min' ? ' (minimal HUD)' : ''}</div>
    ${b.hint ? `<div class="hint">${b.hint}</div>` : ''}
    <div class="pos-grid">
      <span>X</span><select id="pax" aria-label="X counts from"${b.axes === 'y' ? ' disabled' : ''}>${opts(ANCH_X, p.ax)}</select>
      <input id="px" type="number" step="1" value="${Math.round(p.x)}" aria-label="X"${b.axes === 'y' ? ' disabled' : ''}>
      <span>Y</span><select id="pay" aria-label="Y counts from">${opts(ANCH_Y, p.ay)}</select>
      <input id="py" type="number" step="1" value="${Math.round(p.y)}" aria-label="Y">
    </div>
    <div class="tf">xpos "${fmt(p.ax, p.x)}"  ypos "${fmt(p.ay, p.y)}"</div>
    <button class="link" id="resetOne">Reset ${b.label.toLowerCase()}</button>`;
  box.appendChild(ed);
  const upd = () => {
    const cur = posOf(state, b);
    let ax = ed.querySelector('#pax').value, ay = ed.querySelector('#pay').value;
    let x = +ed.querySelector('#px').value, y = +ed.querySelector('#py').value;
    // a new anchor keeps the block where it is
    if (ax !== cur.ax) x = fromAbs(ax, toAbs(cur.ax, cur.x, W()), W());
    if (ay !== cur.ay) y = fromAbs(ay, toAbs(cur.ay, cur.y, H), H);
    setPos(b.id, { ax, x, ay, y });
    changed(); buildPositions();
  };
  ed.querySelectorAll('select, input').forEach(el => el.addEventListener('change', upd));
  ed.querySelector('#resetOne').addEventListener('click', () => { delete state.positions[b.id]; changed(); buildPositions(); });
}

function moveBy(id, dx, dy, reanchor) {
  const b = byId[id], p = posOf(state, b);
  let x = toAbs(p.ax, p.x, W()), y = toAbs(p.ay, p.y, H);
  if (b.axes === 'y') dx = 0;
  [x, y] = clampAbs(b, x + dx, y + dy);
  const a = reanchor ? anchorsFor(x, y, b.w, b.h, W()) : { ax: p.ax, ay: p.ay };
  if (b.axes === 'y') a.ax = p.ax;
  setPos(id, { ax: a.ax, x: b.axes === 'y' ? p.x : fromAbs(a.ax, x, W()), ay: a.ay, y: fromAbs(a.ay, y, H) });
}

function setupDrag() {
  const cv = $('#preview');
  let drag = null;
  cv.addEventListener('pointerdown', e => {
    const [x, y] = preview.toUnits(e);
    const id = preview.hit(x, y);
    if (!id) { if (ui.selected) select(null); return; }
    const b = byId[id], p = posOf(state, b);
    drag = { id, sx: x, sy: y, ox: toAbs(p.ax, p.x, W()), oy: toAbs(p.ay, p.y, H) };
    cv.setPointerCapture(e.pointerId);
    cv.classList.add('moving');
    if (ui.selected !== id) select(id);
    cv.focus();
  });
  cv.addEventListener('pointermove', e => {
    const [x, y] = preview.toUnits(e);
    if (!drag) {
      const id = preview.hit(x, y);
      if (id !== preview.hover) { preview.hover = id; cv.classList.toggle('can-move', !!id); redraw(); }
      return;
    }
    const b = byId[drag.id], p = posOf(state, b);
    let nx = Math.round(drag.ox + x - drag.sx), ny = Math.round(drag.oy + y - drag.sy);
    [nx, ny] = clampAbs(b, b.axes === 'y' ? toAbs(p.ax, p.x, W()) : nx, ny);
    const a = anchorsFor(nx, ny, b.w, b.h, W());
    if (b.axes === 'y') a.ax = p.ax;
    setPos(b.id, { ax: a.ax, x: b.axes === 'y' ? p.x : fromAbs(a.ax, nx, W()), ay: a.ay, y: fromAbs(a.ay, ny, H) });
    redraw();
  });
  const end = () => { if (drag) { drag = null; cv.classList.remove('moving'); save(); buildPositions(); } };
  cv.addEventListener('pointerup', end);
  cv.addEventListener('pointercancel', end);
  cv.addEventListener('pointerleave', () => { if (!drag && preview.hover) { preview.hover = null; redraw(); } });
  cv.addEventListener('keydown', e => {
    if (!ui.selected) return;
    const step = e.shiftKey ? 10 : 1;
    const d = { ArrowLeft: [-step, 0], ArrowRight: [step, 0], ArrowUp: [0, -step], ArrowDown: [0, step] }[e.key];
    if (e.key === 'Escape') { select(null); return; }
    if (!d) return;
    e.preventDefault();
    moveBy(ui.selected, d[0], d[1], false);
    changed(); buildPositions();
  });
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
  text = applyPositions(path, text, state);
  text = insertBases(path, text, zipOptions.bases);
  return text;
}

let zipOptions = { files: {}, bases: [] };

async function download() {
  const btn = $('#download'), bar = $('.progress'), fill = $('.progress .bar'), status = $('#status');
  btn.disabled = true; bar.hidden = false; fill.style.width = '0%';
  try {
    const zip = new JSZip();
    const root = zip.folder('hoboHUD');
    const total = manifest.files.reduce((a, [, s]) => a + s, 0);
    let done = 0;
    const queue = manifest.files.slice();
    zipOptions = optionEdits(manifest, state.options);
    for (const [path, text] of Object.entries(zipOptions.files)) root.file(path, text);
    status.textContent = 'Downloading hoboHUD files...';

    async function worker() {
      while (queue.length) {
        const [path, size] = queue.shift();
        let data = await fetchBytes(path);
        if (TEXT_EXT.test(path)) {
          const { text, utf16 } = decodeText(data);
          data = encodeText(patchText(path, text), utf16);
        } else if (manifest.textures[path]) {
          data = recolourVtf(data, manifest.textures[path], state.colours);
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
  manifest = await (await fetch('hud/manifest.json')).json();
  $('#version').textContent = `hoboHUD ${manifest.version}`;
  talls = fontTalls(decodeText(await fetchBytes('resource/clientscheme.res')).text);

  preview = new Preview($('#preview'), manifest, fetchBytes);
  await preview.load();

  seg('#teamSeg', 'team', t => { preview.team = t; redraw(); });
  seg('#aspectSeg', 'aspect', a => { const [w, h] = a.split(':'); preview.aspect = w / h; redraw(); });
  seg('#formatSeg', 'format', f => { state.format = f; save(); });
  seg('#modeSeg', 'mode', m => { state.mode = m; save(); buildPositions(); redraw(); });
  setSeg('#modeSeg', 'mode', state.mode || 'normal');
  $('#showBlocks').addEventListener('change', e => { ui.showBlocks = e.target.checked; redraw(); });
  $('#resetPositions').addEventListener('click', () => { state.positions = {}; changed(); buildPositions(); });
  setupDrag();
  setSeg('#formatSeg', 'format', state.format);

  buildColours(); buildSizes(); buildFonts(); buildPositions(); buildOptions();
  $('#resetColours').addEventListener('click', () => { state.colours = defaults().colours; buildColours(); changed(); });
  $('#resetSizes').addEventListener('click', () => { state.sizes = defaults().sizes; buildSizes(); changed(); });
  $('#download').addEventListener('click', download);
  window.addEventListener('resize', redraw);
  redraw();
}

start().catch(err => { $('#status').textContent = `Couldn't load hoboHUD: ${err.message}`; });
