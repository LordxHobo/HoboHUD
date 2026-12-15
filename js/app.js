import { COLOURS, SIZES, SIZE_MIN, SIZE_MAX, FONTS, defaults, hex2rgb } from './settings.js';
import { decodeText, encodeText, recolourText, setNamedColour, fontTalls, scaleFonts, swapFont, backpack4k } from './patch.js';
import { recolourVtf } from './vtf.js';
import { fontFamily } from './fontname.js';
import { Preview } from './preview.js';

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
    if (s) return { format: s.format || d.format, colours: { ...d.colours, ...s.colours }, sizes: { ...d.sizes, ...s.sizes } };
  } catch { /* storage unavailable */ }
  return d;
}
function save() { try { localStorage.setItem(STORE, JSON.stringify(state)); } catch { /* ignore */ } }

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
  return text;
}

async function download() {
  const btn = $('#download'), bar = $('.progress'), fill = $('.progress .bar'), status = $('#status');
  btn.disabled = true; bar.hidden = false; fill.style.width = '0%';
  try {
    const zip = new JSZip();
    const root = zip.folder('hoboHUD');
    const total = manifest.files.reduce((a, [, s]) => a + s, 0);
    let done = 0;
    const queue = manifest.files.slice();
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
  setSeg('#formatSeg', 'format', state.format);

  buildColours(); buildSizes(); buildFonts();
  $('#resetColours').addEventListener('click', () => { state.colours = defaults().colours; buildColours(); changed(); });
  $('#resetSizes').addEventListener('click', () => { state.sizes = defaults().sizes; buildSizes(); changed(); });
  $('#download').addEventListener('click', download);
  window.addEventListener('resize', redraw);
  redraw();
}

start().catch(err => { $('#status').textContent = `Couldn't load hoboHUD: ${err.message}`; });
