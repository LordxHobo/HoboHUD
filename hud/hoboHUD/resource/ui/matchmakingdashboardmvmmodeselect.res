// hoboHUD - Find a Game side panel: starts below the X (the game only slides FIND GAME away)
#base "hobo_base/matchmakingdashboardmvmmodeselect.res"

"Resource/UI/MatchMakingDashboardCasualCriteria.res"
{
	"MVMModeSelect"
	{
		"ypos"			"45"
		"tall"			"f105"
	}
	// the panel ends at the footer (375 tall): stock cards need 405. Mann Up 25 shorter (its picture is
	// cut at the bottom, the button and text stay), the community card moves up to end at 370
	"MannUpGroupBox"
	{
		"tall"			"190"
	}
	"PracticeGroupBox"
	{
		"ypos"			"250"
		"tall"			"120"
	}
}
