// Live preview of the in-game HUD, drawn in TF2's units: 480 tall, width by screen shape.
// Positions come from hoboHUD's .res files (hudlayout.res and the element files).

import { recolourVtf, vtfToCanvas } from './vtf.js?v=c34ce637b9';
import { hex2rgb, mix, rgb2hex, texOpacity } from './settings.js?v=c34ce637b9';
import { BLOCKS, blocksFor, rectOf } from './layout.js?v=c34ce637b9';

const TEX = 'materials/vgui/replay/thumbnails/hobohud/';
const NEEDED = ['hud_box', 'hud_box_blu', 'teamstatus_timer', 'teamstatus_red', 'teamstatus_blu',
                'panel_red', 'panel_blu', 'panel_neutral', 'hud_box_ammo', 'hud_box_ammo_blu', 'logo', 'icon_options', 'icon_advoptions', 'icon_contracker',
                'findgame_box', 'icon_report', 'icon_vote', 'icon_mute', 'icon_coach'];
const FALLBACK = 'sans-serif';
// Cute Pixel (bundled): 1024 em, Windows ascent 768 / descent 256
const CUTE = { family: 'hobo-cutepixel', upem: 1024, asc: 768, desc: 256 };

export class Preview {
  constructor(canvas, manifest, fetchBytes) {
    this.canvas = canvas;
    this.ctx = canvas.getContext('2d');
    this.manifest = manifest;
    this.raw = {};            // texture name -> original VTF bytes
    this.tex = {};            // texture name -> recoloured canvas
    this.fetchBytes = fetchBytes;
    this.team = 'red';
    this.aspect = 16 / 9;
    this.state = null;
    this.talls = {};
    this.texKey = '';
  }

  async load() {
    const bg = new Image();
    const bgReady = new Promise(res => { bg.onload = res; bg.onerror = res; });
    bg.src = 'img/preview_bg.jpg?v=c34ce637b9';
    this.mvmBg = new Image(); this.mvmBg.src = 'img/preview_mvm.jpg';
    this.menuBg = {};
    for (const t of ['day', 'night']) { const im = new Image(); im.src = `img/menu_${t}.jpg?v=c34ce637b9`; this.menuBg[t] = im; }
    // fonts: Cute Pixel (body), Tiny5 drawn at Daydream's measured sizes (headings)
    const cute = new FontFace('hobo-cutepixel', 'url(fonts/CutePixel.ttf?v=c34ce637b9)');
    await cute.load().then(ff => document.fonts.add(ff)).catch(() => {});
    this.dd = await (await fetch('fonts/daydream-metrics.json?v=c34ce637b9')).json();
    // stand-in letters drawn as shapes (Tiny5 outlines), not as a font: the same on every system
    const sg = await (await fetch('fonts/standin-glyphs.json?v=c34ce637b9')).json();
    this.standin = Object.fromEntries(Object.entries(sg.glyphs).map(([ch, gl]) => [ch, { a: gl.a, path: gl.d ? new Path2D(gl.d) : null }]));
    await Promise.all(NEEDED.map(async n => { this.raw[n] = await this.fetchBytes(TEX + n + '.vtf'); }));
    await bgReady;
    this.bg = bg.naturalWidth ? bg : null;
  }

  info(n) { return this.manifest.textures[TEX + n + '.vtf']; }

  // recolour the preview textures when a texture colour changed
  refreshTextures(colours, backgrounds) {
    const key = ['accent', 'red', 'blu', 'panel', 'outline', 'dim'].map(k => colours[k]).join() + JSON.stringify(backgrounds);
    if (key === this.texKey) return;
    this.texKey = key;
    for (const n of NEEDED) {
      const info = this.info(n);
      this.tex[n] = vtfToCanvas(recolourVtf(this.raw[n], info, colours, texOpacity(n, backgrounds)), info);
    }
  }

