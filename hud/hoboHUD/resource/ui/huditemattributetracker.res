// hoboHUD - contract tracker ("Contract inactive"): dark band with a thin red frame
#base "hobo_base/huditemattributetracker.res"

"Resource/UI/HudAchievementTrackerItem.res"
{
	"QuestsStatusContainer"
	{
		"border"		"HoboThinRedBorder"
		"paintborder"		"1"
		"paintbackground"		"1"
		"PaintBackgroundType"		"0"
		"bgcolor_override"		"54 50 45 225"
		"wide"		"140"
		"Header"
		{
			"font"		"HoboCard"
			"fgcolor_override"		"HoboWhite"
		}
		"CallToAction"
		{
			"font"		"HoboBodyS"
			"fgcolor_override"		"HoboWhite"
		}
	}
}
