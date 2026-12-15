// hoboHUD - stock in-game menu buttons, plus the friends list entry at the end.
"GameMenu" [$WIN32]
{
	"VRModeButton"
	{
		"label" "#MMenu_VRMode_Activate"
		"command" "engine vr_toggle"
		"subimage" "glyph_vr"
		"OnlyWhenVREnabled" "1"
	}

	// These buttons are only shown while in-game
	// and also are positioned by the .res file
	"CallVoteButton"
	{
		"label"			""
		"command"		"callvote"
		"OnlyInGame"	"1"
		"subimage" "replay/thumbnails/hobohud/icon_vote"
		"tooltip" "#MMenu_CallVote"
	}
	"MutePlayersButton"
	{
		"label"			""
		"command"		"OpenMutePlayerDialog"
		"OnlyInGame"	"1"
		"subimage" "replay/thumbnails/hobohud/icon_mute"
		"tooltip" "#MMenu_MutePlayers"
	}
	"RequestCoachButton"
	{
		"label"			""
		"command"		"engine cl_coach_find_coach"
		"OnlyInGame"	"1"
		"subimage" "replay/thumbnails/hobohud/icon_coach"
		"tooltip" "#MMenu_RequestCoach"
	}
	"ReportPlayerButton"
	{
		"label"			""
		"command"		"OpenReportPlayerDialog"
		"OnlyInGame"	"1"
		"subimage"		"replay/thumbnails/hobohud/icon_report"
		"tooltip"		"#MMenu_ReportPlayer"
	}
	// hoboHUD: the menu's buttons (Create / Servers / Inventory / Store / Quit) come in two sets, each in its
	// own see-through panel; listing the panels here shows one set at the menu and the other in a match
	// the day / night video background: only at the menu (in a match the escape menu shows the game)
	"HoboVideoBG"	{ "label" "" "command" "engine echo" "OnlyAtMenu" "1" }
	"HoboMenuButtons"	{ "label" "" "command" "engine echo" "OnlyAtMenu" "1" }
	"HoboMatchButtons"	{ "label" "" "command" "engine echo" "OnlyInGame" "1" }
	// hoboHUD: not a button. Listing the friends list here with OnlyAtMenu makes the
	// game hide it while you're in a server (it has no button inside, so nothing else changes).
	"FriendsContainer"
	{
		"label"			""
		"command"		"engine echo"
		"OnlyAtMenu"	"1"
	}
}