  // state: { colours, sizes, talls (font -> default tall), fonts: {head, body} family names or null }
  draw(state) {
    this.state = state;
    this.refreshTextures(state.colours, state.backgrounds || {});
    const H = 480, W = H * this.aspect;
    const cssW = this.canvas.clientWidth || 960;
    const scale = (cssW * (window.devicePixelRatio || 1)) / W;
    this.canvas.width = Math.round(W * scale);
    this.canvas.height = Math.round(H * scale);
    this.canvas.style.aspectRatio = `${W} / ${H}`;
    const g = this.ctx;
    // zoom and pan (TF2 units of the visible top-left corner); this.scale is device px per unit
    const z = this.zoom || 1;
    this.clampPan(W, H);
    g.setTransform(1, 0, 0, 1, 0, 0);
    g.fillStyle = '#000'; g.fillRect(0, 0, this.canvas.width, this.canvas.height);
    g.setTransform(scale * z, 0, 0, scale * z, -this.panX * scale * z, -this.panY * scale * z);
    g.imageSmoothingEnabled = true;
    g.imageSmoothingQuality = 'high';
    this.W = W; this.H = H; this.scale = scale * z;
    this.mini = state.mode === 'min';
    this.modeName = this.mini ? 'min' : 'normal';
    if (state.view === 'menu') {
      this.blocks = state.menuBlocks;
      this.modeName = state.menuLayout;
      this.rects = Object.fromEntries(this.blocks.map(b => [b.id, this.rect(b)]));
      this.menu(g, W, H);
      this.overlay(g);
      return;
    }
    this.mvm = state.game === 'mvm';
    this.blocks = blocksFor(this.modeName, state.optOn, state.game);
    this.rects = Object.fromEntries(BLOCKS.map(b => [b.id, this.rect(b)]));

    this.scene(g, W, H);
    if (this.mvm) this.mvmParts(g); else this.topBar(g, W);
    this.killfeed(g, W);
    this.chat(g);
    this.targetId(g, W);
    this.healer(g);
    this.crosshair(g, W, H);
    if (this.mini) this.miniNumbers(g); else this.healthAmmo(g, W);
    this.meter(g);
    if (state.optOn('crosshair_uber') === 'on') this.uberBar(g);
    if (!this.mini && state.optOn('killstreak') === 'on') this.killstreak(g);
    if (this.mvm) this.canteen(g);
    this.healNumber(g);
    this.overlay(g);
  }

  // block rect on this screen; target / healer stay centred sideways
  rect(b) {
    const r = rectOf(this.state, b, this.W, this.modeName);
    if (b.axes === 'y') r.x = this.W / 2 - b.w / 2;
    return r;
  }

  // outlines: every movable block when "show" is on, the hovered one, and the selected one
  overlay(g) {
    this.drawGrid(g);
    this.drawGuides(g);
    const sel = this.state.selected, hov = this.hover, k = 1 / (this.zoom || 1);
    for (const b of this.blocks) {
      if (!this.shown(b)) continue;
      const r = this.rects[b.id], on = b.id === sel;
      if (!on && b.id !== hov && !this.state.showBlocks) continue;
      g.save();
      const m = 1.5 * k;
      g.lineWidth = (on ? 1.2 : 0.8) * k;
      g.setLineDash(on ? [] : [3 * k, 2 * k]);
      g.strokeStyle = on ? '#ffd34d' : 'rgba(255,255,255,.75)';
      g.strokeRect(r.x - m, r.y - m, r.w + 2 * m, r.h + 2 * m);
      if (on || b.id === hov) {
        g.font = `${7 * k}px system-ui, sans-serif`;
        const label = b.label, tw = g.measureText(label).width + 6 * k;
        const ly = r.y - 11 * k < this.panY ? r.y + r.h + 2 * k : r.y - 11 * k;
        g.fillStyle = on ? '#ffd34d' : 'rgba(0,0,0,.7)';
        g.fillRect(r.x - m, ly, tw, 9 * k);
        g.fillStyle = on ? '#000' : '#fff';
        g.textBaseline = 'middle'; g.textAlign = 'left';
        g.fillText(label, r.x + m, ly + 4.7 * k);
      }
      g.restore();
    }
  }

