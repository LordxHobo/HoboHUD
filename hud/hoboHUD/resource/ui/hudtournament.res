// hoboHUD - ready-up countdown (MvM / tournament): hoboHUD panel and font
#base "hobo_base/hudtournament.res"

"Resource/UI/HudTournament.res"
{
	"CountdownBG"
	{
		"src_corner_height"		"8"
		"src_corner_width"		"8"
		"draw_corner_width"		"3"
		"draw_corner_height"		"3"
		"image"		"replay/thumbnails/hobohud/panel_neutral"
		"zpos"		"4"
	}
	"CountdownLabel"
	{
		"font"		"HoboXL"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
		"textAlignment"		"center"
		"zpos"		"5"
		"if_competitive"
		{
			"font"		"HoboXL"
			"fgcolor"		"HoboWhite"
		}
	}
	"CountdownLabelShadow"
	{
		"visible"		"0"
		"wide"		"0"
		"tall"		"0"
		"if_competitive"
		{
			"visible"		"0"
		}
		"if_readymode"
		{
			"visible"		"0"
		}
	}
}
