// hoboHUD - one entry in the alerts list (and in-game notification toasts)
#base "../hobo_base/econ/notificationtoastcontrol.res"

"Resource/UI/NotificationToastControl.res"
{
	"NotificationToastControl"
	{
		"wide"			"186"
		"border"		"NoBorder"
		"if_high_priority"
		{
			"border"		"HoboThinRedBorder"
		}
		"paintbackground"		"1"
		"PaintBackgroundType"	"0"
		"bgcolor_override"			"HoboBand"
		"defaultbgcolor_override"	"HoboBand"
	}

	"DeleteButton"
	{
		"paintbackground"	"1"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
		"defaultBgColor_override"	"HoboBG"
		"armedBgColor_override"		"HoboRed"
		"depressedBgColor_override"	"HoboRedHover"
		"image_drawcolor"	"255 255 255 255"
		"image_armedcolor"	"255 255 255 255"
	}
	"TriggerButton"
	{
		"paintbackground"	"1"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
		"defaultBgColor_override"	"HoboBG"
		"armedBgColor_override"		"HoboRed"
		"depressedBgColor_override"	"HoboRedHover"
		"image_drawcolor"	"255 255 255 255"
		"image_armedcolor"	"255 255 255 255"
	}
	"AcceptButton"
	{
		"paintbackground"	"1"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
		"defaultBgColor_override"	"HoboBG"
		"armedBgColor_override"		"HoboRed"
		"depressedBgColor_override"	"HoboRedHover"
		"image_drawcolor"	"255 255 255 255"
		"image_armedcolor"	"255 255 255 255"
	}
	"DeclineButton"
	{
		"paintbackground"	"1"
		"border_default"	"NoBorder"
		"border_armed"		"NoBorder"
		"defaultBgColor_override"	"HoboBG"
		"armedBgColor_override"		"HoboRed"
		"depressedBgColor_override"	"HoboRedHover"
		"image_drawcolor"	"255 255 255 255"
		"image_armedcolor"	"255 255 255 255"
	}
}
