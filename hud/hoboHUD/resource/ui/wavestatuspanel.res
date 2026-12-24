// hoboHUD - MvM wave bar: hoboHUD panel and fonts
#base "hobo_base/wavestatuspanel.res"

"Resource/UI/WaveStatusPanel.res"
{
	"Background"
	{
		"src_corner_height"		"8"
		"src_corner_width"		"8"
		"draw_corner_width"		"3"
		"draw_corner_height"		"3"
		"image"		"replay/thumbnails/hobohud/panel_neutral"
	}
	"WaveCountLabel"
	{
		"font"		"HoboS"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
	}
	"SupportLabel"
	{
		"font"		"HoboS"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
	}
	"SeparatorBar"
	{
		"bgcolor_override"		"HoboDim"
	}
	"ProgressBar"
	{
		"src_corner_height"		"1"
		"src_corner_width"		"1"
		"draw_corner_width"		"0"
		"draw_corner_height"		"0"
		"image"		"replay/thumbnails/hobohud/bar_accent"
	}
	"ProgressBarBG"
	{
		"src_corner_height"		"1"
		"src_corner_width"		"1"
		"draw_corner_width"		"0"
		"draw_corner_height"		"0"
		"image"		"replay/thumbnails/hobohud/bar_dim"
	}
}
