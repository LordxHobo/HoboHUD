// hoboHUD - "New item acquired!" screen
#base "../hobo_base/econ/itempickuppanel.res"

"Resource/UI/ItemPickupPanel.res"
{
	"item_pickup"
	{
		"bgcolor_override"				"HoboBG"
		"infocus_bgcolor_override"		"HoboBG"
		"outoffocus_bgcolor_override"	"HoboBG"
	}

	"ItemsFoundLabel"
	{
		"font"				"HoboXL"
		"ypos"				"40"
		"tall"				"30"
		"fgcolor_override"	"HoboWhite"
	}
	"SelectedItemFoundMethodLabel"
	{
		"font"				"HoboL"
		"ypos"				"76"
		"tall"				"26"
	}
	"ItemCountLabel"
	{
		"font"				"HoboS"
		"fgcolor_override"	"HoboWhite"
	}
	"SelectedItemNumberLabel"
	{
		"font"				"HoboXL"
		"fgcolor_override"	"HoboWhite"
	}

	"NextButton"		{ "font" "HoboM" }
	"PrevButton"		{ "font" "HoboM" "labelText" "    VIEW\n< PREV" }	// stock text with VIEW moved over PREV ("< " = 4 spaces in hoboHUD's Daydream)
	"CloseButton"		{ "font" "HoboL" }
	"OpenLoadoutButton"	{ "font" "HoboL" }
	"DiscardButton"		{ "font" "HoboL" }

	"DiscardedLabel"
	{
		"font"				"HoboXL"
		"fgcolor_override"	"HoboRed"
		"bgcolor_override"	"HoboBG"
	}
}
