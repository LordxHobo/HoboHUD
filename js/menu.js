// The main menu's movable parts. hoboHUD keeps two menu layouts: one for the flat background and
// one for the day / night videos ('video'). Each layout lives in the menu_bg option (main menu) and
// the linked menu_dash option (top bar chat button and party slots), as compact KeyValues text
// like  x{HoboLogo{xpos c-105 ypos 221} ...}.

import { parse as parseXY, fmt, toAbs, fromAbs, H } from './layout.js?v=b19d3566f4';

// where: 'menu' (main menu only), 'match' (Escape menu in a match only), absent (both)
// els: the panels that move together; the first one sets the part's position.  w / h: preview size.
// wide: panel width, for positions written from the right edge ("rs1-11")
export const MENU_PARTS = [
  { id: 'mChat', label: 'Chat button', opt: 'menu_dash', w: 70, h: 24, els: [['TopBar', 'ToggleChatButton']] },
  { id: 'mParty', label: 'Party slots', opt: 'menu_dash', w: 146, h: 23,
    els: [['TopBar', 'PartySlot0'], ['TopBar', 'HoboPartyBox'], ...[1, 2, 3, 4, 5].map(i => ['TopBar', `PartySlot${i}`])] },
  { id: 'mButtons', label: 'Menu buttons', where: 'menu', opt: 'menu_bg', w: 160, h: 78,
    els: [['HoboMenuButtons', 'HoboCreateButton'], ['HoboMenuButtons', 'HoboServersButton'], ['HoboMenuButtons', 'HoboInventoryButton']] },
  { id: 'mStoreQuit', label: 'Store / Quit', where: 'menu', opt: 'menu_bg', w: 210, h: 24,
    els: [['HoboMenuButtons', 'HoboStoreButton'], ['HoboMenuButtons', 'HoboQuitButton']] },
  { id: 'mMatchButtons', label: 'Match buttons', where: 'match', opt: 'menu_bg', w: 160, h: 132,
    els: [['HoboMatchButtons', 'HoboCreateButtonIG'], ['HoboMatchButtons', 'HoboServersButtonIG'],
          ['HoboMatchButtons', 'HoboInventoryButtonIG'], ['HoboMatchButtons', 'HoboStoreButtonIG'],
          ['HoboMatchButtons', 'HoboQuitButtonIG']] },
  { id: 'mMatchIcons', label: 'Match icons', where: 'match', opt: 'menu_bg', w: 139, h: 28,
    hint: 'Report, vote, mute, coach',
    els: [['ReportPlayerButton'], ['CallVoteButton'], ['MutePlayersButton'], ['RequestCoachButton']] },
  { id: 'mLogo', label: 'Logo', opt: 'menu_bg', w: 210, h: 38, els: [['HoboLogo']] },
  { id: 'mIcons', label: 'Footer icons', opt: 'menu_bg', w: 102, h: 28, hint: 'Options, advanced options, contracts',
    els: [['HoboOptionsButton'], ['HoboAdvOptionsButton'], ['HoboContrackerButton']] },
  { id: 'mHudOptions', label: 'HUD Options button', opt: 'menu_bg', w: 200, h: 24, wide: 200, els: [['HoboHudOptionsButton']] },
  { id: 'mNoti', label: 'Notifications', opt: 'menu_bg', w: 21, h: 21, els: [['Notifications_ShowButtonPanel']] },
  { id: 'mFriends', label: 'Friends list', where: 'menu', opt: 'menu_bg', w: 210, h: 112, wide: 210,
    els: [['FriendsContainer']] },
];
for (const p of MENU_PARTS) p.menu = true;

export const layoutOf = bg => (bg === 'flat' ? 'flat' : 'video');

// ---------------------------------------------------------------- compact KeyValues
export function parseKV(text) {
  const tok = text.match(/[{}]|"[^"]*"|[^\s{}"]+/g) || [];
  let i = 0;
  const list = () => {
    const out = [];
    while (i < tok.length && tok[i] !== '}') {
      const k = tok[i++].replace(/^"|"$/g, '');
      if (tok[i] === '{') { i++; out.push([k, list()]); i++; }
      else out.push([k, (tok[i++] || '').replace(/^"|"$/g, '')]);
    }
    return out;
  };
  return list();
}
const dumpNode = node => node.map(([k, v]) => Array.isArray(v) ? `${k}{${dumpNode(v)}}` : `${k} ${v}`).join(' ');

