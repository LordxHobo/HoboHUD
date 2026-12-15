// What the customizer can change, with hoboHUD's own values as the defaults.

export const COLOURS = [
  { id: 'accent',  group: 'Main', label: 'Accent',       hint: 'Outlines, buttons, highlights, logo', def: '#d84040' },
  { id: 'text',    group: 'Main', label: 'Text',         hint: 'Most text and numbers',               def: '#ffffff' },
  { id: 'dim',     group: 'Main', label: 'Dim text',     hint: 'Greyed-out text and lines',          def: '#68645f' },
  { id: 'panel',   group: 'Main', label: 'Panels',       hint: 'Dark box and menu backgrounds',      def: '#36322d' },
  { id: 'outline', group: 'Main', label: 'Box outlines', hint: 'Cream frame round the HUD boxes',     def: '#ece3cb' },
  { id: 'red',     group: 'Teams', label: 'Red team',    hint: 'Health / ammo box, team box, killfeed names', def: '#d84040' },
  { id: 'blu',     group: 'Teams', label: 'Blu team',    hint: 'Health / ammo box, team box, killfeed names', def: '#588098' },
  { id: 'overheal', group: 'Health & charge', label: 'Overheal',   hint: 'Health number when overhealed',        def: '#96cdff' },
  { id: 'lowhp',   group: 'Health & charge', label: 'Low health',  hint: 'Health number flash when low',         def: '#d84040' },
  { id: 'heal',    group: 'Health & charge', label: 'Heal numbers', hint: '+ numbers when you get healed',       def: '#82d26e' },
  { id: 'charge',  group: 'Health & charge', label: 'Charge bars', hint: 'Ubercharge, sticky / Huntsman charge', def: '#ffffff' },
];

// Text groups: every font in the group is scaled by the same percentage.
export const SIZES = [
  { id: 'numbers', label: 'Health / ammo numbers', fonts: ['HoboHuge'] },
  { id: 'reserve', label: 'Reserve ammo',          fonts: ['HoboM'] },
  { id: 'timer',   label: 'Round timer',           fonts: ['HoboTimer'] },
  { id: 'kill',    label: 'Killfeed',              fonts: ['HoboKill'] },
  { id: 'damage',  label: 'Damage / heal numbers', fonts: ['HoboDmg', 'HoboDmgBig'] },
  { id: 'body',    label: 'Body text (pop-ups, names)', fonts: ['HoboBody', 'HoboBodyS', 'HoboBodyL'] },
  { id: 'menu',    label: 'Menu text',             fonts: ['HoboXL', 'HoboL', 'HoboCard', 'HoboS', 'HoboXS'] },
  { id: 'mini',    label: 'Minimal HUD numbers',   fonts: ['HoboMini', 'HoboMiniS'] },
];
export const SIZE_MIN = 60, SIZE_MAX = 160;

// The two font slots. The default fonts are not on this site: see the links.
export const FONTS = [
  { id: 'head', label: 'Heading font', uses: 'Health / ammo numbers, menus, buttons',
    def: 'Daydream', scheme: 'Daydream', file: 'Daydream.ttf', url: 'https://www.dafont.com/daydream-3.font' },
  { id: 'body', label: 'Body font', uses: 'Timer, killfeed, chat, pop-ups',
    def: 'Cute Pixel', scheme: 'CutePixel', file: 'CutePixel.ttf', url: 'https://www.dafont.com/cutepixel.font' },
];

export function defaults() {
  return {
    format: 'regular',
    colours: Object.fromEntries(COLOURS.map(c => [c.id, c.def])),
    sizes: Object.fromEntries(SIZES.map(s => [s.id, 100])),
    positions: {},
    mode: 'normal',
  };
}

// ---- colour helpers
export const hex2rgb = h => [1, 3, 5].map(i => parseInt(h.slice(i, i + 2), 16));
export const rgb2hex = c => '#' + c.map(v => Math.round(Math.max(0, Math.min(255, v))).toString(16).padStart(2, '0')).join('');
export const mix = (a, b, t) => a.map((v, i) => v + (b[i] - v) * t);
const WHITE = [255, 255, 255];

// Every colour hoboHUD writes as "R G B": the value it stands for, from the settings.
// One pass over the files, so a replaced colour is never replaced again.
export function literalMap(c) {
  const accent = hex2rgb(c.accent), panel = hex2rgb(c.panel), red = hex2rgb(c.red), blu = hex2rgb(c.blu);
  const m = {
    '216 64 64': accent,
    '232 98 98': mix(accent, WHITE, 0.18),          // accent hover
    '232 84 84': mix(red, WHITE, 0.1),              // red team names on dark rows
    '125 170 205': mix(blu, WHITE, 0.3),            // blu team names on dark rows
    '88 128 152': blu,
    '54 50 45': panel,
    '62 57 52': panel.map(v => v + 8),              // button / band background
    '40 37 33': panel.map(v => v * 0.74),           // friends list background
    '22 20 18': panel.map(v => v * 0.4),            // menu shade
    '104 100 97': hex2rgb(c.dim),
    '236 227 203': hex2rgb(c.outline),
    '150 205 255': hex2rgb(c.overheal),
    '120 190 255': mix(hex2rgb(c.overheal), [0, 40, 255], 0.12),   // minimal HUD overheal, a touch deeper
    '130 210 110': hex2rgb(c.heal),
  };
  for (const k in m) m[k] = m[k].map(v => Math.round(Math.max(0, Math.min(255, v))));
  return m;
}
