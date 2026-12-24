# hoboHUD changelog

## v1.2.7
- Small chat is now a slightly smaller box (220 x 118) than big chat (250 x 134), besides its smaller text.

## v1.2.6
- Mann vs. Machine screens restyled: scoreboard, wave summary and credits, wave loss, upgrade station (and its buy panels / dialog), victory screens with Mann Up loot, and the ticket dialog. Fonts become Daydream / Cute Pixel, TF2's tans and oranges become hoboHUD's colours, brown panels become hoboHUD panels; layouts are as in TF2.

## v1.2.5
- Daydream stand-in: "$" added (the demo has none).
- Mann vs. Machine, in a match: the wave bar (hoboHUD panel, Daydream wave count, flat accent progress bar), your credits (timer font on a dark box with the cream outline, like the timer box), dropped-cash tags, the "press F4 to ready up" hint and the server-change message are restyled. The MvM ready-up countdown has its own MvM-only position.

## v1.2.4
- Ready-up countdown (MvM after pressing F4, tournament and pre-round countdowns): hoboHUD's panel with the number in Daydream instead of TF2's red box and serif font.

## v1.2.3
- MvM canteen: it has its own spot just above the health box, wide enough for its "'H' to become crit boosted" hint, instead of sharing the item meter's spot (where it overlapped meters like the Gas Passer's and its hint wrapped onto two lines). The customizer site can move it.

## v1.2.2
- The ammo box uses its own copy of the box picture, so the customizer site can change the health and ammo boxes separately (e.g. see-through backgrounds).

## v1.2.1
- Main menu: every position (buttons, logo, footer icons, HUD Options, notifications, friends list, in-match buttons and icons, top bar chat button and party slots) now switches with the menu background, so the flat and day / night menus each have a complete layout of their own. The customizer site can change both.

## v1.2.0
- The Medic uber panel now covers the whole screen, with every part in the same place as before. This lets the customizer site move the uber bar by the crosshair anywhere (TF2 cuts off anything outside a panel).

## v1.1.9
- HUD Options: picking the default choice in game (e.g. Team status "On") now saves it like any other choice, so it also beats a starting choice made on the customizer site.

## v1.1.8
- Fixed: with the day / night menu background, the four in-game icons above the hoboHUD logo (report, vote, mute, coach) sat left of centre. They're now centred on the logo.

## v1.1.7
- Fixed: KOTH timers showed in the stock font and overlapped hoboHUD's timer box. On KOTH each team now gets its own timer box in hoboHUD's style, blue's left of centre and red's right; the single timer box only shows while a round timer does.
- Fixed: timer digits sat a little high in their box; they're now centred (normal and KOTH timers).
- The "Healer: ..." / "Healing: ..." pop-up sits a little higher, just above the class model's head; the aim pop-up (who you're aiming at) moved up a bit so the two stack without touching. TF2 keeps both centred sideways.
- Two builds: hoboHUD.zip as before, and hoboHUD_4k.zip with TF2's stock-sized item images in the backpack (50x35, centred), which fixes a black bar over graded items (war paints, skins) at 3840x2160.
- Class loadout: no more red line under the class name.
- Loadout item options (the + on a cosmetic): SELECT STYLE is a hoboHUD button in Daydream, and the hat options use Cute Pixel.
- Try-out: item tooltips use the stock fonts one step smaller (11 -> 9 text, 12 -> 10 name), so long tooltips are shorter and reach under the top bar less often.
- Top bar: the red frame around the party slots is off, to try the look without it.
- War paint preview: "Randomize", the seed number and "View on Market" use smaller fonts, measured to fit their boxes, so the text is no longer cut off.
- Loadout: each class card shows its key (1-9) in the bottom-left corner, drawn like the class name: grey, white when hovered.
- Fixed: the store's sale tab showed boxes around "SALE" (TF2 writes "* Sale *"; the Daydream demo has no asterisk). A pixel asterisk is now drawn into hoboHUD's Daydream with the other stand-ins.
- Training window: "GET STARTED" fits its button now (smaller Daydream), and the pre-selected button no longer shows red (red is for hover). Offline Practice is restyled too: the game-mode card is dark with a thin red frame instead of cream, the map page's picture has no frame (it got clipped), a Daydream map name, hoboHUD difficulty / bot count controls and buttons, and the darker strip behind Back / Cancel is gone.
- Restyled the "Respawn in: ..." line while dead (Daydream with a drop shadow) and the change-class hint under it (Cute Pixel); both sit a little lower so they no longer run into the OVERTIME label.
- Team status bar: the respawn countdown and the medics' uber percentage on the portraits are dark instead of white, so they stay readable where they cross the white portrait frames.
- Advanced Options: slider rows are taller (34, stock 25), so the values under the sliders (0.00, 1.00, 255.00) aren't cut off. This was a stock TF2 issue.
- Restyled the voice-command menus (Z / X / C) and other number menus: Cute Pixel, white text, red highlight, dark box.
- Fixed: the round timer disappeared while you were dead. TF2's spectator overlay lays a bar across the top of the screen; it's hidden now, so the timer stays visible on the death screen and while spectating. The "Map: ..." label that sat on that bar (and then over the killfeed) is hidden.
- Restyled the name pop-ups (aiming at someone, "Healer: … / ÜberCharge", "Healing: …", spectating): dark panel with a team-coloured frame (red / blue), names in Cute Pixel.
- Killfeed text is smaller (Cute Pixel 14 → 11, rows 16 → 14 tall).
- Restyled the killstreak pop-up ("… is still GOD-LIKE 40") and the contract tracker ("Contract inactive"): dark band with a thin red frame. The contract panel is a little wider (140, stock 110) and its title and the death-screen callouts use a smaller Daydream, measured to fit ("2 Inactive Contracts", "DOMINATED!").
- Health pick-up numbers (+74) use the damage numbers' font (Cute Pixel with an outline) in a softer green; healing numbers on teammates use the same green.
- Charge-up bars (stickybombs, Huntsman, Loose Cannon and the like) now sit on a see-through dark track, so you can see how far along the charge is.
- Health box: the number turns light blue with overheal and flashes red / white when health is low.
- The timer flashes red in overtime.
- Death screen restyled: killer box with a team-coloured frame, callouts (REVENGE!, DOMINATED!), nemesis line and the screenshot hint in hoboHUD's panels and fonts.
- Victory screen restyled: solid team score boxes, a dark panel with a team-coloured frame, hoboHUD fonts, red divider lines.

