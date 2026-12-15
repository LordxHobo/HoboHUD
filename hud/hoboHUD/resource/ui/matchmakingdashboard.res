// hoboHUD - top bar (chat, party, find game, quit). Shown on every menu screen.
#base "hobo_base/matchmakingdashboard.res"

"Resource/UI/MatchMakingDashboard.res"
{
	"MMDashboard"
	{
		"ypos"				"0"
		"tall"				"45"
		"expanded_height"	"45"
	}

	"TopBar"
	{
		"tall"			"45"

		"Gradient"		{ "visible" "0" }
		"BGPanel"		{ "visible" "0" }
		"OuterShadow"	{ "visible" "0" }

		"ToggleChatButton"
		{
			"xpos"			"11"
			"ypos"			"7"
			"wide"			"70"
			"tall"			"24"
			"font"			"HoboXL"
			"labeltext"		"chat"
			"textAlignment"	"west"
			"textinsetx"	"0"
			"paintbackground"	"0"
			"defaultFgColor_override"	"HoboWhite"
			"armedFgColor_override"		"HoboRed"
			"depressedFgColor_override"	"HoboRed"
			"selectedFgColor_override"	"HoboWhite"
			"disabledFgColor1_override"	"HoboWhite"
			"disabledFgColor2_override"	"HoboClear"
			"fgcolor_override"			"HoboWhite"
			"fgcolor"					"HoboWhite"
			"SubImage"		{ "visible" "0" "image" "" }
		}

		// Party box: 3px red frame around the six avatars (hidden: set visible 1 to bring it back)
		"HoboPartyBox"
		{
			"ControlName"	"EditablePanel"
			"fieldName"		"HoboPartyBox"
			"xpos"			"c-74"
			"ypos"			"15"
			"zpos"			"90"
			"wide"			"148"
			"tall"			"25"
			"visible"		"0"	// off for now: the user is trying the party slots without the frame
			"mouseinputenabled"	"0"
			"paintbackground"	"0"
			"border"		"HoboRedBorder"
		}
		"PartySlot0"	{ "xpos" "c-73" "ypos" "16" "wide" "23" "tall" "23" }
		"PartySlot1"	{ "xpos" "c-48" "ypos" "16" "wide" "23" "tall" "23" }
		"PartySlot2"	{ "xpos" "c-24" "ypos" "16" "wide" "23" "tall" "23" }
		"PartySlot3"	{ "xpos" "c1"   "ypos" "16" "wide" "23" "tall" "23" }
		"PartySlot4"	{ "xpos" "c25"  "ypos" "16" "wide" "23" "tall" "23" }
		"PartySlot5"	{ "xpos" "c50"  "ypos" "16" "wide" "23" "tall" "23" }

		// The game forces this button's y position to 0 (it slides it away when the
		// Find a Game panel opens), so the button is made tall enough to centre its text
		// where the PSD has it. Its red frame is an image border (HoboFindGameBorder) with transparent space above
		// and below, so the frame sits where the PSD has it and slides away with the button.
		// The game also places it directly left of the X.
		"FindAGameButton"
		{
			"ypos"			"0"
			"wide"			"144"
			"wide"			"144" [!$POSIX]
			"wide"			"144" [$POSIX]
			"tall"			"58"
			"font"			"HoboXL"
			"labeltext"		"find game"
			"textAlignment"	"center"
			"textinsetx"	"0"
			"textinsety"	"0"
			"roundedcorners"	"0"
			"paintbackground"	"0"
			"paintborder"	"0"
			"border_default"	"NoBorder"
			"border_armed"		"NoBorder"
			"image_default"		"replay/thumbnails/hobohud/findgame_box"
			"image_armed"		"replay/thumbnails/hobohud/findgame_box"
			"image_selected"	"replay/thumbnails/hobohud/findgame_box"
			"image_drawcolor"	"255 255 255 255"
			"image_armedcolor"	"255 255 255 255"
			"defaultBgColor_override"	"HoboClear"
			"armedBgColor_override"		"HoboClear"
			"defaultFgColor_override"	"HoboWhite"
			"armedFgColor_override"		"HoboRed"
			"depressedFgColor_override"	"HoboRed"
			"selectedFgColor_override"	"HoboWhite"
			"disabledFgColor1_override"	"HoboWhite"
			"disabledFgColor2_override"	"HoboClear"
			"fgcolor_override"			"HoboWhite"
			"fgcolor"					"HoboWhite"
			// red frame, drawn as the button's own image so it shows straight away
			"SubImage"
			{
				"ControlName"	"ImagePanel"
				"fieldName"		"SubImage"
				"xpos"			"0"
				"ypos"			"0"
				"zpos"			"1"
				"wide"			"144"
				"tall"			"58"
				"visible"		"1"
				"enabled"		"1"
				"scaleImage"	"1"
				"mouseinputenabled"	"0"
				"image"			"replay/thumbnails/hobohud/findgame_box"
				"drawcolor_override"	"255 255 255 255"
			}
		}

		// Shown instead of Find Game while you're on a server
		"ResumeButton"
		{
			"xpos"			"c202"
			"ypos"			"17"
			"wide"			"146"
			"wide"			"146" [!$POSIX]
			"wide"			"146" [$POSIX]
			"tall"			"24"
			"font"			"HoboXL"
			"labeltext"		"resume"
			"textAlignment"	"center"
			"textinsetx"	"0"
			"textinsety"	"0"
			"roundedcorners"	"0"
			"paintbackground"	"0"
			"paintborder"	"1"
			"border_default"	"HoboRedBorder"
			"border_armed"		"HoboRedBorder"
			"defaultFgColor_override"	"HoboWhite"
			"armedFgColor_override"		"HoboRed"
			"depressedFgColor_override"	"HoboRed"
			"selectedFgColor_override"	"HoboWhite"
			"disabledFgColor1_override"	"HoboWhite"
			"disabledFgColor2_override"	"HoboClear"
			"fgcolor_override"			"HoboWhite"
			"fgcolor"					"HoboWhite"
			"SubImage"		{ "visible" "0" "image" "" }
		}

		// Red X: quits the game from the menus
		"QuitButton"
		{
			"xpos"			"rs1-11"
			"ypos"			"17"
			"wide"			"26"
			"tall"			"24"
			"font"			"HoboXL"
			"labeltext"		"x"
			"fgcolor"		"HoboWhite"
			"textAlignment"	"center"
			"textinsetx"	"0"
			"paintbackground"	"1"
			"defaultBgColor_override"	"HoboRed"
			"armedBgColor_override"		"HoboRedHover"
			"depressedBgColor_override"	"HoboRedHover"
			"defaultFgColor_override"	"HoboWhite"
			"armedFgColor_override"		"HoboWhite"
			"depressedFgColor_override"	"HoboWhite"
			"SubImage"		{ "visible" "0" "image" "" }
		}

		// Same red X while on a server: disconnects
		"DisconnectButton"
		{
			"xpos"			"rs1-11"
			"ypos"			"17"
			"wide"			"26"
			"wide"			"26" [!$POSIX]
			"wide"			"26" [$POSIX]
			"tall"			"24"
			"font"			"HoboXL"
			"labeltext"		"x"
			"fgcolor"		"HoboWhite"
			"textAlignment"	"center"
			"textinsetx"	"0"
			"textinsety"	"0"
			"paintbackground"	"1"
			"defaultBgColor_override"	"HoboRed"
			"armedBgColor_override"		"HoboRedHover"
			"depressedBgColor_override"	"HoboRedHover"
			"defaultFgColor_override"	"HoboWhite"
			"armedFgColor_override"		"HoboWhite"
			"depressedFgColor_override"	"HoboWhite"
			"SubImage"		{ "visible" "0" "image" "" }
		}
	}
}
