// hoboHUD - KOTH: blue and red timer boxes side by side
#base "hobo_base/hudobjectivekothtimepanel.res"

"Resource/UI/HudObjectiveKothTimePanel.res"
{
	"BlueTimer"
	{
		"xpos"		"15"
		"ypos"		"0"
		"wide"		"100"
		"tall"		"60"
		"if_match"
		{
			"proportionaltoparent"		"1"
			"xpos"		"15"
			"ypos"		"0"
			"xpos_minmode"		"15"
			"ypos_minmode"		"0"
		}
		"TimePanelValue"
		{
			"font"		"HoboTimer"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
			"xpos"		"17"
			"ypos"		"18"
			"wide"		"66"
			"tall"		"26"
			"textAlignment"		"center"
			"if_match"
			{
				"font"		"HoboTimer"
				"xpos"		"17"
				"ypos"		"18"
				"wide"		"66"
				"tall"		"26"
				"font_minmode"		"HoboTimer"
				"xpos_minmode"		"17"
				"ypos_minmode"		"18"
				"wide_minmode"		"66"
			}
		}
	}
	"RedTimer"
	{
		"xpos"		"85"
		"ypos"		"0"
		"wide"		"100"
		"tall"		"60"
		"if_match"
		{
			"proportionaltoparent"		"1"
			"xpos"		"85"
			"ypos"		"0"
			"xpos_minmode"		"85"
			"ypos_minmode"		"0"
		}
		"TimePanelValue"
		{
			"font"		"HoboTimer"
			"fgcolor"		"HoboWhite"
			"fgcolor_override"		"HoboWhite"
			"xpos"		"17"
			"ypos"		"18"
			"wide"		"66"
			"tall"		"26"
			"textAlignment"		"center"
			"if_match"
			{
				"font"		"HoboTimer"
				"xpos"		"17"
				"ypos"		"18"
				"wide"		"66"
				"tall"		"26"
				"font_minmode"		"HoboTimer"
				"xpos_minmode"		"17"
				"ypos_minmode"		"18"
				"wide_minmode"		"66"
			}
		}
	}
	"ActiveTimerBG"
	{
		"visible"		"0"
		"wide"		"0"
		"tall"		"0"
		"xpos"		"9999"
	}
}
