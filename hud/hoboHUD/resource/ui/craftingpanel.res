// hoboHUD - crafting: blueprint list and recipe
#base "hobo_base/craftingpanel.res"

"Resource/UI/CraftingPanel.res"
{
	"crafting_panel"
	{
		"ypos"		"57"
		"tall"		"367"
		"filter_ypos"		"38"
		"bgcolor_override"		"HoboBG"
		"infocus_bgcolor_override"		"HoboBG"
		"outoffocus_bgcolor_override"		"HoboBG"
		"modelpanels_kv"
		{
			"PaintBackgroundType"		"0"
			"bgcolor_override"		"62 57 52 255"
			"noitem_textcolor"		"HoboDim"
			"MainContentsContainer"
			{
				"namelabel"
				{
					"font"		"HoboBodyS"
					"fgcolor"		"HoboDim"
				}
			}
		}
		"recipebuttons_kv"
		{
			"font"		"HoboBody"
			"tall"		"16"
			"wide"		"290"
			"defaultFgColor_override"		"HoboDim"
			"armedFgColor_override"		"HoboWhite"
			"depressedFgColor_override"		"HoboRed"
			"selectedFgColor_override"		"HoboRed"
		}
	}
	"ClassLabel"
	{
		"font"		"HoboXL"
		"ypos"		"6"
		"wide"		"500"
		"tall"		"28"
		"fgcolor_override"		"HoboWhite"
	}
	"selectedrecipecontainer"
	{
		"RecipeTitle"
		{
			"font"		"HoboBodyL"
			"fgcolor"		"HoboWhite"
		}
		"RecipeInputStringLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboBluText"
		}
		"InputLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboDim"
		}
		"OutputLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboDim"
		}
		"CraftButton"
		{
			"font"		"HoboXL"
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
		"FreeAccountLabel"
		{
			"font"		"HoboBodyS"
			"fgcolor"		"HoboRedText"
		}
		"UpgradeButton"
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
	"recipecontainerscroller"
	{
		"ypos"		"78"
		"wide"		"290"
		"tall"		"234"
		"fgcolor_override"		"HoboDim"
	}
	"recipecontainer"
	{
		"wide"		"290"
	}
	"mouseoveritempanel"
	{
		"noitem_textcolor"		"HoboDim"
		"attriblabel"
		{
			"fgcolor"		"HoboDim"
		}
	}
	"mousedragitempanel"
	{
		"noitem_textcolor"		"HoboDim"
	}
	"TooltipPanel"
	{
		"PaintBackgroundType"		"0"
		"paintbackground"		"1"
		"bgcolor_override"		"54 50 45 245"
		"border"		"HoboThinRedBorder"
		"paintborder"		"1"
		"TipLabel"
		{
			"font"		"HoboBody"
			"fgcolor_override"		"HoboWhite"
		}
	}
}
