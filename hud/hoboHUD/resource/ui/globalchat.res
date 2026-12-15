// hoboHUD - party chat (opened with CHAT). Kept close to stock on purpose: some of the
// earlier changes stopped sent messages from showing in the log. Only size, position and
// frame are changed here; the rest comes back once chat is confirmed working.
#base "hobo_base/globalchat.res"

"Resource/UI/GlobalChat.res"
{
	"partychat"
	{
		"xpos"					"11"
		"tall"					"160"
		"expanded_height"		"160"
		"border"				"HoboRedBorder"
		"paintbackground"		"1"
		"PaintBackgroundType"	"0"
		"bgcolor_override"		"40 37 33 255"	// a shade darker than the menu (54 50 45)
		// messages in Cute Pixel, same size as the in-game chat
		"log_font_small"		"HoboChat"
		"log_font_medium"		"HoboChat"
		"log_font_large"		"HoboChat"
	}

	// The game paints the log black itself (and re-sets the colour whenever the box resizes), but
	// it never switches painting back on: turning it off here leaves the dark theme colour behind it.
	"chatlog"
	{
		"paintbackground"	"0"
	}

	// The game turns the entry into a pop-up while you type, so its position counts from
	// the top-left of the screen, not the chat box. These values put it on the box's input bar.
	"chatentry"
	{
		"xpos"			"13"
		"ypos"			"rs1+30"	// the cursor is drawn from the field's top, so the field sits low:
		"wide"			"195"
		"tall"			"12"		// this centres the cursor in the 20-tall strip (measured from a screenshot)
		"bgcolor_override"	"0 0 0 0"		// see-through: the typing strip (EntryShadow) shows behind
		"fgcolor_override"	"HoboWhite"
		"font"				"HoboChat"
	}

	// the typing strip along the bottom of the box: the menu's own colour (a little lighter than the
	// chat) with a red line on top, so you can see where to type
	"EntryShadow"
	{
		"ypos"				"rs1"
		"tall"				"20"		// stock 15: taller so the cursor has room above and below
		"bgcolor_override"	"54 50 45 255"
		"paintbackground"	"1"
		"border"			"HoboRedTopLine"
	}
}
