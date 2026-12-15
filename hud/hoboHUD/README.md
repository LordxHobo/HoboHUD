# hoboHUD

## Install
1. Put Daydream.ttf in `hoboHUD/resource/fonts/`. See PUT_FONTS_HERE.txt in that folder.
   CutePixel.ttf (message text) is already included.
2. Copy the whole `hoboHUD` folder into `Team Fortress 2/tf/custom/`.
3. Start TF2. If the game is already running, restart it so the new font loads.

## Controls
| Where | Key | Does |
|---|---|---|
| Inventory (class select) | 1-9 | Scout, Soldier, Pyro, Demoman, Heavy, Engineer, Medic, Sniper, Spy loadout |
| Inventory | 0 | Backpack |
| Backpack | A / D | Previous / next page |
| Backpack | 1-9 | Jump straight to that class's loadout |
| Welcome / map info | E or Enter | Continue |
| Team select | 1 / 2 / 3 / 4 | Random / spectate / BLU / RED |
| Class select | 1-9, R | Pick a class / random |
| Class select | E / Q | Edit loadout / cancel |

## Files
- `resource/clientscheme.res`: colours, fonts and borders
- `resource/ui/mainmenuoverride.res`: main menu
- `resource/ui/matchmakingdashboard.res`: top bar (chat, party, find game, X)
- `resource/ui/charinfopanel.res`, `charinfoloadoutsubpanel.res`: inventory screen
- `resource/ui/econ/backpackpanel.res`: backpack
- `resource/ui/textwindow.res`, `mapinfomenu.res`, `teammenu.res`, `classselection.res`: welcome, map info, team and class select
- `scripts/hudlayout.res`, `resource/ui/hud*.res`: in-game HUD (health, ammo, class model, item meters, timer, objective message)
- `scripts/hudanimations_tf.txt`: the stock HUD animations, with only the full-ÜberCharge flash changed
- `materials/sprites/obj_icons/`: control point icons
- `resource/chatscheme.res`, `resource/ui/basechat.res`: in-game chat
- `resource/ui/scoreboard.res`, `resource/ui/huddamageaccount.res`: scoreboard, damage numbers
- `resource/GameMenu.res`: stock in-game buttons, plus an entry that hides the friends list in a server
- `resource/ui/statsummary.res`: server loading screen (keeps the top bar off it)
- `resource/ui/hobo_base/`, `resource/hobo_base/`: untouched stock TF2 files that the files above build on
- `materials/vgui/replay/thumbnails/hobohud/`: class cards, logo and button art

## HUD settings
The main menu and escape menu have a HUD SETTINGS section in the footer (CROSSHAIR UBER: ON / OFF). It uses TF2's `cl_hud_minmode` switch
(the HUD files carry "_minmode" variants), so it is remembered between launches. You can also
type `cl_hud_minmode 0` (crosshair uber on) or `cl_hud_minmode 1` (off) in the console.
