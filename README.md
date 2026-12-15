# hoboHUD customizer

A page for customising [hoboHUD](hud/hoboHUD/README.md), a Team Fortress 2 HUD, and downloading it
as a ready-to-install zip. Everything happens in the browser: there is no server.

## What you can change
- **Format:** regular or 4K (3840×2160)
- **Colours:** accent, text, dim text, panels, box outlines, red team, blu team.
  Colours are changed in the HUD's text files and in its images.
- **Text sizes:** per group (health / ammo numbers, timer, killfeed, ...)
- **Fonts:** upload your own heading and body fonts
- **More colours:** overheal, low-health flash, heal numbers, charge bars
- **Main menu preview:** flat / day / night background, friends list
- **Sharing:** copy a link or save / load a settings file
- **Smaller download:** leave out the day / night menu videos (about 120 MB)
- **HUD options:** the in-game HUD Options (team status bar, chat size, main menu background, ...)
  as the HUD's starting choices. Anything picked in game later still wins.
- **Positions:** drag the timer + team boxes, health / ammo, item meter, uber bar, killstreak count,
  killfeed, chat and the target / healer pop-ups around the preview, or type X / Y. Positions are
  saved from the nearest edge or the centre, so they hold on any screen shape. The normal HUD and
  TF2's minimal HUD (`cl_hud_minmode 1`) each have their own positions.

## Fonts
- Cute Pixel (body text, timer) by zK4rim is included: 100% free for personal and commercial use.
  https://www.dafont.com/cutepixel.font
- Daydream (headings, numbers) is not included: free for personal use only.
  https://www.dafont.com/daydream-3.font  Put `Daydream.ttf` in `hoboHUD/resource/fonts/` after
  unzipping, or upload it on the page. Until then the preview draws headings with letter shapes
  from [Tiny5](https://github.com/Gissio/font_tiny5) (SIL Open Font License,
  `fonts/TINY5_LICENSE.txt`; outlines in `fonts/standin-glyphs.json`), each stretched to
  Daydream's measured letter size (`fonts/daydream-metrics.json`: widths and heights only, no
  letter shapes). They're drawn as shapes rather than as a font, so they look the same everywhere.

## Installing the HUD
Unzip into `Team Fortress 2/tf/custom/` so you get `tf/custom/hoboHUD/`.

## Layout
- `index.html`, `css/`, `js/`: the page
- `hud/hoboHUD/`: the HUD files the page builds the zip from
- `hud/manifest.json`: list of HUD files and the images the page may recolour
- `js/vendor/jszip.min.js`: JSZip (MIT), for making the zip
