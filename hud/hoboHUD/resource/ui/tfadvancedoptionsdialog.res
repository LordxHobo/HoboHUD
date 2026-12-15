// hoboHUD - Advanced Options pop-up
#base "hobo_base/tfadvancedoptionsdialog.res"

"Resource\UI\TFAdvancedOptionsDialog.res"
{
	"TFAdvancedOptionsDialog"
	{
		"bgcolor_override"		"HoboBG"
		"paintbackgroundtype"	"0"
		"paintbackground"		"1"
		"paintborder"			"1"
		"border"				"HoboRedBorder"
		"slider_h"				"34"	// stock 25 cut off the value labels under the sliders (0.00 / 1.00)
	}

	"TitleLabel"
	{
		"font"				"HoboL"
		"labelText"			"advanced options"
		"textAlignment"		"west"
		"xpos"				"12"
		"ypos"				"6"
		"wide"				"476"
		"tall"				"28"
		"fgcolor_override"	"HoboWhite"
	}

	"PanelListPanel"
	{
		"xpos"		"12"
		"ypos"		"40"
		"wide"		"476"
		"tall"		"262"
	}

	"CancelButton"
	{
		"labelText"		"cancel"
		"font"			"HoboM"
		"xpos"			"138"
		"ypos"			"312"
		"wide"			"110"
		"tall"			"24"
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

	"OkButton"
	{
		"labelText"		"ok"
		"font"			"HoboM"
		"xpos"			"252"
		"ypos"			"312"
		"wide"			"110"
		"tall"			"24"
		"paintbackground"	"1"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
		"fgcolor"					"HoboWhite"
		"defaultFgColor_override"	"HoboWhite"
		"armedFgColor_override"		"HoboWhite"
		"depressedFgColor_override"	"HoboWhite"
		"defaultBgColor_override"	"HoboRed"
		"armedBgColor_override"		"HoboRedHover"
		"depressedBgColor_override"	"HoboRedHover"
	}

	"TooltipPanel"
	{
		"border"		"HoboRedBorder"
		"bgcolor_override"	"HoboBand"
		"PaintBackgroundType"	"0"

		"TipLabel"
		{
			"fgcolor_override"	"HoboWhite"
		}
	}
}
