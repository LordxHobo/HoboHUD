# hoboHUD customizer

A page for customising [hoboHUD](hud/hoboHUD/README.md), a Team Fortress 2 HUD, and downloading it
as a ready-to-install zip. Everything happens in the browser: there is no server.

## What you can change
- **Format:** regular or 4K (3840×2160)
- **Colours:** accent, text, dim text, panels, box outlines, red team, blu team.
  Colours are changed in the HUD's text files and in its images.
- **Text sizes:** per group (health / ammo numbers, timer, killfeed, ...)
- **Fonts:** upload your own heading and body fonts
- **HUD options:** the in-game HUD Options (team status bar, chat size, main menu background, ...)
  as the HUD's starting choices. Anything picked in game later still wins.
- **Positions:** drag the health / ammo boxes, item meter, killfeed, chat and the target / healer
  pop-ups around the preview, or type X / Y. Positions count from the nearest edge or the centre,
  so they hold on any screen shape. The minimal HUD (`cl_hud_minmode 1`) has its own health / ammo
  positions: switch the preview to "Minimal HUD" to move those.

## Fonts
hoboHUD's default fonts are not included:
- Daydream (headings, numbers): https://www.dafont.com/daydream-3.font
- Cute Pixel (body text, timer): https://www.dafont.com/cutepixel.font

Put `Daydream.ttf` and `CutePixel.ttf` in `hoboHUD/resource/fonts/` after unzipping, or upload
fonts on the page.

## Installing the HUD
Unzip into `Team Fortress 2/tf/custom/` so you get `tf/custom/hoboHUD/`.

## Layout
- `index.html`, `css/`, `js/`: the page
- `hud/hoboHUD/`: the HUD files the page builds the zip from
- `hud/manifest.json`: list of HUD files and the images the page may recolour
- `js/vendor/jszip.min.js`: JSZip (MIT), for making the zip
