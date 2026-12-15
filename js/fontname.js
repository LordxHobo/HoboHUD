// The family name inside a .ttf / .otf (its 'name' table). TF2 finds a font by this name, so the
// schemes must use it exactly.

export function fontFamily(buf) {
  const v = new DataView(buf);
  const tag = v.getUint32(0);
  if (tag !== 0x00010000 && tag !== 0x4f54544f && tag !== 0x74727565) throw new Error('Not a .ttf or .otf font');
  const n = v.getUint16(4);
  let name = -1;
  for (let i = 0; i < n; i++) {
    const rec = 12 + i * 16;
    if (v.getUint32(rec) === 0x6e616d65) { name = v.getUint32(rec + 8); break; }   // 'name'
  }
  if (name < 0) throw new Error('This font has no name table');
  const count = v.getUint16(name + 2), strings = name + v.getUint16(name + 4);
  const found = {};
  for (let i = 0; i < count; i++) {
    const r = name + 6 + i * 12;
    const platform = v.getUint16(r), enc = v.getUint16(r + 2), lang = v.getUint16(r + 4);
    const id = v.getUint16(r + 6), len = v.getUint16(r + 8), off = v.getUint16(r + 10);
    if (id !== 1 && id !== 16) continue;
    const bytes = new Uint8Array(buf, strings + off, len);
    let s;
    if (platform === 3 || platform === 0) {
      s = ''; for (let k = 0; k + 1 < len; k += 2) s += String.fromCharCode((bytes[k] << 8) | bytes[k + 1]);
    } else if (platform === 1 && enc === 0) {
      s = String.fromCharCode(...bytes);
    } else continue;
    const score = (platform === 3 ? 4 : 0) + (lang === 0x409 ? 2 : 0) + (id === 1 ? 1 : 0);
    if (!found.s || score > found.score) { found.s = s; found.score = score; }
  }
  if (!found.s) throw new Error('Could not read the font\'s name');
  return found.s.trim();
}

// what TF2 needs to size the font: its em size, and the Windows ascent / descent (TF2's "tall" is
// the height of ascent + descent)
export function fontMetrics(buf) {
  const v = new DataView(buf);
  const n = v.getUint16(4);
  const table = {};
  for (let i = 0; i < n; i++) {
    const rec = 12 + i * 16;
    const tag = String.fromCharCode(v.getUint8(rec), v.getUint8(rec + 1), v.getUint8(rec + 2), v.getUint8(rec + 3));
    table[tag] = v.getUint32(rec + 8);
  }
  const upem = table.head ? v.getUint16(table.head + 18) : 1000;
  let asc = 0, desc = 0;
  if (table['OS/2']) { asc = v.getUint16(table['OS/2'] + 74); desc = v.getUint16(table['OS/2'] + 76); }
  if (!asc && table.hhea) { asc = v.getInt16(table.hhea + 4); desc = -v.getInt16(table.hhea + 6); }
  if (!asc) { asc = upem * 0.8; desc = upem * 0.2; }
  return { upem, asc, desc };
}