## v1.1.6
- Fixed: with the day / night background, the escape menu in a match showed the video instead of the game. The video now only plays at the main menu; in a match the escape menu shows the game behind it, like the flat background. Pick day or night again once after updating.
- Fixed: Find a Game > Mann vs. Machine cut the community server card off at the footer. The Mann Up card is a little shorter and the community card moved up, so both fit above the bar. The Mann Up page (tour list, tour loot, tickets) is fitted the same way: it starts higher, with the lower box a little shorter, so the tour loot text isn't cut off.
- Restyled the training window (Find a Game > Training): dark panel with the red border, Daydream title, the two mode cards as dark bands with a thin red frame instead of cream cards, and flat buttons that turn red on hover.

## v1.1.5
- Fixed: the new item / trade panel showed empty boxes for the colon, the # in "#2" and the arrows in "< PREV" / "NEXT >". Simple stand-ins for # < > and - are now drawn into hoboHUD's Daydream font, at its pixel thickness, and the colon is two of Daydream's own periods stacked with a gap, until the full font replaces them.
- The new item panel's "VIEW / < PREV" button now has VIEW lined up over PREV, like VIEW over NEXT.
- Fixed: when picking an item for a name tag, decal, paint or other tool, the Cancel button sat on top of the bottom-left items. It's now on the third row of page buttons, at the right end of the grid, styled like the other hoboHUD buttons.
- Fixed: brackets showed as empty boxes, e.g. in the alerts title "Alerts (1)": the Daydream demo font has no ( or ). Your pixel brackets are now part of hoboHUD's Daydream font file, so every Daydream text has them. (The Cute Pixel brackets from the first fix are gone.)

## v1.1.4
- In a match, the left column holds all five buttons, one per line: Create, Servers, Inventory, Store, Quit, centred on the screen's middle line with Inventory in the middle. With a day / night background the report / vote / mute / coach icons sit where Store is at the menu, just above the bar (with flat they stay in the footer). At the main menu nothing changes. (Each set of buttons sits in its own see-through panel that the game shows only at the menu or only in a match; listing the buttons themselves made both sets show and added stock buttons.) Pick day or night again once so Store and Quit move to the bar.

