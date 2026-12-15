// Live preview of the in-game HUD, drawn in TF2's units: 480 tall, width by screen shape.
// Positions come from hoboHUD's .res files (hudlayout.res and the element files).

import { recolourVtf, vtfToCanvas } from './vtf.js';
import { hex2rgb, mix, rgb2hex } from './settings.js';
import { BLOCKS, blocksFor, rectOf } from './layout.js';

const TEX = 'materials/vgui/replay/thumbnails/hobohud/';
const NEEDED = ['hud_box', 'hud_box_blu', 'teamstatus_timer', 'teamstatus_red', 'teamstatus_blu',
                'panel_red', 'panel_blu'];
const FALLBACK = '"Comic Sans MS", "Comic Neue", "Chalkboard SE", cursive';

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
    bg.src = 'img/preview_bg.jpg';
    await Promise.all(NEEDED.map(async n => { this.raw[n] = await this.fetchBytes(TEX + n + '.vtf'); }));
    await bgReady;
    this.bg = bg.naturalWidth ? bg : null;
  }

  info(n) { return this.manifest.textures[TEX + n + '.vtf']; }

  // recolour the preview textures when a texture colour changed
  refreshTextures(colours) {
    const key = ['accent', 'red', 'blu', 'panel', 'outline', 'dim'].map(k => colours[k]).join();
    if (key === this.texKey) return;
    this.texKey = key;
    for (const n of NEEDED) {
      const info = this.info(n);
      this.tex[n] = vtfToCanvas(recolourVtf(this.raw[n], info, colours), info);
    }
  }

  // state: { colours, sizes, talls (font -> default tall), fonts: {head, body} family names or null }
  draw(state) {
    this.state = state;
    this.refreshTextures(state.colours);
    const H = 480, W = H * this.aspect;
    const cssW = this.canvas.clientWidth || 960;
    const scale = (cssW * (window.devicePixelRatio || 1)) / W;
    this.canvas.width = Math.round(W * scale);
    this.canvas.height = Math.round(H * scale);
    this.canvas.style.aspectRatio = `${W} / ${H}`;
    const g = this.ctx;
    g.setTransform(scale, 0, 0, scale, 0, 0);
    g.imageSmoothingEnabled = true;
    g.imageSmoothingQuality = 'high';
    this.W = W; this.H = H; this.scale = scale;
    this.mini = state.mode === 'min';
    this.blocks = blocksFor(this.mini ? 'min' : 'normal');
    this.rects = Object.fromEntries(BLOCKS.map(b => [b.id, this.rect(b)]));

    this.scene(g, W, H);
    this.topBar(g, W);
    this.killfeed(g, W);
    this.chat(g);
    this.targetId(g, W);
    this.healer(g);
    this.crosshair(g, W, H);
    if (this.mini) this.miniNumbers(g); else this.healthAmmo(g, W);
    this.meter(g);
    this.overlay(g);
  }

  // block rect on this screen; target / healer stay centred sideways
  rect(b) {
    const r = rectOf(this.state, b, this.W);
    if (b.axes === 'y') r.x = this.W / 2 - b.w / 2;
    return r;
  }

  // outlines: every movable block when "show" is on, the hovered one, and the selected one
  overlay(g) {
    const sel = this.state.selected, hov = this.hover;
    for (const b of this.blocks) {
      const r = this.rects[b.id], on = b.id === sel;
      if (!on && b.id !== hov && !this.state.showBlocks) continue;
      g.save();
      g.lineWidth = on ? 1.2 : 0.8;
      g.setLineDash(on ? [] : [3, 2]);
      g.strokeStyle = on ? '#ffd34d' : 'rgba(255,255,255,.75)';
      g.strokeRect(r.x - 1.5, r.y - 1.5, r.w + 3, r.h + 3);
      if (on || b.id === hov) {
        g.font = '7px system-ui, sans-serif';
        const label = b.label, tw = g.measureText(label).width + 6;
        const ly = r.y - 11 < 0 ? r.y + r.h + 2 : r.y - 11;
        g.fillStyle = on ? '#ffd34d' : 'rgba(0,0,0,.7)';
        g.fillRect(r.x - 1.5, ly, tw, 9);
        g.fillStyle = on ? '#000' : '#fff';
        g.textBaseline = 'middle'; g.textAlign = 'left';
        g.fillText(label, r.x + 1.5, ly + 4.7);
      }
      g.restore();
    }
  }

  // which block is under a point (TF2 units), topmost first
  hit(x, y) {
    for (const b of (this.blocks || []).slice().reverse()) {
      const r = this.rects && this.rects[b.id];
      if (r && x >= r.x - 2 && x <= r.x + r.w + 2 && y >= r.y - 2 && y <= r.y + r.h + 2) return b.id;
    }
    return null;
  }
  toUnits(ev) {
    const box = this.canvas.getBoundingClientRect();
    return [(ev.clientX - box.left) / box.width * this.W, (ev.clientY - box.top) / box.height * this.H];
  }

  // ---------------------------------------------------------------- helpers
  c(x) { return this.W / 2 + x; }                       // "c-143" -> c(-143)
  col(id) { return this.state.colours[id]; }
  font(role, name) {
    const base = this.state.talls[name] || 12;
    const group = this.state.groupOf[name];
    const tall = Math.max(1, Math.round(base * (group ? this.state.sizes[group] : 100) / 100));
    const fam = this.state.fonts[role] ? `"hobo-${role}", ${FALLBACK}` : FALLBACK;
    // TF2's "tall" is the line height; glyphs are a bit smaller
    return `${(tall * 0.78).toFixed(2)}px ${fam}`;
  }
  text(g, s, role, name, colour, x, y, w, h, align = 'center') {
    g.font = this.font(role, name);
    g.fillStyle = colour;
    g.textBaseline = 'middle';
    g.textAlign = align;
    const tx = align === 'center' ? x + w / 2 : align === 'right' ? x + w : x;
    g.fillText(s, tx, y + h / 2 + 0.5);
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
    if (this.bg) {
      // cover the screen, cropping the sides on narrower shapes
      const ir = this.bg.naturalWidth / this.bg.naturalHeight, sr = W / H;
      let sw = this.bg.naturalWidth, sh = this.bg.naturalHeight, sx = 0, sy = 0;
      if (ir > sr) { sw = sh * sr; sx = (this.bg.naturalWidth - sw) / 2; } else { sh = sw / sr; sy = (this.bg.naturalHeight - sh) / 2; }
      g.drawImage(this.bg, sx, sy, sw, sh, 0, 0, W, H);
    } else {
      g.fillStyle = '#4a4440'; g.fillRect(0, 0, W, H);
    }
  }

  // timer + team boxes (hudmatchstatus.res / hudobjectivetimepanel.res)
  topBar(g) {
    if (this.mini || !this.state.teamStatus) {    // minimal HUD (or the option) hides the team boxes
      this.img(g, 'teamstatus_timer', this.c(-33), 17, 66, 26);
      this.text(g, '4:20', 'body', 'HoboTimer', this.col('text'), this.c(-33), 18, 66, 26);
      return;
    }
    this.img(g, 'teamstatus_blu', this.c(-181), 2, 139, 26);
    this.img(g, 'teamstatus_red', this.c(44), 2, 139, 26);
    // player slots in the team boxes
    g.fillStyle = 'rgba(0,0,0,.28)';
    for (let i = 0; i < 6; i++) {
      g.fillRect(this.c(-60 - i * 20), 7, 16, 16);
      g.fillRect(this.c(48 + 4 + i * 20), 7, 16, 16);
    }
    this.img(g, 'teamstatus_timer', this.c(-33), 17, 66, 26);
    this.text(g, '4:20', 'body', 'HoboTimer', this.col('text'), this.c(-33), 18, 66, 26);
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
      g.font = this.font('body', 'HoboKill');
      const wa = g.measureText(r.a).width, wb = g.measureText(r.b).width, icon = 18;
      const w = wa + wb + icon + 18, x = left ? R.x : R.x + R.w - w;
      g.fillStyle = r.local ? this.rgba(this.col('outline'), 235 / 255) : this.rgba(this.col('panel'), 215 / 255);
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
    g.font = this.font('body', 'ChatFont');
    for (const [name, t, msg] of lines) {
      const nc = rgb2hex(mix(hex2rgb(this.col(t)), [255, 255, 255], t === 'blu' ? 0.3 : 0.1));
      const w = g.measureText(name).width;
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
    this.text(g, '150', 'head', 'HoboHuge', this.col('text'), h.x, h.y, h.w, h.h);
    this.img(g, box, a.x, a.y, a.w, a.h);
    this.text(g, '6', 'head', 'HoboHuge', this.col('text'), a.x, a.y, 66, a.h);
    this.text(g, '32', 'head', 'HoboM', this.col('text'), a.x + 62, a.y + 20, 30, 18);
  }

  // minimal HUD: shadowed numbers either side of the crosshair, no boxes
  miniNumbers(g) {
    const h = this.rects.minHealth, a = this.rects.minAmmo;
    g.save();
    g.shadowColor = 'rgba(0,0,0,.85)'; g.shadowOffsetX = 1; g.shadowOffsetY = 1; g.shadowBlur = 0;
    this.text(g, '150', 'head', 'HoboMini', this.col('text'), h.x, h.y, h.w, h.h, 'right');
    this.text(g, '6', 'head', 'HoboMini', this.col('text'), a.x, a.y, 30, a.h, 'left');
    this.text(g, '32', 'head', 'HoboMiniS', this.col('text'), a.x + 22, a.y + 2, 30, a.h, 'left');
    g.restore();
  }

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
