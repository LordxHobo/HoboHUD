// hoboHUD's HUD Options (the in-game "HUD Options" panel), set as the starting choice in the zip.
// The HUD reads each option from up to three places, first one wins:
//   1. tf/cfg/hobohud/<name>.txt         what you picked in game (outside the zip)
//   2. hobo_opt/<name>_site.res          what you picked here   (written by this page)
//   3. hobo_opt/<name>.res               hoboHUD's default

export const LABELS = {
  crosshair_uber:  { label: 'Uber bar by the crosshair', hint: 'Medic: a small ubercharge bar under the crosshair. Not shown in the preview', choices: { on: 'On', off: 'Off' } },
  team_status:     { label: 'Team status bar', hint: 'Player boxes either side of the timer', choices: { on: 'On', off: 'Off' } },
  killstreak:      { label: 'Killstreak counter', hint: 'Not shown in the preview', choices: { on: 'On', off: 'Off' } },
  payload_bubble:  { label: 'Payload cart bubble', hint: 'Not shown in the preview', choices: { on: 'On', off: 'Off' } },
  chat_size:       { label: 'Chat size', hint: 'Chat text size', choices: { small: 'Small', big: 'Big' } },
  menu_bg:         { label: 'Main menu background', hint: 'Not shown in the preview', choices: { flat: 'Flat', day: 'Day', night: 'Night' } },
  friends_list:    { label: 'Friends list', hint: 'On the main menu. Not shown in the preview', choices: { on: 'On', off: 'Off' } },
};

// options set together with another one, and not shown on their own
export function hidden(manifest) {
  return new Set(manifest.options.filter(o => o.linked).map(o => o.linked));
}

export function defaults(manifest) {
  return Object.fromEntries(manifest.options.map(o => [o.name, o.default]));
}

// the choice in effect for an option (a linked option follows the one it is linked to)
export function choiceOf(manifest, options, name) {
  const lead = manifest.options.find(o => o.linked === name);
  if (lead) return (options && options[lead.name]) || lead.default;
  const o = manifest.options.find(x => x.name === name);
  return (options && options[name]) || o.default;
}

// edits for the zip: { files: { path: text }, bases: [{ file, before, line }] }
export function optionEdits(manifest, options) {
  const files = {}, bases = [];
  for (const o of manifest.options) {
    const c = choiceOf(manifest, options, o.name);
    if (c === o.default || !(c in o.choices)) continue;
    files[o.site] = `// hoboHUD - "${o.name}" set to "${c}" on the customizer site. A choice made in the\n` +
                    `// game's HUD Options (cfg/hobohud/${o.name}.txt) still wins over this.\n` +
                    o.choices[c] + '\n';
    const site = o.base.replace(/\.res$/, '_site.res');
    bases.push({ file: o.file, before: `#base "${o.base}"`, line: `#base "${site}"` });
  }
  return { files, bases };
}

export function insertBases(path, text, bases) {
  for (const b of bases) {
    if (b.file.toLowerCase() !== path.toLowerCase() || text.includes(b.line)) continue;
    text = text.replace(b.before, `${b.line}\n${b.before}`);
  }
  return text;
}