  // alignment grid: every `size` units, counted from the screen's centre sideways (as TF2's "c"
  // positions are) and from the top downwards; the centre lines are brighter. 1 device pixel wide.
  drawGrid(g) {
    const size = this.state.grid;
    if (!size) return;
    const W = this.W, H = this.H, px = 1 / this.scale, cx = W / 2;
    const snapPx = v => (Math.round(v * this.scale) + 0.5) / this.scale;
    g.save();
    g.lineWidth = px;
    g.strokeStyle = 'rgba(255,255,255,.16)';
    g.beginPath();
    for (let k = Math.ceil(-cx / size); cx + k * size <= W; k++) {
      if (k === 0) continue;
      const x = snapPx(cx + k * size); g.moveTo(x, 0); g.lineTo(x, H);
    }
    for (let y = size; y < H; y += size) { const yy = snapPx(y); g.moveTo(0, yy); g.lineTo(W, yy); }
    g.stroke();
    // centre lines
    g.strokeStyle = 'rgba(216,64,64,.75)';
    g.beginPath();
    g.moveTo(snapPx(cx), 0); g.lineTo(snapPx(cx), H);
    g.moveTo(0, snapPx(H / 2)); g.lineTo(W, snapPx(H / 2));
    g.stroke();
    g.restore();
  }

  // smart guides: lines a dragged part has snapped to (state.guides: [{x}|{y}])
  drawGuides(g) {
    const gs = this.state.guides;
    if (!gs || !gs.length) return;
    const px = 1 / this.scale, snapPx = v => (Math.round(v * this.scale) + 0.5) / this.scale;
    g.save();
    g.lineWidth = px;
    g.strokeStyle = '#ff4fd8';
    g.beginPath();
    for (const l of gs) {
      if (l.x != null) { const x = snapPx(l.x); g.moveTo(x, 0); g.lineTo(x, this.H); }
      else { const y = snapPx(l.y); g.moveTo(0, y); g.lineTo(this.W, y); }
    }
    g.stroke();
    g.restore();
  }

  // edges and middles every visible part (but `skip`) and the screen offer to snap to
  snapTargets(skip) {
    const xs = [0, this.W / 2, this.W], ys = [0, this.H / 2, this.H];
    for (const b of this.blocks || []) {
      if (b.id === skip || !this.shown(b)) continue;
      const r = this.rects && this.rects[b.id];
      if (!r) continue;
      xs.push(r.x, r.x + r.w / 2, r.x + r.w); ys.push(r.y, r.y + r.h / 2, r.y + r.h);
    }
    return { xs, ys };
  }

  // parts that only show in some games (MvM canteen): drawn when their preview switch is on or
  // while selected
  shown(b) { return true; }

  // which block is under a point (TF2 units), topmost first
  hit(x, y) {
    for (const b of (this.blocks || []).slice().reverse()) {
      if (!this.shown(b)) continue;
      const r = this.rects && this.rects[b.id];
      if (r && x >= r.x - 2 && x <= r.x + r.w + 2 && y >= r.y - 2 && y <= r.y + r.h + 2) return b.id;
    }
    return null;
  }
  toUnits(ev) {
    const box = this.canvas.getBoundingClientRect(), z = this.zoom || 1;
    return [this.panX + (ev.clientX - box.left) / box.width * this.W / z,
            this.panY + (ev.clientY - box.top) / box.height * this.H / z];
  }

  // ---------------------------------------------------------------- zoom
  clampPan(W = this.W, H = this.H) {
    const z = this.zoom || 1;
    this.panX = Math.max(0, Math.min(W - W / z, this.panX || 0));
    this.panY = Math.max(0, Math.min(H - H / z, this.panY || 0));
  }
  // zoom to z keeping the unit point (ux, uy) where it is on screen
  zoomTo(z, ux = this.panX + this.W / (2 * (this.zoom || 1)), uy = this.panY + this.H / (2 * (this.zoom || 1))) {
    const old = this.zoom || 1;
    z = Math.max(1, Math.min(16, z));
    const fx = (ux - this.panX) * old / this.W, fy = (uy - this.panY) * old / this.H;
    this.zoom = z;
    this.panX = ux - fx * this.W / z; this.panY = uy - fy * this.H / z;
    this.clampPan();
  }
  panBy(dxUnits, dyUnits) { this.panX += dxUnits; this.panY += dyUnits; this.clampPan(); }

  // ---------------------------------------------------------------- helpers
  c(x) { return this.W / 2 + x; }                       // "c-143" -> c(-143)
  col(id) { return this.state.colours[id]; }
  tallOf(name) {
    const base = this.state.talls[name] || 12;
    const group = this.state.groupOf[name];
    return Math.max(1, Math.round(base * (group ? this.state.sizes[group] : 100) / 100));
  }

