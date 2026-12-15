// hoboHUD - party invite pop-up
#base "hobo_base/invitenotification.res"

"Resource/UI/ChatPopup.res"
{
	"InviteNotification"
	{
		"wide"		"f0"
		"tall"		"87"
		"border"		"NoBorder"
		"paintborder"		"0"
		"paintbackground"		"0"
		"bgcolor_override"		"0 0 0 0"
	}
	"HoboInviteBox"
	{
		"ControlName"		"EditablePanel"
		"fieldName"		"HoboInviteBox"
		"xpos"		"c-100"
		"ypos"		"47"
		"zpos"		"-1"
		"wide"		"200"
		"tall"		"35"
		"visible"		"1"
		"enabled"		"1"
		"mouseinputenabled"		"0"
		"border"		"HoboRedBorder"
		"paintborder"		"1"
		"paintbackground"		"1"
		"PaintBackgroundType"		"0"
		"bgcolor_override"		"54 50 45 245"
	}
	"avatar"
	{
		"xpos"		"c-95"
		"ypos"		"52"
	}
	"Text"
	{
		"xpos"		"c-65"
		"ypos"		"47"
		"wide"		"135"
		"if_incoming"
		{
			"xpos"		"c-70"
			"wide"		"165"
		}
		"fgcolor_override"		"HoboWhite"
		"fonts"
		{
			"1"
			{
				"font"		"HoboBodyL"
			}
			"2"
			{
				"font"		"HoboBody"
			}
			"3"
			{
				"font"		"HoboBody"
			}
			"4"
			{
				"font"		"HoboBodyS"
			}
		}
		"colors"
		{
			"1"		"HoboRed"
			"2"		"HoboWhite"
		}
	}
	"Spinner"
	{
		"xpos"		"c75"
		"ypos"		"54"
		"fgcolor_override"		"HoboRed"
	}
	"AcceptButton"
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
		"defaultBgColor_override"		"HoboRed"
		"armedBgColor_override"		"HoboRedHover"
		"depressedBgColor_override"		"HoboRedHover"
		"selectedBgColor_override"		"HoboRed"
		"xpos"		"c-50"
		"ypos"		"62"
	}
	"DeclineButton"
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
		"xpos"		"c10"
		"ypos"		"62"
		"if_incoming"
		{
			"xpos"		"c35"
		}
	}
}
