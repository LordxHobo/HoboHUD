// hoboHUD - training: practice map
#base "../../hobo_base/training/offlinepractice/mapselection.res"

"Resource/training/offlinepractice/mapselection.res"
{
	"MapImagePanel"
	{
		"border"		"HoboNoBorder"
	}
	"HackCoverBottomOfMapImagePanel"
	{
		"bgcolor_override"		"HoboBG"
	}
	"MapNameLabel"
	{
		"font"		"HoboXL"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
	}
	"CurPageLabel"
	{
		"font"		"HoboM"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
		"border"		"HoboNoBorder"
		"bgcolor_override"		"54 50 45 220"
	}
	"DifficultyLabel"
	{
		"font"		"HoboBody"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
	}
	"DifficultyComboBox"
	{
		"font"		"HoboBody"
		"Font"		"HoboBody"
		"paintborder"		"0"
		"border_override"		"NoBorder"
		"fgcolor_override"		"HoboWhite"
		"bgcolor_override"		"HoboBand"
		"disabledFgColor_override"		"HoboDim"
		"disabledBgColor_override"		"HoboBand"
		"selectionColor_override"		"HoboRed"
		"selectionTextColor_override"		"HoboWhite"
		"defaultSelectionBG2Color_override"		"HoboBand"
		"Button"
		{
			"defaultFgColor_override"		"HoboWhite"
			"defaultBgColor_override"		"HoboBand"
			"armedFgColor_override"		"HoboRed"
			"armedBgColor_override"		"HoboBand"
			"paintbackgroundtype"		"0"
		}
	}
	"PlayersLabel"
	{
		"font"		"HoboBody"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
	}
	"NumPlayersTextEntry"
	{
		"font"		"HoboBody"
		"fgcolor_override"		"HoboWhite"
		"bgcolor_override"		"HoboBand"
		"paintbackgroundtype"		"0"
		"PaintBackgroundType"		"0"
		"selectionColor_override"		"HoboRed"
	}
	"SuggestedPlayerCountLabel"
	{
		"font"		"HoboBody"
		"fgcolor"		"HoboDim"
		"fgcolor_override"		"HoboDim"
	}
	"StartOfflinePracticeButton"
	{
		"font"		"HoboM"
		"paintbackground"		"1"
		"PaintBackgroundType"		"0"
		"RoundedCorners"		"0"
		"border_default"		"NoBorder"
		"border_armed"		"NoBorder"
		"border_selected"		"NoBorder"
		"fgcolor"		"HoboWhite"
		"defaultFgColor_override"		"HoboWhite"
		"armedFgColor_override"		"HoboWhite"
		"depressedFgColor_override"		"HoboWhite"
		"selectedFgColor_override"		"HoboWhite"
		"defaultBgColor_override"		"HoboBand"
		"armedBgColor_override"		"HoboRed"
		"depressedBgColor_override"		"HoboRedHover"
		"selectedBgColor_override"		"HoboBand"
	}
}