// x{...} as echo lines of at most 300 characters, split between top-level parts (like gen_options.py)
export function toLines(tree) {
  const root = tree[0][1];
  const parts = [];
  let cur = '';
  for (const child of root) {
    const piece = dumpNode([child]);
    if (cur && cur.length + 1 + piece.length > 300) { parts.push(cur); cur = piece; } else cur = cur ? `${cur} ${piece}` : piece;
  }
  parts.push(cur);
  parts[0] = `${tree[0][0]}{` + parts[0];
  parts[parts.length - 1] += '}';
  return parts;
}

function findNode(tree, path) {
  let node = tree[0][1];
  for (const p of path) {
    const hit = node.find(([k, v]) => k === p && Array.isArray(v));
    if (!hit) return null;
    node = hit[1];
  }
  return node;
}
const getKey = (node, k) => { const e = node && node.find(([a, v]) => a === k && !Array.isArray(v)); return e ? e[1] : null; };
function setKey(node, k, v) {
  const e = node.find(([a, x]) => a === k && !Array.isArray(x));
  if (e) e[1] = v; else node.push([k, v]);
}

// "rs1-11" (from the right, minus its own width) and "cs-0.5" (centred) as plain anchors
function parsePos(s, axis, wide = 0) {
  s = String(s);
  let m = /^rs1([+-]\d+(?:\.\d+)?)?$/.exec(s);
  if (m) return { a: axis === 'y' ? 'b' : 'r', v: wide - (+(m[1] || 0)) };
  m = /^cs-0\.5([+-]\d+(?:\.\d+)?)?$/.exec(s);
  if (m) return { a: 'c', v: -wide / 2 + (+(m[1] || 0)) };
  return parseXY(s, axis);
}

const REF_W = 480 * 16 / 9;

// default position of every part in both layouts, read from the option texts
export function setMenuDefaults(manifest) {
  const opt = name => manifest.options.find(o => o.name === name);
  for (const p of MENU_PARTS) {
    p.defs = {};
    for (const [layout, choice] of [['flat', 'flat'], ['video', 'day']]) {
      const tree = parseKV(opt(p.opt).choices[choice]);
      const node = findNode(tree, p.els[0]);
      const x = parsePos(getKey(node, 'xpos') ?? '0', 'x', p.wide), y = parsePos(getKey(node, 'ypos') ?? '0', 'y');
      p.defs[layout] = { ax: x.a, x: x.v, ay: y.a, y: y.v };
    }
  }
}

// option text for one background with the moved parts written in
export function movedText(text, optName, layout, posOf, isMoved) {
  const tree = parseKV(text);
  for (const p of MENU_PARTS) {
    if (p.opt !== optName || !isMoved(p, layout)) continue;
    const def = p.defs[layout], pos = posOf(p, layout);
    const dx = toAbs(pos.ax, pos.x, REF_W) - toAbs(def.ax, def.x, REF_W);
    const dy = toAbs(pos.ay, pos.y, H) - toAbs(def.ay, def.y, H);
    p.els.forEach(path => {
      const node = findNode(tree, path);
      if (!node) return;
      const ox = parsePos(getKey(node, 'xpos') ?? '0', 'x', p.wide), oy = parsePos(getKey(node, 'ypos') ?? '0', 'y');
      setKey(node, 'xpos', fmt(pos.ax, fromAbs(pos.ax, toAbs(ox.a, ox.v, REF_W) + dx, REF_W)));
      setKey(node, 'ypos', fmt(pos.ay, fromAbs(pos.ay, toAbs(oy.a, oy.v, H) + dy, H)));
    });
  }
  return toLines(tree).join('\n');
}

// hobohud_init.cfg: replace an option choice's echo lines and its _write alias
export function rewriteCfg(cfg, name, choice, text) {
  const lines = text.split('\n');
  const prefix = `hobo_${name}_${choice}_line`;
  cfg = cfg.split('\n').filter(l => !l.startsWith(`alias "${prefix}`)).join('\n');
  const aliases = lines.map((l, i) => `alias "${prefix}${i}" "echo ${l}"`);
  const write = `alias "hobo_${name}_${choice}_write" "hobo_${name}_clear; con_logfile cfg/hobohud/${name}.txt; ` +
    lines.map((_, i) => `${prefix}${i}`).join('; ') + '; hobo_log_end"';
  return cfg.replace(new RegExp(`^alias "hobo_${name}_${choice}_write" .*$`, 'm'), aliases.join('\n') + '\n' + write);
}
