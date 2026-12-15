// hoboHUD - single class loadout (items, presets, taunts)
#base "hobo_base/classloadoutpanel.res"

"Resource/UI/FullLoadoutPanel.res"
{
	"class_loadout_panel"
	{
		"bgcolor_override"				"HoboBG"
		"infocus_bgcolor_override"		"HoboBG"
		"outoffocus_bgcolor_override"	"HoboBG"

		"modelpanels_kv"
		{
			"paintbackground"		"1"
			"PaintBackgroundType"	"0"
			"bgcolor_override"		"HoboBand"
			"noitem_textcolor"		"HoboDim"
		}

		"itemoptionpanels_kv"
		{
			"paintbackground"	"1"
			"fgcolor"					"HoboWhite"
			"defaultFgColor_override"	"HoboWhite"
			"armedFgColor_override"		"HoboWhite"
			"defaultBgColor_override"	"HoboRed"
			"armedBgColor_override"		"HoboRedHover"
		}
	}

	"CaratLabel"		{ "visible" "0" "xpos" "9999" }
	"TauntCaratLabel"	{ "visible" "0" "xpos" "9999" }

	"ClassLabel"
	{
		"font"			"HoboXL"
		"xpos"			"c-305"
		"ypos"			"12"
		"wide"			"300"
		"tall"			"26"
		"fgcolor_override"	"HoboWhite"
	}
	"TauntLabel"
	{
		"font"			"HoboXL"
		"labelText"		"taunts"
		"xpos"			"c-120"
		"ypos"			"12"
		"wide"			"240"
		"tall"			"26"
		"fgcolor_override"	"HoboRed"
	}

	// no line under the class name (stock: a dotted line)
	"TopLine"
	{
		"visible"		"0"
		"xpos"			"9999"
		"wide"			"0"
		"tall"			"0"
		"image"			""
		"fillcolor"		"0 0 0 0"
	}

	"TauntHintLabel"
	{
		"fgcolor_override"	"HoboDim"
	}

	"ItemOptionsPanel"
	{
		"bgcolor_override"		"HoboBand"
		"PaintBackgroundType"	"0"
	}
}
