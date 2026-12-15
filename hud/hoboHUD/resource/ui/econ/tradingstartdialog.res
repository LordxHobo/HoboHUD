// hoboHUD - trading: find a trading partner
#base "../hobo_base/econ/tradingstartdialog.res"

"Resource/UI/TradingStartDialog.res"
{
	"TradingStartDialog"
	{
		"bgcolor_override"		"HoboBG"
		"paintbackground"		"1"
		"paintbackgroundtype"		"0"
		"PaintBackgroundType"		"0"
		"border"		"HoboRedBorder"
		"paintborder"		"1"
		"button_kv"
		{
			"button"
			{
				"font"		"HoboBody"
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
				"selectedBgColor_override"		"HoboRed"
			}
		}
	}
	"TitleLabel"
	{
		"font"		"HoboXL"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
		"ypos"		"14"
		"tall"		"28"
	}
	"PlayerListScroller"
	{
		"PaintBackgroundType"		"0"
		"bgcolor_override"		"HoboBand"
		"fgcolor_override"		"HoboWhite"
	}
	"CancelButton"
	{
		"font"		"HoboL"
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
		"selectedBgColor_override"		"HoboRed"
	}
	"StatePanel0"
	{
		"PaintBackgroundType"		"0"
		"paintbackground"		"0"
		"QueryLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
		"subbutton0"
		{
			"font"		"HoboL"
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
			"selectedBgColor_override"		"HoboRed"
		}
		"subbutton1"
		{
			"font"		"HoboL"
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
			"selectedBgColor_override"		"HoboRed"
		}
		"subbutton2"
		{
			"font"		"HoboL"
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
			"selectedBgColor_override"		"HoboRed"
		}
	}
	"StatePanel1"
	{
		"PaintBackgroundType"		"0"
		"paintbackground"		"0"
		"QueryLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
		"EmptyPlayerListLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboDim"
			"fgcolor_override"		"HoboDim"
		}
	}
	"StatePanel2"
	{
		"PaintBackgroundType"		"0"
		"paintbackground"		"0"
		"QueryLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
		"EmptyPlayerListLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboDim"
			"fgcolor_override"		"HoboDim"
		}
	}
	"StatePanel3"
	{
		"PaintBackgroundType"		"0"
		"paintbackground"		"0"
		"QueryLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
		"URLHelpLabel"
		{
			"font"		"HoboBodyS"
			"fgcolor"		"HoboDim"
			"fgcolor_override"		"HoboDim"
		}
		"URLFailLabel"
		{
			"font"		"HoboBodyS"
			"fgcolor"		"HoboRedText"
			"fgcolor_override"		"HoboRedText"
		}
		"URLSearchingLabel"
		{
			"font"		"HoboBodyS"
			"fgcolor"		"HoboDim"
			"fgcolor_override"		"HoboDim"
		}
		"URLEntry"
		{
			"font"		"HoboBody"
			"fgcolor_override"		"HoboWhite"
			"bgcolor_override"		"HoboBand"
			"paintbackgroundtype"		"0"
			"PaintBackgroundType"		"0"
			"selectionColor_override"		"HoboRed"
		}
		"subbutton0"
		{
			"font"		"HoboL"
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
			"selectedBgColor_override"		"HoboRed"
		}
	}
}
