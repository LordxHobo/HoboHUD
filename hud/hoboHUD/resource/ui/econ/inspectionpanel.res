// hoboHUD - item inspection / war paint preview
#base "../hobo_base/econ/inspectionpanel.res"

"Resource/UI/econ/QuestEditorPanel.res"
{
	"BGImage"
	{
		"image"		"replay/thumbnails/hobohud/inspect_bg"
	}
	"PaintkitPreviewContainer"
	{
		"bgcolor_override"		"HoboBG"
		"paintbackground"		"1"
		"paintbackgroundtype"		"0"
		"PaintBackgroundType"		"0"
		"border"		"HoboThinRedBorder"
		"paintborder"		"1"
		"consume_mode"
		{
			"border"		"HoboRedBorder"
		}
		"ComboBoxValidPaintkits"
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
		"ComboBoxValidItems"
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
		"PaintkitLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
		"ItemLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
		"WearLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
		"WearSlider"
		{
			"fgcolor_override"		"HoboWhite"
			"bgcolor_override"		"HoboBand"
		}
		"NewSeedButton"
		{
			"font"		"HoboCard"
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
		"SeedTextEntry"
		{
			"font"		"HoboKill"
			"fgcolor_override"		"HoboWhite"
			"bgcolor_override"		"HoboBand"
			"paintbackgroundtype"		"0"
			"PaintBackgroundType"		"0"
			"selectionColor_override"		"HoboRed"
		}
		"MarketButton"
		{
			"font"		"HoboS"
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
