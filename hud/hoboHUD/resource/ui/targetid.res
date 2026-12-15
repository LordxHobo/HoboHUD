// hoboHUD - name pop-ups (target ID, Healer / Healing): dark panel with a team-coloured frame
#base "hobo_base/targetid.res"

"Resource/UI/TargetID.res"
{
	"TargetIDBG"
	{
		"src_corner_height"		"8"
		"src_corner_width"		"8"
		"draw_corner_width"		"3"
		"draw_corner_height"		"3"
		"image"		"replay/thumbnails/hobohud/panel_neutral"
		"teambg_1"		"replay/thumbnails/hobohud/panel_neutral"
		"teambg_2"		"replay/thumbnails/hobohud/panel_red"
		"teambg_2_lodef"		"replay/thumbnails/hobohud/panel_red"
		"teambg_3"		"replay/thumbnails/hobohud/panel_blu"
		"teambg_3_lodef"		"replay/thumbnails/hobohud/panel_blu"
	}
	"TargetIDBG_Spec_Blue"
	{
		"src_corner_height"		"8"
		"src_corner_width"		"8"
		"draw_corner_width"		"3"
		"draw_corner_height"		"3"
		"image"		"replay/thumbnails/hobohud/panel_blu"
		"image_lodef"		"replay/thumbnails/hobohud/panel_blu"
	}
	"TargetIDBG_Spec_Red"
	{
		"src_corner_height"		"8"
		"src_corner_width"		"8"
		"draw_corner_width"		"3"
		"draw_corner_height"		"3"
		"image"		"replay/thumbnails/hobohud/panel_red"
		"image_lodef"		"replay/thumbnails/hobohud/panel_red"
	}
	"TargetNameLabel"
	{
		"font"		"HoboBody"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
		"font_minmode"		"HoboBody"
	}
	"TargetDataLabel"
	{
		"font"		"HoboBodyS"
		"fgcolor"		"HoboWhite"
		"fgcolor_override"		"HoboWhite"
		"font_minmode"		"HoboBodyS"
	}
}
