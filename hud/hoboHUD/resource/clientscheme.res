//=========================================================================
// hoboHUD - clientscheme
// Everything not listed here comes from the stock TF2 scheme in
// hobo_base/clientscheme_base.res
//=========================================================================
#base "hobo_base/clientscheme_base.res"

Scheme
{
	Colors
	{
		"HoboBG"			"54 50 45 255"
		"MenuColor"			"255 255 255 255"	// voice-command menus: text
		"ItemColor"			"216 64 64 255"		// voice-command menus: highlight
		"MenuBoxBg"			"54 50 45 225"		// voice-command menus: box
		"HoboBand"			"62 57 52 255"
		"HoboFriendsBG"		"40 37 33 255"
		"HoboRed"			"216 64 64 255"		// #d84040
		"HoboRedHover"		"232 98 98 255"
		"HoboDim"			"104 100 97 255"
		"HoboWhite"			"255 255 255 255"
		"HoboClear"			"0 0 0 0"
		"HoboShade"			"22 20 18 200"		// dims the map behind in-game menus
		"HoboBox"			"54 50 45 245"
		"HoboBlu"			"88 128 152 255"
		"HoboBluText"		"125 170 205 255"	// team names on dark rows (killfeed)
		"HoboRedText"		"232 84 84 255"

		// The game uses TFOrange as the "current page" colour in the backpack
		// and as the hover colour on many stock buttons
		"TFOrange"			"216 64 64 255"
	}

	BaseSettings
	{
		// Stock TF2 buttons everywhere: flat, white text, red on hover
		Button.TextColor				"HoboWhite"
		Button.BgColor					"HoboBand"
		Button.ArmedTextColor			"HoboWhite"
		Button.ArmedBgColor				"HoboRed"
		Button.SelectedTextColor		"HoboWhite"
		Button.SelectedBgColor			"HoboRed"
		Button.DepressedTextColor		"HoboWhite"
		Button.DepressedBgColor			"HoboRedHover"

		// pop-ups that rely on their border for a background (leave game, ...) get a solid one
		Econ.Dialog.BgColor				"HoboBG"
		Econ.Button.BgColor				"HoboBand"
		Econ.Button.FgColor				"HoboWhite"
		Econ.Button.ArmedBgColor		"HoboRed"
		Econ.Button.ArmedFgColor		"HoboWhite"
		Econ.Button.DepressedBgColor	"HoboRedHover"
		Econ.Button.DepressedFgColor	"HoboWhite"

		// Loadout presets: the active preset is red
		Econ.Button.PresetDefaultColorFg	"HoboWhite"
		Econ.Button.PresetArmedColorFg		"HoboWhite"
		Econ.Button.PresetDepressedColorFg	"HoboWhite"
		Econ.Button.PresetDefaultColorBg	"HoboRed"
		Econ.Button.PresetArmedColorBg		"HoboRedHover"
		Econ.Button.PresetDepressedColorBg	"HoboRedHover"
	}

	Fonts
	{
		// Daydream: put Daydream.ttf in hoboHUD/resource/fonts/
		"HoboXL"	// main menu / inventory text, 45pt in the PSD
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"19"
				"weight"	"0"
				"antialias"	"1"
				"additive"	"0"
			}
		}
		"HoboL"		// 35pt in the PSD (level, friends, backpack row)
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"15"
				"weight"	"0"
				"antialias"	"1"
			}
		}
		"HoboM"		// backpack header
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"12"
				"weight"	"0"
				"antialias"	"1"
			}
		}
		"HoboCard"	// HUD options card titles (Daydream, between HoboS and HoboM)
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"9"
				"weight"	"0"
				"antialias"	"1"
			}
		}
		"HoboS"		// friend names, page numbers, combo boxes
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"7"
				"weight"	"0"
				"antialias"	"1"
			}
		}
		"HoboHuge"	// health / ammo numbers
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"25"
				"weight"	"0"
				"antialias"	"1"
			}
		}
		// item tooltips (hover an item): the stock fonts one step smaller (11 -> 9, 12 -> 10), so long
		// tooltips are shorter and less likely to reach under the top bar. Delete these two to go back.
		"ItemFontAttribLarge"
		{
			"1"
			{
				"name"		"TF2 Secondary"
				"tall"		"9"
				"weight"	"500"
				"additive"	"0"
				"antialias"	"1"
			}
		}
		"ItemFontNameLarge"
		{
			"1"
			{
				"name"		"TF2 Build"
				"tall"		"10"
				"weight"	"500"
				"additive"	"0"
				"antialias"	"1"
			}
		}
		"HoboMini"	// minimal HUD (cl_hud_minmode): health / ammo next to the crosshair, shadowed (no box behind)
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"12"
				"weight"	"0"
				"antialias"	"1"
				"dropshadow"	"1"
			}
		}
		"HoboMiniS"	// minimal HUD: reserve ammo
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"8"
				"weight"	"0"
				"antialias"	"1"
				"dropshadow"	"1"
			}
		}
		"HoboChat"	// party chat in the menus: Cute Pixel at the in-game chat's size (1.5x)
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"11"
				"weight"	"0"
				"antialias"	"0"
			}
		}
		"HoboBodyS"	// small Cute Pixel (1x): scoreboard info, spectators
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"7"
				"weight"	"0"
				"antialias"	"0"
			}
		}
		"HoboKill"	// killfeed names
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"11"	// was 14; killfeed rows 14 tall
				"weight"	"0"
				"antialias"	"0"
			}
		}
		"HoboDmg"	// damage numbers
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"14"
				"weight"	"0"
				"antialias"	"0"
				"outline"	"1"
			}
		}
		"HoboDmgBig"	// big damage numbers (crits, big hits)
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"21"
				"weight"	"0"
				"antialias"	"0"
				"outline"	"1"
			}
		}
		"HoboTimer"	// timer digits (Daydream has no ":")
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"14"
				"weight"	"0"
				"antialias"	"0"
			}
		}
		"HoboBodyL"	// map names / titles that can contain _ - : (Cute Pixel 3x)
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"21"
				"weight"	"0"
				"antialias"	"0"
			}
		}
		"HoboBody"	// server messages and map descriptions (Cute Pixel, 2x its pixel grid at 1080p)
		{
			"1"
			{
				"name"		"CutePixel"
				"tall"		"14"
				"weight"	"0"
				"antialias"	"0"
			}
		}
		"HoboXS"	// friend status
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"6"
				"weight"	"0"
				"antialias"	"1"
			}
		}
	}

	Borders
	{
		// 3px #d84040 frame, as in the PSD
		"TFFatLineBorderBlueBG"	// hoboHUD: victory screen (only winpanel uses it)
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
		}
		"TFFatLineBorderRedBG"	// hoboHUD: victory screen (only winpanel uses it)
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
		}
		"TFFatLineBorderBlueBGMoreOpaque"	// hoboHUD: victory screen (only winpanel uses it)
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBlu" "offset" "0 0" } "2" { "color" "HoboBlu" "offset" "0 0" } "3" { "color" "HoboBlu" "offset" "0 0" } }
		}
		"TFFatLineBorderRedBGMoreOpaque"	// hoboHUD: victory screen (only winpanel uses it)
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
		}
		"HoboRedBorder"
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
		}
		// no frame at all (buttons that only get one on hover)
		"HoboNoBorder"
		{
			"inset" "0 0 0 0"
		}
		// 1px #d84040 frame (notification button)
		"HoboRedTopLine"		// one red line along the top only (party chat typing bar)
		{
			"inset" "0 0 0 0"
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } }
		}
		"HoboThinRedBorder"
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } }
		}
		"HoboWhiteBorder"
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
		}

		// Square buttons instead of rounded ones
		"ButtonBorder"				{ "inset" "0 0 0 0" "backgroundtype" "0" }
		"ButtonKeyFocusBorder"		{ "inset" "0 0 0 0" "backgroundtype" "0" }
		"ButtonDepressedBorder"		{ "inset" "0 0 0 0" "backgroundtype" "0" }
		"Econ.Button.Border.Default"	{ "inset" "0 0 0 0" "backgroundtype" "0" }
		"Econ.Button.Border.Armed"		{ "inset" "0 0 0 0" "backgroundtype" "0" }

		// FIND GAME frame, drawn on the button itself so it slides away with it
		"HoboFindGameBorder"
		{
			"bordertype"			"scalable_image"
			"backgroundtype"		"0"
			"image"					"replay/thumbnails/hobohud/findgame_frame"
			"src_corner_height"		"88"
			"src_corner_width"		"88"
			"draw_corner_width"		"4"
			"draw_corner_height"	"20"
		}

		// The game forces this border onto yes/no pop-ups (and stock items in the class loadout)
		"EconItemBorder"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
		}

		// Item cards (new item screen, item tooltips, ...): 3px red frame instead of the cream outline
		"TFFatLineBorder"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
		}

		// Advanced Options section dividers
		"OptionsCategoryBorder"
		{
			"inset" "0 0 1 1"
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } }
		}

		// Backpack/loadout item slots: flat square frames in the quality colour (line borders, so every edge draws)
		"BackpackItemGrayedOut"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
			Right	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
			Top	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
			Bottom	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
		}
		"BackpackItemGrayedOut_Selected"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
			Right	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
			Top	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
			Bottom	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
		}
		"BackpackItemBorder"	// empty slots (and items when quality colours are turned off): no frame
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
		}
		"BackpackItemMouseOverBorder"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Top	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
		}
		"BackpackItemSelectedBorder"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
			Top	{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboWhite" "offset" "0 0" } "2" { "color" "HoboWhite" "offset" "0 0" } "3" { "color" "HoboWhite" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
			Right	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
			Top	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
			Bottom	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
			Right	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
			Top	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
			Bottom	{ "1" { "color" "Black" "offset" "0 0" } "2" { "color" "Black" "offset" "0 0" } "3" { "color" "Black" "offset" "0 0" } }
		}
		"BackpackItemBorder_Unique"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Unique"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } "3" { "color" "QualityColorUnique" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } "3" { "color" "QualityColorUnique" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } "3" { "color" "QualityColorUnique" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorUnique" "offset" "0 0" } "2" { "color" "QualityColorUnique" "offset" "0 0" } "3" { "color" "QualityColorUnique" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Unique"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Unique"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorUnique_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_1"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_1"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } "3" { "color" "QualityColorrarity1" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } "3" { "color" "QualityColorrarity1" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } "3" { "color" "QualityColorrarity1" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity1" "offset" "0 0" } "2" { "color" "QualityColorrarity1" "offset" "0 0" } "3" { "color" "QualityColorrarity1" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_1"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_1"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity1_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_2"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_2"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } "3" { "color" "QualityColorrarity2" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } "3" { "color" "QualityColorrarity2" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } "3" { "color" "QualityColorrarity2" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity2" "offset" "0 0" } "2" { "color" "QualityColorrarity2" "offset" "0 0" } "3" { "color" "QualityColorrarity2" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_2"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_2"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity2_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_3"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_3"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } "3" { "color" "QualityColorrarity3" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } "3" { "color" "QualityColorrarity3" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } "3" { "color" "QualityColorrarity3" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity3" "offset" "0 0" } "2" { "color" "QualityColorrarity3" "offset" "0 0" } "3" { "color" "QualityColorrarity3" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_3"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_3"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity3_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_4"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_4"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } "3" { "color" "QualityColorrarity4" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } "3" { "color" "QualityColorrarity4" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } "3" { "color" "QualityColorrarity4" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity4" "offset" "0 0" } "2" { "color" "QualityColorrarity4" "offset" "0 0" } "3" { "color" "QualityColorrarity4" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_4"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_4"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorrarity4_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Haunted"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Haunted"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } "3" { "color" "QualityColorHaunted" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } "3" { "color" "QualityColorHaunted" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } "3" { "color" "QualityColorHaunted" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorHaunted" "offset" "0 0" } "2" { "color" "QualityColorHaunted" "offset" "0 0" } "3" { "color" "QualityColorHaunted" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Haunted"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Haunted"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorHaunted_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_PaintkitWeapon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_PaintkitWeapon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeapon" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_PaintkitWeapon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeapon_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_PaintkitWeapon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "2" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } "3" { "color" "QualityColorPaintkitWeaponGreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Collectors"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Collectors"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } "3" { "color" "QualityColorCollectors" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } "3" { "color" "QualityColorCollectors" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } "3" { "color" "QualityColorCollectors" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCollectors" "offset" "0 0" } "2" { "color" "QualityColorCollectors" "offset" "0 0" } "3" { "color" "QualityColorCollectors" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Collectors"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Collectors"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCollectors_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Vintage"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Vintage"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } "3" { "color" "QualityColorVintage" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } "3" { "color" "QualityColorVintage" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } "3" { "color" "QualityColorVintage" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorVintage" "offset" "0 0" } "2" { "color" "QualityColorVintage" "offset" "0 0" } "3" { "color" "QualityColorVintage" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Vintage"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Vintage"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorVintage_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Community"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Community"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } "3" { "color" "QualityColorCommunity" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } "3" { "color" "QualityColorCommunity" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } "3" { "color" "QualityColorCommunity" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCommunity" "offset" "0 0" } "2" { "color" "QualityColorCommunity" "offset" "0 0" } "3" { "color" "QualityColorCommunity" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Community"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Community"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCommunity_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Developer"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Developer"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } "3" { "color" "QualityColorDeveloper" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } "3" { "color" "QualityColorDeveloper" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } "3" { "color" "QualityColorDeveloper" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorDeveloper" "offset" "0 0" } "2" { "color" "QualityColorDeveloper" "offset" "0 0" } "3" { "color" "QualityColorDeveloper" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Developer"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Developer"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorDeveloper_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_SelfMade"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_SelfMade"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } "3" { "color" "QualityColorSelfMade" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } "3" { "color" "QualityColorSelfMade" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } "3" { "color" "QualityColorSelfMade" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorSelfMade" "offset" "0 0" } "2" { "color" "QualityColorSelfMade" "offset" "0 0" } "3" { "color" "QualityColorSelfMade" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_SelfMade"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_SelfMade"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorSelfMade_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Customized"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Customized"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } "3" { "color" "QualityColorCustomized" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } "3" { "color" "QualityColorCustomized" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } "3" { "color" "QualityColorCustomized" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCustomized" "offset" "0 0" } "2" { "color" "QualityColorCustomized" "offset" "0 0" } "3" { "color" "QualityColorCustomized" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Customized"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Customized"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCustomized_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Strange"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Strange"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } "3" { "color" "QualityColorStrange" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } "3" { "color" "QualityColorStrange" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } "3" { "color" "QualityColorStrange" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorStrange" "offset" "0 0" } "2" { "color" "QualityColorStrange" "offset" "0 0" } "3" { "color" "QualityColorStrange" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Strange"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Strange"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorStrange_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_Completed"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_Completed"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } "3" { "color" "QualityColorCompleted" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } "3" { "color" "QualityColorCompleted" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } "3" { "color" "QualityColorCompleted" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCompleted" "offset" "0 0" } "2" { "color" "QualityColorCompleted" "offset" "0 0" } "3" { "color" "QualityColorCompleted" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_Completed"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_Completed"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "2" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } "3" { "color" "QualityColorCompleted_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_RarityDefault"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_RarityDefault"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } "3" { "color" "ItemRarityDefault" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } "3" { "color" "ItemRarityDefault" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } "3" { "color" "ItemRarityDefault" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityDefault" "offset" "0 0" } "2" { "color" "ItemRarityDefault" "offset" "0 0" } "3" { "color" "ItemRarityDefault" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_RarityDefault"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_RarityDefault"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityDefault_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_RarityCommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_RarityCommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } "3" { "color" "ItemRarityCommon" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } "3" { "color" "ItemRarityCommon" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } "3" { "color" "ItemRarityCommon" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityCommon" "offset" "0 0" } "2" { "color" "ItemRarityCommon" "offset" "0 0" } "3" { "color" "ItemRarityCommon" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_RarityCommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_RarityCommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityCommon_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_RarityUncommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_RarityUncommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } "3" { "color" "ItemRarityUncommon" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } "3" { "color" "ItemRarityUncommon" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } "3" { "color" "ItemRarityUncommon" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityUncommon" "offset" "0 0" } "2" { "color" "ItemRarityUncommon" "offset" "0 0" } "3" { "color" "ItemRarityUncommon" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_RarityUncommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_RarityUncommon"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityUncommon_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_RarityRare"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_RarityRare"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } "3" { "color" "ItemRarityRare" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } "3" { "color" "ItemRarityRare" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } "3" { "color" "ItemRarityRare" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityRare" "offset" "0 0" } "2" { "color" "ItemRarityRare" "offset" "0 0" } "3" { "color" "ItemRarityRare" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_RarityRare"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_RarityRare"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityRare_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_RarityMythical"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_RarityMythical"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } "3" { "color" "ItemRarityMythical" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } "3" { "color" "ItemRarityMythical" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } "3" { "color" "ItemRarityMythical" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityMythical" "offset" "0 0" } "2" { "color" "ItemRarityMythical" "offset" "0 0" } "3" { "color" "ItemRarityMythical" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_RarityMythical"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_RarityMythical"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityMythical_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_RarityLegendary"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_RarityLegendary"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } "3" { "color" "ItemRarityLegendary" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } "3" { "color" "ItemRarityLegendary" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } "3" { "color" "ItemRarityLegendary" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityLegendary" "offset" "0 0" } "2" { "color" "ItemRarityLegendary" "offset" "0 0" } "3" { "color" "ItemRarityLegendary" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_RarityLegendary"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_RarityLegendary"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityLegendary_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemBorder_RarityAncient"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } }
		}
		"BackpackItemMouseOverBorder_RarityAncient"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } "3" { "color" "ItemRarityAncient" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } "3" { "color" "ItemRarityAncient" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } "3" { "color" "ItemRarityAncient" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityAncient" "offset" "0 0" } "2" { "color" "ItemRarityAncient" "offset" "0 0" } "3" { "color" "ItemRarityAncient" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutBorder_RarityAncient"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
		}
		"BackpackItemGreyedOutSelectedBorder_RarityAncient"
		{
			"bordertype" ""
			"backgroundtype" "0"
			"image" ""
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
			Right	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
			Top	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
			Bottom	{ "1" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "2" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } "3" { "color" "ItemRarityAncient_GreyedOut" "offset" "0 0" } }
		}
	}

	CustomFontFiles
	{
		"50"
		{
			"font"	"resource/fonts/Daydream.ttf"
			"name"	"Daydream"
		}
		"51"
		{
			"font"	"resource/fonts/CutePixel.ttf"
			"name"	"CutePixel"
		}
	}
}
