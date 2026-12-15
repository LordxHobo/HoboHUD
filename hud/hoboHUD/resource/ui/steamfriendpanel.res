// hoboHUD - one entry in the main menu friends list
#base "hobo_base/steamfriendpanel.res"

"Resource/UI/SteamFriendPanel.res"
{
	"InteractButton"
	{
		"defaultBgColor_override"	"HoboClear"
		"armedBgColor_override"		"255 255 255 12"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
	}

	"NameLabel"
	{
		"xpos"			"rs1"
		"ypos"			"1"
		"wide"			"f21"
		"tall"			"8"
		"font"			"HoboS"
		"fgcolor_override"	"HoboWhite"
	}

	"StatusLabel"
	{
		"xpos"			"rs1"
		"ypos"			"9"
		"wide"			"f21"
		"tall"			"8"
		"font"			"HoboXS"
		"fgcolor_override"	"HoboRed"
	}
}
