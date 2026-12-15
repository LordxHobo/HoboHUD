// hoboHUD - Character Info & Loadout frame (top band, bottom band, BACK and STATS)
"Resource/UI/CharInfoPanel.res"
{
	"character_info"
	{
		"ControlName"	"EditablePanel"
		"fieldName"		"character_info"
		"xpos"			"0"
		"ypos"			"0"
		"wide"			"f0"
		"tall"			"480"
		"autoResize"	"0"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"	"0"
		// The title bar has to stay "visible": with it off the game never sets the sheet's
		// y position and the whole inventory page ends up off screen. It's made invisible
		// and zero-height below instead.
		"settitlebarvisible"	"1"
		"setclosebuttonvisible"	"0"
		"title"			" "
		"title_font"	"HoboS"
		"titletextinsetX"	"0"
		"titletextinsetY"	"-13"
		"titlebarfgcolor_override"			"HoboClear"
		"titlebardisabledfgcolor_override"	"HoboClear"
		"titlebarbgcolor_override"			"HoboClear"
		"PaintBackgroundType"	"0"
		"bgcolor_override"				"HoboBG"
		"infocus_bgcolor_override"		"HoboBG"
		"outoffocus_bgcolor_override"	"HoboBG"
		"clientinsetx_override"			"0"
		"sheetinset_bottom"				"56"
	}

	"BackgroundHeader"
	{
		"ControlName"	"ImagePanel"
		"fieldName"		"BackgroundHeader"
		"xpos"			"0"
		"ypos"			"0"
		"zpos"			"-2"
		"wide"			"f0"
		"tall"			"56"
		"visible"		"1"
		"enabled"		"1"
		"fillcolor"		"HoboBand"
	}
	"HoboHeaderLine"
	{
		"ControlName"	"ImagePanel"
		"fieldName"		"HoboHeaderLine"
		"xpos"			"0"
		"ypos"			"55"
		"zpos"			"-1"
		"wide"			"f0"
		"tall"			"1"
		"visible"		"1"
		"enabled"		"1"
		"fillcolor"		"HoboRed"
	}
	"BackgroundFooter"
	{
		"ControlName"	"ImagePanel"
		"fieldName"		"BackgroundFooter"
		"xpos"			"0"
		"ypos"			"424"
		"zpos"			"1"
		"wide"			"f0"
		"tall"			"56"
		"visible"		"1"
		"enabled"		"1"
		"image"			""
		"fillcolor"		"HoboBand"
	}
	"FooterLine"
	{
		"ControlName"	"ImagePanel"
		"fieldName"		"FooterLine"
		"xpos"			"0"
		"ypos"			"424"
		"zpos"			"2"
		"wide"			"f0"
		"tall"			"1"
		"visible"		"1"
		"enabled"		"1"
		"image"			""
		"fillcolor"		"HoboRed"
	}

	"Sheet"
	{
		"ControlName"	"EditablePanel"
		"fieldName"		"Sheet"
		"tabxindent"	"9999"		// stock Loadout/Stats tabs pushed off screen; STATS is a button now
		"tabxdelta"		"0"
		"tabwidth"		"10"
		"tabheight"		"1"
		"transition_time" "0"
		"yoffset"		"-7"		// cancels the height of the hidden title font

		"HeaderLine"
		{
			"ControlName"	"ImagePanel"
			"fieldName"		"HeaderLine"
			"xpos"			"9999"
			"visible"		"0"
		}

		"tabskv"
		{
			"textinsetx"		"0"
			"font"				"HoboS"
			"selectedcolor"		"HoboWhite"
			"unselectedcolor"	"HoboDim"
			"defaultBgColor_override"	"HoboClear"
			"paintbackground"	"0"
			"activeborder_override"	"NoBorder"
			"normalborder_override" "NoBorder"
		}
	}

	// BACK (ESC) - artwork from the PSD, white, turns red on hover
	"BackButton"
	{
		"ControlName"	"CExImageButton"
		"fieldName"		"BackButton"
		"xpos"			"55"
		"ypos"			"444"
		"zpos"			"20"
		"wide"			"132"
		"tall"			"16"
		"visible"		"1"
		"enabled"		"1"
		"labelText"		""
		"paintbackground"	"0"
		"paintborder"	"0"
		"Command"		"back"
		"sound_depressed"	"UI/buttonclick.wav"
		"sound_released"	"UI/buttonclickrelease.wav"
		"image_default"	"replay/thumbnails/hobohud/back_esc"
		"image_armed"	"replay/thumbnails/hobohud/back_esc"
		"image_selected"	"replay/thumbnails/hobohud/back_esc"
		"image_drawcolor"		"255 255 255 255"
		"image_armedcolor"		"216 64 64 255"
		"image_depressedcolor"	"216 64 64 255"

		"SubImage"
		{
			"ControlName"	"ImagePanel"
			"fieldName"		"SubImage"
			"xpos"			"0"
			"ypos"			"0"
			"zpos"			"1"
			"wide"			"132"
			"tall"			"16"
			"visible"		"1"
			"enabled"		"1"
			"scaleImage"	"1"
			"mouseinputenabled"	"0"
			"keyboardinputenabled"	"0"
			"image"			"replay/thumbnails/hobohud/back_esc"
		}
	}


	"NotificationsPresentPanel"
	{
		"ControlName"	"CNotificationsPresentPanel"
		"fieldName"		"NotificationsPresentPanel"
		"xpos"			"r200"
		"ypos"			"60"
		"zpos"			"10000"
		"wide"			"190"
		"tall"			"50"
		"visible"		"0"
		"enabled"		"1"
	}
}
