// hoboHUD - in-game chat (generated). Font: ChatFont in resource/chatscheme.res (Cute Pixel)
#base "../../../../cfg/hobohud/chat_size.txt"
#base "hobo_opt/chat_size.res"

"Resource/UI/BaseChat.res"
{
	"HudChat"
	{
		"ControlName"		"EditablePanel"
		"fieldName"		"HudChat"
		"visible"		"1"
		"enabled"		"1"
		"xpos"		"10"
		"PaintBackgroundType"		"0"
		"bgcolor_override"		"54 50 45 200"
	}
	"ChatInputLine"
	{
		"ControlName"		"EditablePanel"
		"fieldName"		"ChatInputLine"
		"visible"		"1"
		"enabled"		"1"
		"xpos"		"10"
		"ypos"		"386"
		"tall"		"2"
		"PaintBackgroundType"		"0"
	}
	"ChatFiltersButton"
	{
		"ControlName"		"Button"
		"fieldName"		"ChatFiltersButton"
		"ypos"		"2"
		"wide"		"36"
		"tall"		"10"
		"autoResize"		"1"
		"pinCorner"		"0"
		"visible"		"1"
		"enabled"		"1"
		"tabPosition"		"0"
		"labelText"		"#chat_filterbutton"
		"textAlignment"		"center"
		"dulltext"		"0"
		"brighttext"		"0"
		"Default"		"0"
	}
	"HudChatHistory"
	{
		"ControlName"		"RichText"
		"fieldName"		"HudChatHistory"
		"xpos"		"6"
		"ypos"		"13"
		"wrap"		"1"
		"autoResize"		"1"
		"pinCorner"		"1"
		"visible"		"1"
		"enabled"		"1"
		"labelText"		""
		"textAlignment"		"south-west"
		"font"		"ChatFont"
		"maxchars"		"-1"
	}
}