  // how a text is drawn: font, em size, baseline from the top of its line, and its width.
  // TF2's "tall" is the line height (Windows ascent + descent); a label centres that line in its box.
  layout(g, s, role, name) {
    const tall = this.tallOf(name);
    const up = this.state.fonts[role];
    if (role === 'head' && !up) {
      // Daydream isn't on the site: each letter is a Tiny5 outline stretched to Daydream's measured
      // letter box (advance width; glyphs reach 384 below to 768 above the baseline)
      const d = this.dd, cell = d.winAscent + d.winDescent, k = tall / cell;
      const text = s.toUpperCase();
      let adv = 0;
      for (const ch of s) adv += d.advances[ch] ?? d.advances[ch.toUpperCase()] ?? 1152;
      return { standin: true, text, chars: [...s], width: adv * k, k, base: tall * d.winAscent / cell, tall };
    }
    const m = up ? { family: `hobo-${role}`, ...up.metrics } : role === 'body' ? CUTE : { family: 'sans-serif', upem: 1, asc: 0.8, desc: 0.2 };
    const cell = m.asc + m.desc;
    g.font = `${(tall * m.upem / cell).toFixed(2)}px "${m.family}", ${FALLBACK}`;
    const width = g.measureText(s).width;
    return { text: s, font: g.font, base: tall * m.asc / cell, width, sx: 1, tall };
  }
  measure(g, s, role, name) { return this.layout(g, s, role, name).width; }

  text(g, s, role, name, colour, x, y, w, h, align = 'center') {
    const L = this.layout(g, s, role, name);
    const tx = align === 'center' ? x + (w - L.width) / 2 : align === 'right' ? x + w - L.width : x;
    const ty = y + (h - L.tall) / 2 + L.base;
    if (L.standin) { this.drawStandin(g, L, tx, ty, colour); return; }
    g.save();
    g.font = L.font;
    g.fillStyle = colour;
    g.textBaseline = 'alphabetic';
    g.textAlign = 'left';
    g.translate(tx, ty);
    if (L.sx !== 1) g.scale(L.sx, 1);
    g.fillText(L.text, 0, 0);
    g.restore();
  }
  drawStandin(g, L, x, y, colour) {
    const d = this.dd;
    g.save();
    g.fillStyle = colour;
    let pen = x;
    for (const ch of L.chars) {
      const up = ch.toUpperCase();
      const adv = d.advances[ch] ?? d.advances[up] ?? 1152;
      const gl = this.standin[up] || this.standin[ch];
      if (gl && gl.path) {
        // Tiny5 ink spans x -48.. and y -48..688; map it onto Daydream's box
        const sx = adv / gl.a * L.k, sy = 1152 / 736 * L.k;
        g.save();
        g.translate(pen + 48 * sx, y + 384 * L.k - 48 * sy);
        g.scale(sx, -sy);
        g.fill(gl.path);
        g.restore();
      }
      pen += adv * L.k;
    }
    g.restore();
  }

