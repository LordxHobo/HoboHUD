// hoboHUD - spectating / dead: no top bar (the round timer stays visible), no map name
#base "hobo_base/spectator.res"

"Resource/UI/Spectator.res"
{
	"topbar"
	{
		"visible"		"0"
		"tall"		"0"
	}
	"MapLabel"
	{
		"visible"		"0"
		"wide"		"0"
		"tall"		"0"
		"tall_hidef"		"0"
		"xpos"		"9999"
	}
	"ReinforcementsLabel"
	{
		"font"		"HoboMini"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
		"ypos"		"58"
		"ypos_hidef"		"58"
		"ypos_lodef"		"58"
		"tall"		"18"
	}
	"ClassOrTeamLabel"
	{
		"font"		"HoboBody"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
		"ypos"		"77"
		"ypos_hidef"		"77"
		"ypos_lodef"		"77"
		"xpos"		"c-85"
		"xpos_hidef"		"c-85"
		"xpos_lodef"		"c-85"
		"wide"		"170"
		"wide_hidef"		"170"
		"wide_lodef"		"170"
		"tall"		"15"
	}
}
