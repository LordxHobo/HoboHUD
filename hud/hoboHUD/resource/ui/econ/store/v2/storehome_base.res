// hoboHUD - Mann Co. store, home page
#base "../../../hobo_base/econ/store/v2/storehome_base.res"

"Resource/UI/StoreHome_Base.res"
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
	"SaxtonBackgroundPanel"
	{
		"visible"		"0"
	}
	"StoreBackgroundPanel"
	{
		"visible"		"0"
	}
	"ItemCategoryTabs"
	{
		"ButtonSettings"
		{
			"font"		"HoboS"
			"textinsety"		"0"
			"fgcolor"		"HoboDim"
			"paintborder"		"0"
			"border"		"NoBorder"
			"defaultBgColor_override"		"HoboBand"
			"defaultFgColor_override"		"HoboDim"
			"armedBgColor_override"		"75 70 65 255"
			"armedFgColor_override"		"HoboWhite"
			"selectedBgColor_override"		"HoboRed"
			"selectedFgColor_override"		"HoboWhite"
		}
	}
	"MarketPlaceButton"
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
	"BrowseTheStoreButton"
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