  img(g, n, x, y, w, h) { const t = this.tex[n]; if (t) g.drawImage(t, x, y, w, h); }
  nine(g, n, x, y, w, h, src = 8, dst = 3) {
    const t = this.tex[n]; if (!t) return;
    const sw = t.width, sh = t.height;
    const xs = [0, src, sw - src, sw], ys = [0, src, sh - src, sh];
    const xd = [x, x + dst, x + w - dst, x + w], yd = [y, y + dst, y + h - dst, y + h];
    for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++)
      g.drawImage(t, xs[i], ys[j], xs[i + 1] - xs[i], ys[j + 1] - ys[j], xd[i], yd[j], xd[i + 1] - xd[i], yd[j + 1] - yd[j]);
  }
  rgba(hex, a) { const c = hex2rgb(hex); return `rgba(${c[0]},${c[1]},${c[2]},${a})`; }

  // ---------------------------------------------------------------- scene
  scene(g, W, H) {
    const bgImg = this.mvm && this.mvmBg.complete && this.mvmBg.naturalWidth ? this.mvmBg : this.bg;
    if (bgImg) {
      // cover the screen, cropping the sides on narrower shapes
      const im = bgImg;
      const ir = im.naturalWidth / im.naturalHeight, sr = W / H;
      let sw = im.naturalWidth, sh = im.naturalHeight, sx = 0, sy = 0;
      if (ir > sr) { sw = sh * sr; sx = (im.naturalWidth - sw) / 2; } else { sh = sw / sr; sy = (im.naturalHeight - sh) / 2; }
      g.drawImage(im, sx, sy, sw, sh, 0, 0, W, H);
    } else {
      g.fillStyle = '#4a4440'; g.fillRect(0, 0, W, H);
    }
  }

  // timer + team boxes (hudmatchstatus.res / hudobjectivetimepanel.res)
  topBar(g) {
    if (this.mini) {    // minimal HUD hides the team boxes; the timer stays
      const t = this.rects.timer;
      this.img(g, 'teamstatus_timer', t.x, t.y, t.w, t.h);
      this.text(g, '4:20', 'body', 'HoboTimer', this.col('text'), t.x, t.y + 1, t.w, t.h);
      return;
    }
    const R = this.rects.topbar, ox = R.x + 181 - this.W / 2, oy = R.y - 2;   // shift from the default spot
    const tx = this.c(-33) + ox, ty = 17 + oy;
    if (this.state.teamStatus) {
      this.img(g, 'teamstatus_blu', this.c(-181) + ox, 2 + oy, 139, 26);
      this.img(g, 'teamstatus_red', this.c(44) + ox, 2 + oy, 139, 26);
      g.fillStyle = 'rgba(0,0,0,.28)';
      for (let i = 0; i < 6; i++) {
        g.fillRect(this.c(-60 - i * 20) + ox, 7 + oy, 16, 16);
        g.fillRect(this.c(52 + i * 20) + ox, 7 + oy, 16, 16);
      }
    }
    this.img(g, 'teamstatus_timer', tx, ty, 66, 26);
    this.text(g, '4:20', 'body', 'HoboTimer', this.col('text'), tx, ty + 1, 66, 26);
  }

  // killfeed (hudlayout.res HudDeathNotice): right-aligned rows from y 18, 14 tall, 3 apart
  killfeed(g) {
    const R = this.rects.killfeed, left = (this.state.positions?.killfeed?.ax) === 'l';
    const rows = [
      { a: 'Lord Hobo!', at: 'red', b: 'Heavy', bt: 'blu', local: true },
      { a: 'Scout', at: 'blu', b: 'Pyro', bt: 'red' },
      { a: 'Sniper', at: 'red', b: 'Medic', bt: 'blu' },
    ];
    let y = R.y;
    for (const r of rows) {
      const wa = this.measure(g, r.a, 'body', 'HoboKill'), wb = this.measure(g, r.b, 'body', 'HoboKill'), icon = 18;
      const w = wa + wb + icon + 18, x = left ? R.x : R.x + R.w - w;
      const bgs = this.state.backgrounds || {};
      const op = id => ((bgs[id] && bgs[id].fill) ?? 100) / 100;
      g.fillStyle = r.local ? this.rgba(this.col('outline'), 235 / 255 * op('killfeedLocal')) : this.rgba(this.col('panel'), 215 / 255 * op('killfeed'));
      g.fillRect(x, y, w, 14);
      const nameCol = t => r.local ? this.col('panel') : rgb2hex(mix(hex2rgb(this.col(t)), [255, 255, 255], t === 'blu' ? 0.3 : 0.1));
      this.text(g, r.a, 'body', 'HoboKill', nameCol(r.at), x + 6, y, wa, 14, 'left');
      g.fillStyle = r.local ? this.col('panel') : this.col('text');
      g.fillRect(x + 6 + wa + 4, y + 5, icon - 4, 4);
      g.fillRect(x + 6 + wa + 4, y + 4, 4, 6);
      this.text(g, r.b, 'body', 'HoboKill', nameCol(r.bt), x + 6 + wa + icon + 2, y, wb, 14, 'left');
      y += 17;
    }
  }

  // chat: the last lines sit at the bottom of the chat area
  chat(g) {
    const R = this.rects.chat;
    const lines = [
      ['Scout', 'blu', ': gg'],
      ['Lord Hobo!', 'red', ': push the cart'],
      ['*DEAD* Pyro', 'red', ': medic!'],
    ];
    let y = R.y + R.h - 16 - lines.length * (this.state.chatTall + 2);
    this.state.talls.ChatFont = this.state.chatTall;
    for (const [name, t, msg] of lines) {
      const nc = rgb2hex(mix(hex2rgb(this.col(t)), [255, 255, 255], t === 'blu' ? 0.3 : 0.1));
      const w = this.measure(g, name, 'body', 'ChatFont');
      this.text(g, name, 'body', 'ChatFont', nc, R.x + 2, y, w, 12, 'left');
      this.text(g, msg, 'body', 'ChatFont', this.col('text'), R.x + 2 + w, y, 200, 12, 'left');
      y += this.state.chatTall + 2;
    }
  }

  // who you're aiming at: enemy team's panel
  targetId(g) {
    const R = this.rects.target, enemy = this.team === 'red' ? 'blu' : 'red';
    this.nine(g, `panel_${enemy}`, R.x, R.y, R.w, R.h);
    this.text(g, 'Heavy Weapons Guy', 'body', 'HoboBody', this.col('text'), R.x, R.y, R.w, R.h);
  }
  // Medic pop-up: your own team's panel
  healer(g) {
    const R = this.rects.healer;
    this.nine(g, `panel_${this.team}`, R.x, R.y, R.w, R.h);
    this.text(g, 'Healer: Medic', 'body', 'HoboBody', this.col('text'), R.x, R.y, R.w, R.h);
  }

  crosshair(g, W, H) {
    g.fillStyle = this.col('text');
    const cx = W / 2, cy = H / 2;
    g.fillRect(cx - 5, cy - 0.5, 3.5, 1); g.fillRect(cx + 1.5, cy - 0.5, 3.5, 1);
    g.fillRect(cx - 0.5, cy - 5, 1, 3.5); g.fillRect(cx - 0.5, cy + 1.5, 1, 3.5);
  }

  healthAmmo(g) {
    const box = this.team === 'red' ? 'hud_box' : 'hud_box_blu';
    const h = this.rects.health, a = this.rects.ammo;
    this.img(g, box, h.x, h.y, h.w, h.h);
    this.text(g, this.hpText(), 'head', 'HoboHuge', this.hpColour(), h.x, h.y, h.w, h.h);
    this.img(g, this.team === 'red' ? 'hud_box_ammo' : 'hud_box_ammo_blu', a.x, a.y, a.w, a.h);
    this.text(g, '6', 'head', 'HoboHuge', this.col('text'), a.x, a.y, 66, a.h);
    this.text(g, '32', 'head', 'HoboM', this.col('text'), a.x + 62, a.y + 20, 30, 18);
  }

  // minimal HUD: shadowed numbers either side of the crosshair, no boxes
  miniNumbers(g) {
    const h = this.rects.minHealth, a = this.rects.minAmmo;
    g.save();
    g.shadowColor = 'rgba(0,0,0,.85)'; g.shadowOffsetX = 1; g.shadowOffsetY = 1; g.shadowBlur = 0;
    this.text(g, this.hpText(), 'head', 'HoboMini', this.hpColour(), h.x, h.y, h.w, h.h, 'right');
    this.text(g, '6', 'head', 'HoboMini', this.col('text'), a.x, a.y, 30, a.h, 'left');
    this.text(g, '32', 'head', 'HoboMiniS', this.col('text'), a.x + 22, a.y + 2, 30, a.h, 'left');
    g.restore();
  }

  hpText() { return { over: '185', low: '38' }[this.state.hp] || '150'; }
  hpColour() { return this.state.hp === 'over' ? this.col('overheal') : this.state.hp === 'low' ? this.col('lowhp') : this.col('text'); }

  // Medic's ubercharge bar by the crosshair (filled part only)
  uberBar(g) {
    const R = this.rects.uber;
    g.fillStyle = this.col('charge');
    g.fillRect(R.x, R.y, R.w * 0.65, R.h);
  }

  // killstreak count (huditemeffectmeter_killstreak.res), right-aligned
  killstreak(g) {
    const R = this.rects.killstreak;
    this.text(g, '7', 'head', 'HoboXS', this.col('text'), R.x, R.y, R.w, R.h, 'right');
  }

  // Mann vs. Machine: wave bar, credits, ready-up hint and countdown, boss health bar
  mvmParts(g) {
    const R = this.rects;
    const w = R.mvmWave;
    this.nine(g, 'panel_neutral', w.x, w.y, w.w, w.h);
    this.text(g, 'wave 3 / 7', 'head', 'HoboS', this.col('text'), w.x, w.y + 4, w.w, 15);
    g.fillStyle = this.rgba(this.col('dim'), 200 / 255); g.fillRect(w.x + 60, w.y + 18, 80, 5);
    g.fillStyle = this.col('accent'); g.fillRect(w.x + 60, w.y + 18, 52, 5);
    // robot icons under the bar are the game's own
    for (let i = 0; i < 6; i++) {
      g.fillStyle = 'rgba(20,20,20,.75)'; g.fillRect(w.x + 22 + i * 27, w.y + 38, 22, 22);
      g.fillStyle = 'rgba(255,255,255,.55)'; g.fillRect(w.x + 28 + i * 27, w.y + 42, 10, 12);
    }
    const c = R.mvmCredits;
    g.fillStyle = this.col('outline'); g.fillRect(c.x, c.y, c.w, c.h);
    g.fillStyle = this.rgba(this.col('panel'), 235 / 255); g.fillRect(c.x + 1, c.y + 1, c.w - 2, c.h - 2);
    this.text(g, '$450', 'body', 'HoboTimer', this.col('text'), c.x, c.y + 1, c.w, c.h);
    const r = R.mvmReady;
    this.text(g, 'Press F4 to ready up', 'body', 'HoboBody', this.col('text'), r.x, r.y, r.w, r.h);
    const d = R.mvmCountdown;
    this.nine(g, 'panel_neutral', d.x, d.y, d.w, d.h);
    this.text(g, '10', 'head', 'HoboXL', this.col('text'), d.x, d.y, d.w, d.h);
    const b = R.mvmBoss;
    g.fillStyle = 'rgba(0,0,0,.55)'; g.fillRect(b.x + 12, b.y + 14, 176, 22);
    g.fillStyle = '#7bc043'; g.fillRect(b.x + 15, b.y + 16, 120, 18);
    g.strokeStyle = '#c9b78a'; g.lineWidth = 2; g.strokeRect(b.x + 12, b.y + 14, 176, 22);
  }

  // MvM canteen: hint on top, icon + charges under it
  canteen(g) {
    const R = this.rects.canteen;
    this.text(g, "'H' to become crit boosted", 'head', 'HoboS', this.col('text'), R.x, R.y, R.w, 14);
    const cx = R.x + R.w / 2;
    g.fillStyle = this.col('accent');
    g.beginPath(); g.arc(cx - 23, R.y + 20, 6, 0, Math.PI * 2); g.fill();
    this.text(g, '3', 'head', 'HoboS', this.col('text'), R.x, R.y + 19, R.w, 10);
  }

  // a heal number floating over you
  healNumber(g) {
    const t = this.rects.target;
    this.text(g, '+27', 'body', 'HoboDmg', this.col('heal'), t.x + t.w - 6, t.y - 26, 40, 18, 'left');
  }

  // ---------------------------------------------------------------- main menu
  // Fixed parts (footer bar, Find Game) where hoboHUD has them; movable parts from this.rects.
  menu(g, W, H) {
    const match = this.state.menuCtx === 'match';
    const bgName = this.state.menuBg, video = bgName !== 'flat';
    const cover = im => {
      const ir = im.naturalWidth / im.naturalHeight, sr = W / H;
      let sw = im.naturalWidth, sh = im.naturalHeight, sx = 0, sy = 0;
      if (ir > sr) { sw = sh * sr; sx = (im.naturalWidth - sw) / 2; } else { sh = sw / sr; sy = (im.naturalHeight - sh) / 2; }
      g.drawImage(im, sx, sy, sw, sh, 0, 0, W, H);
    };
    const still = this.menuBg[bgName];
    if (match) {                         // Escape menu in a match: the game, dimmed
      if (this.bg) cover(this.bg);
      g.fillStyle = 'rgba(22,20,18,.78)'; g.fillRect(0, 0, W, H);
    } else if (video && still && still.complete && still.naturalWidth) cover(still);
    else { g.fillStyle = this.col('panel'); g.fillRect(0, 0, W, H); }

    const R = this.rects;
    const head = (s, x, y, w, h, align = 'left', name = 'HoboXL', col = this.col('text')) =>
      this.text(g, s, 'head', name, col, x, y, w, h, align);
    // footer bar
    g.fillStyle = this.col('panel'); g.fillRect(0, 421, W, 62);
    g.fillStyle = this.col('accent'); g.fillRect(0, 420, W, 1);
    // top bar: chat, party slots, Find Game (fixed)
    if (R.mChat) head('chat', R.mChat.x, R.mChat.y, R.mChat.w, R.mChat.h);
    if (R.mParty) {
      g.strokeStyle = this.rgba(this.col('dim'), 1); g.lineWidth = 0.8;
      for (let i = 0; i < 6; i++) g.strokeRect(R.mParty.x + i * 24.6, R.mParty.y, 23, 23);
    }
    const fx = W - 181, fy = 17;
    g.strokeStyle = this.col('accent'); g.lineWidth = 1.2; g.strokeRect(fx, fy, 145, 23);
    head('find game', fx, fy, 145, 23, 'center', 'HoboL');
    if (match) { g.strokeRect(fx - 148, fy, 145, 23); head('resume', fx - 148, fy, 145, 23, 'center', 'HoboL'); }
    g.fillStyle = this.col('accent'); g.fillRect(fx + 147, fy, 23, 23);
    this.text(g, 'X', 'head', 'HoboL', this.col('text'), fx + 147, fy, 23, 23);
    // buttons
    if (R.mButtons) ['create', 'servers', 'inventory'].forEach((b, i) => head(b, R.mButtons.x, R.mButtons.y + i * 27, 160, 24));
    if (R.mStoreQuit) { head('store', R.mStoreQuit.x, R.mStoreQuit.y, 90, 24); head('quit', R.mStoreQuit.x + 122, R.mStoreQuit.y, 88, 24); }
    if (R.mMatchButtons) ['create', 'servers', 'inventory', 'store', 'quit'].forEach((b, i) =>
      head(b, R.mMatchButtons.x, R.mMatchButtons.y + i * 27, 160, 24));
    if (R.mMatchIcons) ['icon_report', 'icon_vote', 'icon_mute', 'icon_coach'].forEach((n, i) =>
      this.img(g, n, R.mMatchIcons.x + i * 37, R.mMatchIcons.y, 28, 28));
    if (R.mLogo) this.img(g, 'logo', R.mLogo.x, R.mLogo.y, 210, 38);
    if (R.mIcons) ['icon_options', 'icon_advoptions', 'icon_contracker'].forEach((n, i) =>
      this.img(g, n, R.mIcons.x + i * 37, R.mIcons.y, 28, 28));
    if (R.mHudOptions) head('hud options', R.mHudOptions.x, R.mHudOptions.y, 200, 24, 'right');
    if (R.mNoti) {
      const r = R.mNoti;
      g.strokeStyle = this.col('text'); g.lineWidth = 1; g.strokeRect(r.x + 3, r.y + 3, r.w - 6, r.h - 6);
      this.text(g, '!', 'head', 'HoboS', this.col('text'), r.x, r.y, r.w, r.h);
    }
    if (R.mFriends && !this.friendsOff()) {
      const r = R.mFriends;
      g.fillStyle = this.rgba(this.col('panel'), 0.85); g.fillRect(r.x, r.y, r.w, r.h);
      this.text(g, 'Friends', 'head', 'HoboS', this.col('dim'), r.x + 6, r.y + 4, 100, 10, 'left');
      ['Scout main', 'Lord Hobo!', 'Engie'].forEach((n, i) =>
        this.text(g, n, 'body', 'HoboBody', this.col('text'), r.x + 6, r.y + 18 + i * 16, 190, 14, 'left'));
    }
  }
  friendsOff() { return this.state.optOn('friends_list') === 'off'; }

  // item meter (huditemeffectmeter.res): label on top, thin bar under it
  meter(g) {
    const R = this.rects.meter;
    this.text(g, 'CHARGE', 'head', 'HoboS', this.col('text'), R.x, R.y, R.w, 14);
    g.fillStyle = this.rgba(this.col('dim'), 1);
    g.fillRect(R.x + 32, R.y + 15, 26, 3);
    g.fillStyle = this.col('text');
    g.fillRect(R.x + 32, R.y + 15, 17, 3);
  }
}
