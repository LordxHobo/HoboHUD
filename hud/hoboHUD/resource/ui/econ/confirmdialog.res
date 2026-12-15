// hoboHUD - yes/no pop-ups (quit, disconnect, delete item, ...)
#base "../hobo_base/econ/confirmdialog.res"

"Resource/UI/ConfirmDialog.res"
{
	"ConfirmDialog"
	{
		"bgcolor_override"	"HoboBG"
		"PaintBackgroundType"	"0"
		"paintborder"		"1"
		"border"			"HoboRedBorder"
	}

	"TitleLabel"
	{
		"font"				"HoboXL"
		"ypos"				"14"
		"tall"				"28"
		"fgcolor_override"	"HoboWhite"
	}

	"ExplanationLabel"
	{
		"fgcolor_override"	"HoboDim"
	}

	"CancelButton"
	{
		"font"			"HoboL"
		"paintbackground"	"1"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
		"fgcolor"					"HoboWhite"
		"defaultFgColor_override"	"HoboWhite"
		"armedFgColor_override"		"HoboWhite"
		"depressedFgColor_override"	"HoboWhite"
		"defaultBgColor_override"	"HoboBand"
		"armedBgColor_override"		"HoboRed"
		"depressedBgColor_override"	"HoboRedHover"
	}

	"ConfirmButton"
	{
		"font"			"HoboL"
		"paintbackground"	"1"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
		"fgcolor"					"HoboWhite"
		"defaultFgColor_override"	"HoboWhite"
		"armedFgColor_override"		"HoboWhite"
		"depressedFgColor_override"	"HoboWhite"
		"defaultBgColor_override"	"HoboBand"
		"armedBgColor_override"		"HoboRed"
		"depressedBgColor_override"	"HoboRedHover"
	}
}
