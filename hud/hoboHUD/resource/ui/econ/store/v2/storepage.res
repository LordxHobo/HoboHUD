// hoboHUD - Mann Co. store, item / bundle / map pages
#base "../../../hobo_base/econ/store/v2/storepage.res"

"Resource/UI/StorePage.res"
{
	"StorePage"
	{
		"bgcolor_override"		"HoboBG"
		"infocus_bgcolor_override"		"HoboBG"
		"outoffocus_bgcolor_override"		"HoboBG"
		"item_backdrop_color"		"62 57 52 255"
		"item_backdrop_paintbackgroundtype"		"0"
		"item_panel_bgcolor"		"54 50 45 255"
		"item_panel_bgcolor_mouseover"		"88 82 75 255"
		"item_panel_bgcolor_selected"		"216 64 64 255"
		"modelpanels_kv"
		{
			"PaintBackgroundType"		"0"
			"noitem_textcolor"		"HoboDim"
		}
		"cart_modelpanels_kv"
		{
			"PaintBackgroundType"		"0"
			"noitem_textcolor"		"HoboDim"
		}
	}
	"NameFilterTextEntry"
	{
		"font"		"HoboBody"
		"fgcolor_override"		"HoboWhite"
		"bgcolor_override"		"HoboBand"
		"paintbackgroundtype"		"0"
		"PaintBackgroundType"		"0"
		"selectionColor_override"		"HoboRed"
	}
	"SubcategoryFilterComboBox"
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
	"SortFilterComboBox"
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
	"PriceLabel"
	{
		"font"		"HoboBodyL"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
	}
	"NameFilterLabel"
	{
		"font"		"HoboBodyS"
		"fgcolor"		"HoboDim"
		"fgcolor_override"		"HoboDim"
	}
	"SubcategoryFiltersLabel"
	{
		"font"		"HoboBodyS"
		"fgcolor"		"HoboDim"
		"fgcolor_override"		"HoboDim"
	}
	"SortFilterLabel"
	{
		"font"		"HoboBodyS"
		"fgcolor"		"HoboDim"
		"fgcolor_override"		"HoboDim"
	}
	"ClassFilterLabel"
	{
		"font"		"HoboBodyS"
		"fgcolor"		"HoboDim"
		"fgcolor_override"		"HoboDim"
	}
	"ClassFilterTooltipLabel"
	{
		"font"		"HoboBodyS"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
	}
	"PrevPageButton"
	{
		"font"		"HoboBodyL"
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
	"NextPageButton"
	{
		"font"		"HoboBodyL"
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
	"CurPageLabel"
	{
		"font"		"HoboM"
		"fgcolor"		"HoboRed"
		"fgcolor_override"		"HoboRed"
	}
	"BackpackSpaceLabel"
	{
		"font"		"HoboBody"
		"fgcolor"		"HoboDim"
		"fgcolor_override"		"HoboDim"
	}
	"CartButton"
	{
		"font"		"HoboBodyL"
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
	"mouseoveritempanel"
	{
		"attriblabel"
		{
			"fgcolor"		"HoboDim"
		}
	}
}
