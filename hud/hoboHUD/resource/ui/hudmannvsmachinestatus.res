// hoboHUD - MvM status: wave bar spot, server-change message
#base "hobo_base/hudmannvsmachinestatus.res"

"Resource/UI/HudMannVsMachineStatus.res"
{
	"WaveStatusPanel"
	{
		"xpos"		"c-300"
		"ypos"		"0"
	}
	"ServerChangeMessage"
	{
		"Background"
		{
			"src_corner_height"		"8"
			"src_corner_width"		"8"
			"draw_corner_width"		"3"
			"draw_corner_height"		"3"
			"image"		"replay/thumbnails/hobohud/panel_neutral"
		}
		"ServerChangeLabel"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
		}
	}
}
