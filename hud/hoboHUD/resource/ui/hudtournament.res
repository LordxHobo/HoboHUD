// hoboHUD - ready-up countdown and MvM ready hint: hoboHUD panel and fonts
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
		"if_mvm"
		{
			"xpos"		"c-20"
			"ypos"		"r55"
		}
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
		"if_mvm"
		{
			"xpos"		"c-20"
			"ypos"		"r55"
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
	"TournamentInstructionsLabel"
	{
		"if_mvm"
		{
			"font"		"HoboBody"
			"fgcolor"		"HoboWhite"
			"xpos"		"c-95"
			"ypos"		"105"
		}
	}
	"TournamentInstructionsLabelShadow"
	{
		"if_mvm"
		{
			"visible"		"0"
		}
	}
	"TournamentReadyHintIcon"
	{
		"if_mvm"
		{
			"xpos"		"c-84"
			"ypos"		"101"
		}
	}
}
