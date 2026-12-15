// Live preview of the in-game HUD, drawn in TF2's units: 480 tall, width by screen shape.
// Positions come from hoboHUD's .res files (hudlayout.res and the element files).

import { recolourVtf, vtfToCanvas } from './vtf.js';
import { hex2rgb, mix, rgb2hex } from './settings.js';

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
    await Promise.all(NEEDED.map(async n => { this.raw[n] = await this.fetchBytes(TEX + n + '.vtf'); }));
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
    this.W = W; this.H = H;

    this.scene(g, W, H);
    this.topBar(g, W);
    this.killfeed(g, W);
    this.chat(g);
    this.targetId(g, W);
    this.crosshair(g, W, H);
    this.healthAmmo(g, W);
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
    // a plain room: back wall, floor, a doorway, so the boxes have something to sit on
    const wall = g.createLinearGradient(0, 0, 0, H * 0.62);
    wall.addColorStop(0, '#3a3f45'); wall.addColorStop(1, '#5b5f62');
    g.fillStyle = wall; g.fillRect(0, 0, W, H * 0.62);
    const floor = g.createLinearGradient(0, H * 0.62, 0, H);
    floor.addColorStop(0, '#6d6257'); floor.addColorStop(1, '#3f362e');
    g.fillStyle = floor; g.fillRect(0, H * 0.62, W, H * 0.38);
    g.fillStyle = 'rgba(0,0,0,.25)';
    g.fillRect(W * 0.62, H * 0.22, W * 0.12, H * 0.40);
    g.fillStyle = 'rgba(255,255,255,.06)';
    for (let i = 0; i < 9; i++) g.fillRect(0, H * 0.62 + i * 20 + i * i * 2, W, 1);
  }

  // timer + team boxes (hudmatchstatus.res / hudobjectivetimepanel.res)
  topBar(g) {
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
  killfeed(g, W) {
    const rows = [
      { a: 'Lord Hobo!', at: 'red', b: 'Heavy Weapons Guy', bt: 'blu', local: true },
      { a: 'Scout', at: 'blu', b: 'Pyro', bt: 'red' },
      { a: 'Sniper', at: 'red', b: 'Medic', bt: 'blu' },
    ];
    let y = 18;
    for (const r of rows) {
      g.font = this.font('body', 'HoboKill');
      const wa = g.measureText(r.a).width, wb = g.measureText(r.b).width, icon = 18;
      const w = wa + wb + icon + 18, x = W - 12 - w;
      g.fillStyle = r.local ? this.rgba(this.col('outline'), 235 / 255) : this.rgba(this.col('panel'), 215 / 255);
      g.fillRect(x, y, w, 14);
      const nameCol = t => r.local ? this.col('panel') : rgb2hex(mix(hex2rgb(this.col(t)), [255, 255, 255], t === 'blu' ? 0.3 : 0.1));
      this.text(g, r.a, 'body', 'HoboKill', nameCol(r.at), x + 6, y, wa, 14, 'left');
      // weapon icon stand-in
      g.fillStyle = r.local ? this.col('panel') : this.col('text');
      g.fillRect(x + 6 + wa + 4, y + 5, icon - 4, 4);
      g.fillRect(x + 6 + wa + 4, y + 4, 4, 6);
      this.text(g, r.b, 'body', 'HoboKill', nameCol(r.bt), x + 6 + wa + icon + 2, y, wb, 14, 'left');
      y += 17;
    }
  }

  // chat (HudChat at 10, 275)
  chat(g) {
    const lines = [
      ['Scout', 'blu', ': gg'],
      ['Lord Hobo!', 'red', ': push the cart'],
      ['*DEAD* Pyro', 'red', ': medic!'],
    ];
    let y = 330;
    g.font = this.font('body', 'HoboChat');
    for (const [name, t, msg] of lines) {
      const nc = rgb2hex(mix(hex2rgb(this.col(t)), [255, 255, 255], t === 'blu' ? 0.3 : 0.1));
      const w = g.measureText(name).width;
      this.text(g, name, 'body', 'HoboChat', nc, 12, y, w, 12, 'left');
      this.text(g, msg, 'body', 'HoboChat', this.col('text'), 12 + w, y, 200, 12, 'left');
      y += 13;
    }
  }

  // who you're aiming at (CMainTargetID, y 250): enemy team's panel
  targetId(g) {
    const enemy = this.team === 'red' ? 'blu' : 'red';
    const w = 132, h = 24, x = this.c(-w / 2), y = 252;
    this.nine(g, `panel_${enemy}`, x, y, w, h);
    this.text(g, 'Heavy Weapons Guy', 'body', 'HoboBody', this.col('text'), x, y, w, h);
  }

  crosshair(g, W, H) {
    g.fillStyle = this.col('text');
    const cx = W / 2, cy = H / 2;
    g.fillRect(cx - 5, cy - 0.5, 3.5, 1); g.fillRect(cx + 1.5, cy - 0.5, 3.5, 1);
    g.fillRect(cx - 0.5, cy - 5, 1, 3.5); g.fillRect(cx - 0.5, cy + 1.5, 1, 3.5);
  }

  // health (hudplayerhealth.res: box at c-143, 393) and ammo (hudammoweapons.res: c48, 393)
  healthAmmo(g) {
    const box = this.team === 'red' ? 'hud_box' : 'hud_box_blu';
    this.img(g, box, this.c(-143), 393, 95, 41);
    this.text(g, '150', 'head', 'HoboHuge', this.col('text'), this.c(-143), 393, 95, 41);
    this.img(g, box, this.c(48), 393, 95, 41);
    this.text(g, '6', 'head', 'HoboHuge', this.col('text'), this.c(48), 393, 66, 41);
    this.text(g, '32', 'head', 'HoboM', this.col('text'), this.c(110), 413, 30, 18);
  }
}
