// hoboHUD - Mann Co. store frame
#base "../../../hobo_base/econ/store/v2/storepanel.res"

"Resource/UI/StorePanel.res"
{
	"store_panel"
	{
		"bgcolor_override"		"HoboBG"
		"infocus_bgcolor_override"		"HoboBG"
		"outoffocus_bgcolor_override"		"HoboBG"
		"titlebarbgcolor_override"		"HoboBand"
		"titlebarfgcolor_override"		"HoboClear"
		"titlebardisabledfgcolor_override"		"HoboClear"
		"sheetinset_bottom"		"56"
	}
	"BackgroundHeader"
	{
		"image"		""
		"fillcolor"		"HoboBand"
		"tileImage"		"0"
		"tall"		"57"
	}
	"BackgroundFooter"
	{
		"image"		""
		"fillcolor"		"HoboBand"
		"tileImage"		"0"
		"ypos"		"424"
		"tall"		"56"
	}
	"FooterLine"
	{
		"image"		""
		"fillcolor"		"HoboRed"
		"ypos"		"424"
		"tall"		"1"
	}
	"Sheet"
	{
		"HeaderLine"
		{
			"image"		""
			"fillcolor"		"HoboRed"
			"ypos"		"37"
			"tall"		"1"
		}
		"tabskv"
		{
			"font"		"HoboM"
			"selectedcolor"		"HoboWhite"
			"unselectedcolor"		"HoboDim"
			"defaultBgColor_override"		"HoboClear"
			"paintbackground"		"0"
			"activeborder_override"		"NoBorder"
			"normalborder_override"		"NoBorder"
		}
	}
	"CloseButton"
	{
		"ControlName"		"CExImageButton"
		"xpos"		"55"
		"ypos"		"444"
		"wide"		"132"
		"tall"		"16"
		"labelText"		""
		"paintbackground"		"0"
		"paintborder"		"0"
		"image_default"		"replay/thumbnails/hobohud/back_esc"
		"image_armed"		"replay/thumbnails/hobohud/back_esc"
		"image_drawcolor"		"255 255 255 255"
		"image_armedcolor"		"216 64 64 255"
		"image_depressedcolor"		"216 64 64 255"
		"SubImage"
		{
			"ControlName"		"ImagePanel"
			"fieldName"		"SubImage"
			"xpos"		"0"
			"ypos"		"0"
			"zpos"		"1"
			"wide"		"132"
			"tall"		"16"
			"visible"		"1"
			"enabled"		"1"
			"scaleImage"		"1"
			"mouseinputenabled"		"0"
			"image"		"replay/thumbnails/hobohud/back_esc"
		}
	}
	"CheckoutButton"
	{
		"paintbackground"		"0"
		"paintborder"		"0"
		"border_default"		"NoBorder"
		"border_armed"		"NoBorder"
		"fgcolor"		"HoboWhite"
		"defaultFgColor_override"		"HoboWhite"
		"armedFgColor_override"		"HoboRed"
		"depressedFgColor_override"		"HoboRed"
		"defaultBgColor_override"		"0 0 0 0"
		"armedBgColor_override"		"0 0 0 0"
		"depressedBgColor_override"		"0 0 0 0"
		"font"		"HoboXL"
		"labelText"		"checkout"
		"textAlignment"		"east"
		"xpos"		"rs1-55"
		"ypos"		"442"
		"wide"		"220"
		"tall"		"20"
	}
	"SupportCommunityMapMakersLabel"
	{
		"font"		"HoboBodyS"
		"fgcolor"		"HoboDim"
		"fgcolor_override"		"HoboDim"
	}
}