## v1.1.3
- New: minimal HUD. Tick "Use minimal HUD" in TF2's Advanced Options (cl_hud_minmode 1) and hoboHUD switches to:
  - health and ammo as small numbers next to the crosshair, health left and ammo right, with no boxes behind them (a drop shadow keeps them readable). Reserve ammo shows smaller after the clip count.
  - health turns light blue with overheal, and red and blinking when low (the game's low-health point, just under half your max).
  - no class model, no team status bar at the top, no killstreak count.
  - status icons (bleeding, Jarate and so on) move below the crosshair. Item meters, uber, timer and objectives stay where they are.
- Sharper backgrounds: day and night are now 2048 wide with the 4-second loop, split into a left and a right half (two textures of about 30 MB each, under TF2's limit), shown side by side. About 120 MB for both backgrounds.
- Party invites now show centred just under the party member slots instead of under the CHAT button, where the top bar blocked the clicks. The chat box stays where it is. The invite box is drawn inside a see-through frame, so only the invite moves.
- Fixed: on a fresh start, party invites showed lower than after switching the menu background. A hidden party chat preview above them took up space; previews now take none (they were always hidden behind the top bar).

## v1.1.2
- Fixed: the night background never worked. Two of its console commands had 32-character names, and TF2 only accepts names under 32 characters, so they were never created. The option is now called menu_bg inside the HUD (shorter names), and the build stops if a name is ever too long. Your saved background choice resets to flat once; pick it again.
- Fixed: a 1-pixel gap under the main menu footer bar at 1080p (rounding); the bar now runs past the bottom edge.
- New: with day or night, the hoboHUD logo sits in the middle of the footer bar, with Store and Quit just above the bar. The notifications "+" moves next to the logo. In a game, the report / vote / mute / coach buttons move left, next to the three footer icons, so they stay clear of the logo. Flat keeps the old layout.
- Menu background and friends list now apply straight away: after saving the choice, the HUD briefly steps your anti-aliasing setting up and back down, which makes TF2 rebuild the main menu (hud_reloadscheme doesn't). Expect a short flicker or pause. Your anti-aliasing setting ends where it started.

## v1.1.1
- Fixed: picking day or night in HUD options did nothing. The saved command was about 730 characters, and TF2 cuts console commands off at 512, so the saved choice was broken and the menu fell back to flat. It's now one short line, and the build stops if a command ever gets too long again. The holiday versions of the menu still keep your choice.
- New: HUD options card "friends list" with on / off, to show or hide the friends list on the main menu. On is the default. Its picture is a stand-in until you send a screenshot.

## v1.1.0
- New: animated main menu backgrounds. Day is cp_dustbowl and night is koth_king, each a 4-second loop (60 frames at 15 fps, 1024x1024 DXT1, about 30 MB each) cut from your clips where the last frame best matches the first, with a short fade into the start. They're silent.
- New: HUD options card "menu background" with flat / day / night. Flat is the old plain background and stays the default. It only affects the main menu: the footer stays on top, and the escape menu in a game stays see-through. The holiday versions of the menu (Halloween / Christmas) keep your choice.
- Changed: the HUD options panel is now 4 cards across and 2 down to fit the new card.

## v1.0.5
- Changed: the chat size card has your new picture, showing small and big chat text side by side in the same box.

## v1.0.4
- Changed: the "small" chat size now uses the big chat box too (250 wide, 134 tall). The two options only differ in text size now: small is Cute Pixel 11, big is 14.

## v1.0.3
- Changed: the asterisk after "chat size" moved 2 units right, so there's a small gap between it and the text.

## v1.0.2
- Changed: the note's asterisk is smaller and dim like the note text. The asterisk after "chat size" sits closer to the text.

## v1.0.1
- Changed: the HUD options note is back to the original one-liner, with your asterisk in front of it. The same asterisk sits after "chat size" on its card, so it points to the note. The asterisk is a picture, because Daydream has no * character.

## v1.0.0
- Changed: the HUD options panel's note is bigger and split over two lines: "Changes apply straight away." and, in white, "Font size changes (chat size) only apply after relaunching the game."

## v0.9.9
- Changed: the chat size card's picture is back to the single big-chat crop from v0.9.7.

## v0.9.8
- Changed: the chat size card's picture shows both sizes, small on top and big below, at the same scale so the difference is visible.

## v0.9.7
- Changed: the HUD options panel is now a grid of six cards (3 across, 2 down) instead of rows. Each card has a title bar, a picture of what the option does and its two buttons. The pictures are crops of your screenshots. The crosshair uber one is a drawn stand-in until there's a real screenshot.
- New font HoboCard (Daydream, 9) for the card titles.

## v0.9.6
- Changed: the HUD options note now says the chat text size applies after a restart. TF2 only loads font sizes at launch, while the chat box size still changes straight away.

## v0.9.5
- Fixed: "big" chat size didn't make the text bigger. The game always uses the font called ChatFont for chat and ignores the layout's font choice, so "big" now changes ChatFont itself to 14 instead of 11. This applies to both the messages and the line you type.

## v0.9.4
- Changed: the "big" chat size now also makes the chat text bigger (Cute Pixel at 2x, 14 instead of 11), not just the box. The text you type may stay at the normal size, because the game picks that font itself.

## v0.9.3
- Changed: the flag compass in Special Delivery (sd_ maps) and Capture the Flag is restyled and moved.
  - Look: a dark disc with a cream ring, plus a pointer on the ring towards the briefcase / intel, and a white pixel briefcase inside. In CTF the ring is team-coloured.
  - Position: it moved from the meter spot between the health / ammo boxes to the strip under them, at about half the size.
- Changed: CTF layout. The two team compasses sit either side of centre under the boxes, with the scores in Daydream beside them. The big beige score plates and "playing to" banner are gone. When you carry the flag, the carried icon sits in the middle between them.

## v0.9.2
- Changed: party chat messages and the text you type are now in Cute Pixel, at the same size as the in-game chat.

## v0.9.1
- Fixed: the party chat cursor sat high in the typing strip (2 pixels above it, 13 below at 1080p). It's moved down 2 units, which should leave roughly even space above and below.

## v0.9.0
- Changed: the party chat typing strip is taller (20 instead of 15), so its red line sits higher. The typing field is centred in it with space above and below the cursor.

## v0.8.9
- Fixed: the party chat typing field is back in its original left / right position, and is now shorter and centred in the typing strip, so the cursor leaves space above (clear of the red line) and below.

## v0.8.8
- Fixed: in the party chat, the typing cursor sat on the box's left frame line. The typing field now starts a bit further in and stops a bit sooner, leaving room on both sides.

## v0.8.7
- Changed: the party chat typing bar is now easy to spot: a strip in the menu colour (a little lighter than the chat) with a thin red line along its top, replacing the faint stock line.

## v0.8.6
- Changed: the party chat box and its typing bar are now both a shade darker than the menu background (40 37 33 vs 54 50 45), so the chat stands out. The typing bar was black.

## v0.8.5
- New: the Daydream font now ships inside the HUD (resource/fonts/Daydream.ttf). It's your demo, converted to .ttf, so TF2 loads it straight from the HUD folder and it no longer needs to be installed in Windows. When you get the full version, replace the file with the same name.

## v0.8.4
- Fixed: none of the buttons inside the HUD options panel (CLOSE and all the on / off choices) did anything. The panel's buttons sit inside the panel's own layers, so their clicks never reached the main menu that runs the commands. They now pass their clicks up to the main menu, the same way TF2's own buttons in that panel do.

## v0.8.3
- Fixed (hopefully): CLOSE on the HUD options panel now runs cl_mainmenu_safemode 0 directly, which closes the panel when typed in the console.
- Changed: the HUD options menu no longer touches mat_queue_mode (the v0.8.2 trick didn't help), so your renderer setting is left alone again.

## v0.8.2
- Fixed: CLOSE on the HUD options panel still didn't close it. Opening and closing now also switch TF2's mat_queue_mode setting, which is the same trick CosmosHUD uses: the menu only re-checks the panel when that setting changes. It's 0 while the panel is open and back to -1 (TF2's default, "auto") when it closes and at every launch.

## v0.8.1
- Fixed: CLOSE on the HUD options panel didn't close it. It now uses the menu panel's own close command instead of setting the console value back.
- Changed: Escape is no longer blocked while the panel is open. If you close the menu with Escape, the panel is still there next time, and CLOSE hides it.

## v0.8.0
- New: HUD options menu. A "hud options" button in the main / escape menu footer opens a dark panel with the red frame, and every choice applies straight away. It has these settings:
  - crosshair uber: on / off
  - team status: on / off
  - killstreak count: on / off
  - damage numbers: on / off
  - chat size: small / big
  - payload bubble: on / off
- How it works: TF2 runs cfg/joystick.cfg at launch, and hoboHUD's copy loads its option commands. Choices are saved as small files in tf/cfg/hobohud/, which is created on the first launch, so they stick between sessions.
- Changed: crosshair uber and team status no longer use TF2's minimal HUD / match HUD switches, so turning them off no longer changes anything else. The first launch also sets the minimal HUD switch back to normal.
- Removed: the two on / off rows in the footer. The options button replaces them.

## v0.7.4
- Changed: in-game notifications (party invites with "press F8 / F9" etc.) restyled. They now have a dark box with the red frame instead of the rounded beige one, a red frame around the avatar, and Cute Pixel text.
- Changed: party invite pop-up in the menus restyled. It now has a dark box with the red frame and Cute Pixel text, plus flat ACCEPT (red) and DECLINE buttons in place of the green ones.
- Fixed: the party chat log no longer has a black background. The chat box is now the theme's dark colour behind the text.

## v0.7.3
- Changed: the match timer box moved down so its top sits halfway down the team boxes beside it. SETUP / OVERTIME etc. moved down with it.

## v0.7.2
- Changed: the wide dark plate with the red frame behind the top bar (match HUD) is gone. Only the two team boxes and the timer are left.
- Changed: the match timer box is now the same rounded box with the cream outline as the team boxes, in the theme's dark colour, at the same height. The time is centred in it, and SETUP / OVERTIME etc. sit just under it.

## v0.7.1
- New: team status bar restyled. It's TF2's match HUD strip with every player's class portrait and health at the top, shown on Valve casual / competitive and local servers.
  - Team boxes: each team's players sit in a team-coloured box with the cream outline of the health / ammo boxes, BLU left and RED right of the timer tab.
  - Health bars: slim bars under the portraits, cream when healthy, yellow when hurt, red when low, and blue for overheal.
  - Dead players: the portrait goes dim and the respawn time shows in Cute Pixel.
- New: HUD settings (main menu / escape menu footer) has a second row, "team status" on / off. This is TF2's match HUD switch (tf_use_match_hud), so turning it off also gives the timer the community-server look, which is themed too.
- Changed: the HUD settings rows are slightly shorter to fit both.

## v0.7.0
- Changed: in the loadout item picker, the < / > page buttons are now the A / D key hints themselves (a white letter in a thin red frame, red when hovered; still clickable). The separate hints next to them are gone.

## v0.6.9
- New: A / D flip pages when picking an item for a loadout slot (e.g. choosing a cosmetic), like in the backpack. A / D key hints sit either side of the page buttons.

## v0.6.8
- Fixed: the payload "rolling back" arrow (and the blocked icon) sat on top of the cart icon. They now show just left of the cart, with the roll-back countdown before them.

## v0.6.7
- Fixed: on the intro movie screen, "back" / "replay" and "skip movie" / "continue" were drawn on top of each other for the first few seconds. REPLAY and CONTINUE now start hidden, as in stock, until the game shows them at the end of the movie.

## v0.6.6
- Changed: arena join menu restyled to match team select. The FIGHT! door and SPECTATE TV are gone. Instead there's a red "fight!" block and a dark "spectate" block on the dimmed map with an "arena" title, with 1 / 2 as hotkeys and cancel underneath.
- Changed: game mode intro movie screen (arena and others) restyled. The projector screen is gone, and the video now plays in a red-framed box on the dimmed map. Captions are in Cute Pixel, and BACK / SKIP MOVIE sit in a footer band, white turning red on hover.

## v0.6.5
- Changed: the payload push / blocked bubble (the big circle with an arrow that covered the health box) is now about a third of the size and sits just above the cart icon.

## v0.6.4
- Changed: the scoreboard class model is about twice as big again, filling the height of the bottom band at its left end. Your name and the spectator lines moved right to make room.

## v0.6.3
- Changed: crafting restyled.
  - Layout: "select a blueprint to use" is a big white Daydream title like BACKPACK, and the blueprint type icons and list moved down a little to make room.
  - Blueprint list: Cute Pixel, dim, white on hover and red when clicked. The list is slightly wider, so fewer long names get cut off.
  - Recipe details: the recipe name in white Cute Pixel, labels dim, the requirements line in hoboHUD blue, and a flat CRAFT! button that turns red on hover.
  - Item slots and tooltips: flat band tiles like the backpack, and hover tips match the menu tooltips.

## v0.6.2
- Changed: the scoreboard class model is bigger again (about twice the last size). It stands at the left of the bottom band, and your name and the spectator lines start to its right, so nothing overlaps.
- Changed: payload and payload race HUD restyled to sit under the health and ammo boxes.
  - Track: a thin dark bar with the boxes' cream outline, exactly as wide as the boxes together.
  - Checkpoints: small flat team squares with a white frame, like the control point icons. The start is a team square with a pixel house.
  - Cart: a small rounded team box with a pixel cart, sitting on the track. The pusher count shows in Cute Pixel to its right.
  - Payload race: the two tracks sit stacked just under the boxes in the same style.

## v0.6.1
- Changed: Mann Co. catalog restyled.
  - Title: "mann co. catalog" in big white Daydream, like BACKPACK, without the red >> in front.
  - Item grid: flat band tiles that are lighter on hover and red when selected, replacing the beige highlight.
  - Details box: a band box with a thin red frame and white text, plus the hoboHUD scrollbar.
  - Controls: the "show" dropdown, the page buttons and VIEW IN STORE / ITEM WIKI PAGE use the themed buttons, red on hover. The page number stays red.

## v0.6.0
- Changed: the class model on the scoreboard is smaller and sits in the bottom band under your name, instead of standing over it.

## v0.5.9
- Fixed: the stock "Offense", "Defense" and "Support" headings still showed at the top of the class select screen. They're hidden now.

## v0.5.8
- Fixed: the bottom edge of the backpack's "show stock items" tick box was cut off. The checkbox is now tall enough for the box, which stays centred on the same line.

## v0.5.7
- Fixed: the store home page showed TF2's seasonal sale poster (currently the Australian Christmas one) on the left, over the backpack space and cart. It's hidden now.

## v0.5.6
- Fixed: the leave game pop-up (the X next to FIND GAME) had no background, and its text showed in odd boxes. Pop-ups like this now get a solid dark background, which also fixes any other menu pop-up that relied on the stock frame for its background. The leave game pop-ups also get the red frame, a white Daydream title and themed text (the penalty warning stays red).
- Changed: backpack drag sidebars (shown while dragging an item to another page) now show plain white pixel arrows.
- New: A / D key hints in thin red frames either side of the backpack page buttons, always visible.
- Changed: trading pop-up restyled. It has a dark box, red frame, white title, flat band buttons that turn red on hover, and Cute Pixel for the text and player names.
- Changed: war paint / item inspection restyled. The rounded beige card behind the item is now a flat band card with a red frame. The controls panel is dark with a thin red frame, band-coloured dropdowns and seed box, and themed Randomize / View on Market buttons.
- Changed: Mann Co. store restyled.
  - Frame: top and bottom bands with red lines, like the loadout screens. BACK (ESC) at the bottom left and CHECKOUT at the bottom right, white turning red on hover.
  - Pages: flat dark background with no crate photos. The item grid sits on a band panel, and tiles are flat, lighter on hover and red when picked.
  - Controls: FEATURED / STARTER PACKS / TAUNTS tabs are flat (red when selected), and the market, cart, page buttons, search box and dropdowns are themed.

## v0.5.5
- Changed: hover tooltips on the main and in-game menu (e.g. "report player") are restyled. They're now a flat dark box with a thin red frame and white Daydream text, replacing the rounded brown box with beige TF2 text. The box still sizes itself to the text.

## v0.5.4
- Changed: the request coach button has a new whistle icon, a solid whistle tilted like the stock one.

## v0.5.3
- Fixed: the ÜberCharge bar fell back to grey after changing the crosshair uber setting while fully charged. It now stays white whenever it isn't flashing, matching the other bars. The text and the bar also go back to white, not beige, after an uber ends.
- Known: changing the crosshair uber setting while fully charged stops the red flash until your next uber. The setting makes TF2 reload the HUD, which ends all running animations, and the game only starts the flash again when the charge next reaches 100%.

## v0.5.2
- Changed: the in-game menu's report player, call vote, mute players and request coach buttons now match the footer icons. They have new pixel icons (warning triangle, ticked box, muted speaker, whistle), no grey squares, and are white, turning red on hover.
- Changed: those four buttons are now centred in the footer, in line with the other footer icons.

## v0.5.1
- New: voice chat restyle. Players talking show as rows on the right edge, above the ammo box's height, stacking upward: a white pixel mic, their name in Cute Pixel, and a skull at the end if they're dead. The row colour is the talker's team colour at half opacity (drawn by the game, can't be changed).
- New: while you hold your voice key, a small red box with a mic (same style as the health and ammo boxes) shows under that list.

## v0.5.0
- Fixed (partly): when joining a server, a red health box with "1" and your class model showed up for a moment between the intro screens and team select. The health and ammo boxes now stay invisible until you're on RED or BLU. The "1" and the class model can still flash briefly, because TF2 itself shows the health panel during that moment and a HUD can't hide it by team.

## v0.4.9
- Changed: the FRIENDS title above the main menu friends list is gone again.
- Changed: the friends list moved up so its vertical middle lines up with the middle of SERVERS on the left (the centre of the screen).

## v0.4.8
- Changed: the friends list moved to the right side of the main menu, where OPTIONS / ADV. OPTIONS / CONTRACKER used to be, 25px from the right edge. Its FRIENDS title is back above it, level with CREATE on the left.

## v0.4.7
- Changed: OPTIONS, ADV. OPTIONS and CONTRACKER in the footer are now pixel icons drawn to match Daydream: a gear, sliders and a clipboard. They're white and turn red on hover.
- Fixed: the HUD setting is now "crosshair uber" with separate ON and OFF buttons. The old single toggle didn't update its label, because TF2 doesn't reload the main menu when the setting changes. Each button now sets its state directly.

## v0.4.6
- Fixed: the match timer showed "0 53" instead of "0:53", because the Daydream demo has no colon. The timer digits are now Cute Pixel.
- Fixed: text that can contain characters the Daydream demo doesn't have (underscores, dashes, colons, brackets, %) now uses Cute Pixel. This covers map names on the loading screen and map info screen and the server's title on the welcome screen, so names like cp_tidal_v4 show in full.

## v0.4.5
- New: a footer along the bottom of the main menu and escape menu: a band with a thin red line on top. It fills the strip TF2 leaves lit when a side panel such as Find a Game is open, and the side panels now end right at its line.
- Changed: OPTIONS, ADV. OPTIONS and CONTRACKER moved from the right column into the footer, on the left.
- Changed: HUD SETTINGS moved to the right end of the footer. CROSSHAIR UBER ON/OFF still switches with a click and shows the current state, on the main menu and in the escape menu.

## v0.4.4
- Changed: the in-game chat is mid-size (option B): Cute Pixel at 1.5x in a slightly bigger box than v0.4.2.

## v0.4.3
- Restyled: the Find a Game mode list (Casual, Competitive, Mann vs. Machine, Community Servers, Training, Create Server) is now plain buttons in the theme: flat dark rows with the mode name in Daydream, turning red on hover. The pictures and descriptions are gone. The lock icon for modes you can't join yet and the matchmaking-ban notice still show.

## v0.4.2
- Changed: the in-game chat is smaller. The text is Cute Pixel at its native size (sharpest), in a compact box above the class model.

## v0.4.1
- New: a HUD SETTINGS section on the main menu and the escape menu, under CONTRACKER. The first setting, CROSSHAIR UBER ON/OFF, turns the small ÜberCharge bar under the crosshair on or off. Click it to switch; the label shows the current state and the setting is remembered between launches.

## v0.4.0 (killfeed, scoreboard, damage numbers, chat)
- New: the killfeed uses square dark rows with team-coloured names in Cute Pixel. Kills involving you get a cream row with dark text.
- New: the scoreboard sits in a dark box with the red frame. It has flat BLU and RED blocks with the team names and scores in Daydream, player counts under them, and the time left between them. Your stats strip along the bottom has Daydream labels and white numbers, and server, map and spectators are in Cute Pixel. The player rows keep TF2's own font, because the game uses that font everywhere.
- New: damage numbers are in Cute Pixel with a dark outline, with a bigger size for big hits. The colour still follows your TF2 damage-number settings.
- New: the in-game chat uses Cute Pixel on a flat dark background. It moved slightly up and in so it clears the class model.

## v0.3.13
- Fixed: the ÜberCharge bar is back to its full length between the boxes. "UBERCHARGE" now sits above the left end of the bar and the percentage with % above the right end. The Vaccinator splits the bar into four again.

## v0.3.12
- New: the ÜberCharge percentage now has a % sign (your Daydream %), so the row reads UBERCHARGE [bar] 73%. The number is right-aligned against the % so it stays in place from 0 to 100.
- Changed: with the Vaccinator the number next to the % is left out, because the four bar segments already show how many charges are ready and the number isn't a percentage there.

## v0.3.11
- Changed: the killstreak number moved to just left of the health box, level with the health number.
- Changed: the ÜberCharge row between the boxes now reads UBERCHARGE  [bar]  73. The word is on the left, the bar in the middle and the percentage on the right. With the Vaccinator the number shows how many charges are ready, and the bar splits into four.
- New: a second, smaller ÜberCharge bar under the crosshair, in the same spot as the sticky launcher / Huntsman bar. Only the filled part is drawn, and it follows normal Medi Guns (not the Vaccinator).

## v0.3.10
- Changed: the game-launch loading screen is now your design: the red hoboHUD logo in the middle with LOADING in white under it, full screen. The small loading box in the bottom-right corner is gone.

## v0.3.9
- Changed: the ÜberCharge bar uses the same colours as every other meter bar (white fill on the standard track), without the team-coloured track. The Vaccinator still splits it into four charges.

## v0.3.8
- Changed: the sticky launcher and Huntsman charge-up bars are now a thin white line just under the crosshair, with no text. The empty part is see-through, so it only appears while you're actually charging.
- New: the Medic's ÜberCharge sits between the health and ammo boxes as a longer bar with "ubercharge" above it in Daydream. The bar runs over a see-through track in your team colour, and the Vaccinator splits it into its four charges, with the current resistance icon on the left. Full charge flashes #d84040 and settles back on white.
- Changed: the Vita-Saw meter moved to the spot above the ammo box, so it doesn't overlap the ÜberCharge.

## v0.3.7
- Changed: the Demoman's shield CHARGE meter matches the other meters: a small Daydream label over a thin white bar, centred between the health and ammo boxes, with no stock blue/red plate. With a sticky launcher the same spot shows the sticky icon and how many stickies are out (dimmed when none are).
- Changed: the Eyelander heads meter (and the Air Strike's) moved to the spot just above the ammo box, so it doesn't overlap the charge meter.
- Changed: the sticky launcher and Huntsman charge-up bars are now a thin white line along the bottom of the ammo box instead of the stock bar outside it.

## v0.3.6
- Changed: the health and ammo boxes now follow your team. They are #d84040 red on RED and team blue on BLU, with the same see-through fill and cream outline. They switch when you change team.

## v0.3.5
- Changed: the killstreak number next to the crosshair is a bit smaller, from size 7 to size 6.

## v0.3.4
- Changed: the killstreak count is now just a small white number directly to the right of your crosshair, level with it, without a label or bar.

## v0.3.3
- Removed: the TF2 news pop-up no longer opens on the main menu, including after you leave a server. Its button was already hidden, so news is gone entirely.

## v0.3.2
- Fixed: two item meters now sit evenly in the gap between the health and ammo boxes, one at each quarter point, instead of one centred and one off to the side. A single meter stays centred.
- Changed: the Soda Popper / Baby Face's Blaster meter now sits just above the ammo box. It can show at the same time as both the Sandman and a drink, so it gets its own spot.
- Changed: the loading screen no longer shows your stats. While the game doesn't know the map yet you see only the logo, a tip and the loading box. Once it does, the map name shows big and centred with the game mode and a red line, the map photos below it for Valve maps, and authors or leaderboard in a framed box on the right. The tip is at the bottom in Cute Pixel.

## v0.3.1
- Restyled: the server loading screen has a flat dark background with the red hoboHUD logo at the top, instead of the TF2 artwork.
- Map view: once the game knows the map, the map photos for Valve maps show on the left. On the right are "loading map" in red, the map name in large Daydream, the game mode, a red line, and a dark box with the red frame. That box shows the map's authors and supporters for community maps, or your friends' leaderboard for Valve maps.
- Stats view: shown while connecting, and on servers where the game skips the map view. "Your performance report" and "your best moments" are in dark boxes with the red frame, with Daydream titles and class names, Cute Pixel numbers and tips, red "most points" bars and cream "playtime" bars.
- Fixed: when two or three item meters show at once (for example Sandman + Mad Milk, or Soda Popper + drink + Sandman), they now sit side by side instead of on top of each other. The bars are a little narrower so three fit between the health and ammo boxes.

## v0.3.0 (in-game HUD)
- New: health and ammo sit in rounded, see-through #d84040 boxes with a cream outline and big Daydream numbers, placed as in your mockup. Weapons with a clip show the clip big and the reserve small in the bottom-right corner.
- New: overheal makes a white frame pulse around the health box, which grows slightly with more overheal. Low health makes a red frame pulse there instead, and low ammo makes a red frame pulse around the ammo box.
- New: your class model stands on top of the health box.
- New: the JAR meter and every other class item meter (Razorback, heads, Kunai, Cleaver and so on) show between the two boxes as a small Daydream label over a thin white bar. The killstreak counter sits left of the class model.
- New: status icons (bleeding, Jarate, Mad Milk, Mannpower and so on) show in a row just above the boxes.
- Restyled: the match timer is now a flat dark tab with a red frame inside the top frame, with Daydream digits. "Waiting for players", setup, overtime and similar messages sit under the frame in white Daydream. Community servers get the same tab instead of the stock timer plate and clock dial.
- Restyled: the objective message ("Defend the control points...") sits in a dark box with the red frame, with the text in Cute Pixel.
- Restyled: control point icons are flat squares (red, blue or dark grey) with a thin white frame, and locked points show a pixel padlock.

## v0.2.23
- Changed: server messages (welcome screen) and map descriptions now use the Cute Pixel font (by zK4rim, free for personal and commercial use). It's included in resource/fonts, so there's nothing to install. Smoothing is off so the pixels stay sharp.
- Note: servers that send their welcome message as a web page still use the page's own font.

## v0.2.22
- Changed: in a server, the escape menu background is now see-through, so you can watch the game behind it. The flat background only shows on the main menu.
- Changed: the friends list is hidden in the escape menu while you're in a server, and still shows on the main menu.

## v0.2.21
- Fixed: the chat, party box, FIND GAME and X no longer show on top of the server loading screen.
- Fixed: the "Loadout changes will take effect on respawn" note on the class loadout screen was hidden behind the party box and RESUME. It now sits in red Daydream text in the strip between the top bar and the header's red line.
- New: the welcome / server message screen is restyled. The map stays visible but dimmed behind a dark box with the 3px red frame, a Daydream title and a red rule. CONTINUE is at the bottom right with an "E" key hint (E or Enter continues). The message text uses TF2's own font so long messages stay readable, with a red scrollbar.
- New: the map info screen uses the same box: map name, red game mode, description on the left, map photos on the right, and BACK / WATCH INTRO / CONTINUE along the bottom (E continues).
- New: the team select screen is restyled. Doors are replaced by a flat BLU block and a #d84040 RED block with player counts and their keys (3 / 4), with SPECTATE (2) and RANDOM (1) underneath. Hovering a choice frames it.
- New: the class select screen is restyled. Your class model is on the left, and a Daydream class list is on the right, each class with its key in a small red-framed box (1-9, R for random). The class under the mouse turns red. E LOADOUT and Q CANCEL sit underneath, and the number of teammates already on each class shows next to it.

## v0.2.20
- Fixed: the alerts list had a darker area under and beside its entries. The list area and its scrollbar strip are now see-through, so the whole box is one colour.

## v0.2.19
- New: the "New item acquired!" screen is restyled with a flat background, Daydream titles, item number and buttons, and a 3px #d84040 frame around the item.
- Changed: the alerts list background now matches its entries.
- Changed: item tooltips and other panels that used TF2's cream outline now use the 3px red frame.

## v0.2.18
- Changed: the alerts list now opens above the logo, the same width as the logo.
- Fixed: the delete X on alert entries was slightly cut off. Entries are a bit narrower so their buttons fit inside the list.

## v0.2.17
- New: the alerts list (opened with the "+") is restyled. It now opens right of the "+" in a flat dark box with the 3px red frame and a white Daydream title. It no longer spills past its own frame.
- New: alert entries are flat dark bars with white text. The view, accept, decline and delete buttons are flat and turn red on hover. In-game notification pop-ups use the same entries, so they match too.

## v0.2.16
- Fix attempt 4 for the notification "+": tests showed the game hides the alert button whenever the main menu file changes it at all, even just its position. The main menu is now one complete file, the stock layout with hoboHUD's changes applied in place and everything in its original order, instead of a list of changes on top of the stock file.

## v0.2.15
- Fix attempt 3 for the notification "+": the stock count label is no longer hidden (hiding it was common to every failed build). It's switched on but fully transparent.

## v0.2.14
- Fix attempt 2 for the notification "+": every failed build had hidden one stock part of the button (its badge image), so that part now stays visible and draws the thin red frame instead.
- Changed: the "You have pending alerts!" notice (inventory and store) moved to the bottom-right corner, in a dark box with a thin red frame and white text.

## v0.2.13
- Fix attempt: the notification "+" never appeared. Any partial change to the stock alert button hid it, so the button is now defined in full by hoboHUD, the way other HUDs that change it do. The red frame is a separate layer inside the button, so it shows and hides with it.

## v0.2.12
- Fixed: the notification button never showed. Daydream doesn't include "+", and a button's frame only appears after a hover. The "+" is now an image and the frame sits on the panel around it. It still blinks when there's something new, and clicking it opens the alerts list to view or clear them.

## v0.2.11
- Changed: FIND GAME and the X moved right, so the X's right edge lines up with OPTIONS / ADV. OPTIONS / CONTRACKER (25px from the screen edge). This applies on every screen.

## v0.2.10
- Changed: the main menu notification button (new items etc.) is now a small "+" in a 1px red frame, above the right end of the logo. It turns red on hover and only shows when something is unread.

## v0.2.9
- Fixed (properly this time): the yes/no pop-up frame. The game swaps in its own border on these pop-ups, so that border itself (EconItemBorder) is now the 3px red frame. Stock items in the class loadout use the same border, so they get a red frame too.

## v0.2.8
- Fixed: the red frame on yes/no pop-ups was cut off on the right and bottom. It now resizes with the pop-up.

## v0.2.7
- Fixed: dragging items in the backpack aimed at the wrong slot (you had to hold items about one row too low). The backpack stays at the top of the screen like stock, and its contents and background are moved down instead.

## v0.2.6
- Fixed: the chat message box covered the bottom and right edges of the chat's red frame. It now sits inside the frame.

## v0.2.5
- Fixed: yes/no pop-ups had no visible frame. The red frame is now drawn separately on top, so the game can't replace it.
- Fixed (second attempt): the FIND GAME frame didn't show until hovered. It's now the button's own image, which draws immediately and still slides away with the button.
- Chat: back to the stock layout apart from size, position and the red frame, to track down why sent messages don't show in the log.

## v0.2.4
- New: yes/no pop-ups (quit, disconnect, delete item and others) are restyled with a flat background, red frame, Daydream title and flat Daydream buttons that turn red on hover.
- Removed: the fixed FIND GAME copy. FIND GAME slides away with the Find a Game panel again.
- Fix attempt: chat messages weren't showing. Chat text is back to the stock font, since the log may not draw Daydream. The size, position and colours stay.

## v0.2.3
- Fixed: the chat message box appeared in the wrong place, above and left of the chat's input bar.
- Changed: FIND GAME stays on screen when the Find a Game panel is open. A fixed copy sits under the real button, which the game still slides away.

## v0.2.2
- Changed: party chat is shorter, so CREATE / SERVERS / INVENTORY stay visible and clickable while it's open. It also lines up with the 25px margin, has a red frame and a dark background, and uses Daydream text with player names in #d84040.
- Changed: the Find a Game panels (Mode Selection, Casual, Competitive, MvM, Special Event) now start below the X, so the X no longer sits on top of them. Their titles are back to full size.
- Fixed: the FIND GAME frame didn't show at startup until you hovered over it.

## v0.2.1
- Fixed: an empty red frame stayed behind when the Find a Game panel opened. The frame is now part of the FIND GAME button and slides away with it.
- Fixed: the X covered the Find a Game panel titles. The titles (Mode Selection, Casual, Competitive, Special Event) are now in a smaller white Daydream that ends before the X.
- New: the class loadout screen is restyled. The class name is in white Daydream with a red rule under it instead of the dotted line, item slots are flat, A/B/C/D are square with the active one in red, and the taunt and item buttons match.
- Changed: the stock TF2 buttons across the menus (CRAFT!, Randomize and others) are now flat and square, with white text and #d84040 on hover.

## v0.2.0
- New: the engine pop-ups (Options, the server browser, Create Server and other engine dialogs) are restyled. They get a flat dark background, a 3px #d84040 window frame and Daydream titles. Buttons are flat and turn red on hover, and lists, menus, tabs, checkboxes, sliders and scrollbars use the theme colours. Body text stays in the stock font so server names and settings stay readable.
- New: Advanced Options is restyled: flat background, red frame, Daydream title, flat OK/Cancel buttons and red section dividers.
- Changed: the party box's red frame now hugs the avatars.

## v0.1.7
- Removed: the "friends" title above the main menu friends list. The list moved up into its place.

## v0.1.6
- New: the "Loading..." box on the startup screen is restyled: a 3px #d84040 frame and the word "loading" in white Daydream.

## v0.1.5
- Changed: empty backpack slots no longer have a frame. They still get the red frame on hover.

## v0.1.4
- New: the game's loading screen (while TF2 starts up) is now flat, with the hoboHUD logo in #d84040 in the middle. This includes the Smissmas versions.

## v0.1.3
- Fixed: backpack item frames only drew their corners. They're full 2px frames in the quality colour now (3px on hover).
- Fixed: the crafting screen covered the top band, and its title ran into the party box.
- Fixed: the war paint preview covered the top band, didn't cover the bottom row, and its title ran into the party box.
- New: the friends list is back, under STORE and QUIT.
- Removed: LEVEL from the main menu.

## v0.1.2
- Removed: the friends list from the main menu (FIND GAME and the X sit there now).
- Removed: STATS from the inventory screen. The game only opens that page through its own tab.
- Changed: CHAT moved to the top-left corner (25px), as in the main menu mockup. This applies on every screen.
- Fixed: CHAT, FIND GAME and the X showed in TF2's tan instead of white.
- Fixed: MANN. CO CATALOG, BACK (ESC) and the logo didn't change colour on hover.
- Fixed: BACKPACK and WAR PAINTS were cut off ("BACKPA...").
- Fixed: the X was a few pixels shorter than the FIND GAME box.
- Fixed: the class loadout screen covered the top band and its red line.
- Text is about 6% smaller, to match the PSD sizes.

## v0.1.1
- Fixed: the inventory screen was empty. With the frame's title bar turned off, the game never set where the page goes, so it was drawn off screen. The title bar is back but invisible.
- Fixed: the main menu buttons were bunched up on the left (STORE, QUIT, OPTIONS, ADV. OPTIONS and CONTRACKER were missing or out of place).
- Fixed: FIND GAME sat at the very top of the screen. The game forces that button to y=0, so the red frame is now drawn separately at the PSD position.
- Fixed: CHAT and FIND GAME showed in TF2's tan colour instead of white.
- New: clicking the hoboHUD logo on the main menu opens the console.

## v0.1 (first build)
- Main menu restyled from the PSD: flat background, hoboHUD logo, Daydream text buttons that turn #d84040 on hover, and a red-framed friends list.
- Top bar on every menu: CHAT, a party box with a 3px red frame, FIND GAME and a red X that quits the game.
- Inventory screen restyled from the PSD: 9 class cards that are grey by default and switch to full colour with a lit-up label on hover, the BACKPACK / CRAFTING / MANN. CO CATALOG / TRADING / WAR PAINTS row, and BACK (ESC).
- Keyboard: 1-9 open each class loadout, 0 opens the backpack.
- Backpack remodel: flat theme colours, square item frames (quality colours still work), a larger 10x5 grid across the full width, and page buttons with the current page in red.
- Backpack keyboard: A and D change pages.
