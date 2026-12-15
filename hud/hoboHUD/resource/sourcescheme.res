//=========================================================================
// hoboHUD - engine dialogs (Options, server browser, Create Server, ...)
// sourceschemebase.res is the engine's own base file; hobo_base/sourcescheme_tf.res
// is TF2's stock sourcescheme. Everything below overrides them.
//=========================================================================
#base "hobo_base/sourcescheme_tf.res"
#base "sourceschemebase.res"

Scheme
{
	Colors
	{
		"HoboBG"			"54 50 45 255"
		"HoboBGFaded"		"54 50 45 235"
		"HoboBand"			"62 57 52 255"
		"HoboBandLight"		"78 72 66 255"
		"HoboDark"			"40 37 33 255"
		"HoboRed"			"216 64 64 255"
		"HoboRedHover"		"232 98 98 255"
		"HoboWhite"			"255 255 255 255"
		"HoboText"			"235 232 228 255"
		"HoboDim"			"150 145 140 255"
		"HoboDimmer"		"104 100 97 255"
		"HoboClear"			"0 0 0 0"

		// stock colour names the engine dialogs fall back on
		"ControlBG"			"62 57 52 255"
		"ControlDarkBG"		"40 37 33 255"
		"WindowBG"			"40 37 33 255"
		"SelectionBG"		"216 64 64 255"
		"SelectionBG2"		"120 52 50 255"
		"ListBG"			"40 37 33 255"
		"TFOrangeBright"	"216 64 64 255"
	}

	BaseSettings
	{
		Border.Bright					"HoboBandLight"
		Border.Dark						"HoboBandLight"
		Border.Selection				"HoboRed"

		Button.TextColor				"HoboWhite"
		Button.BgColor					"HoboBand"
		Button.ArmedTextColor			"HoboWhite"
		Button.ArmedBgColor				"HoboRed"
		Button.DepressedTextColor		"HoboWhite"
		Button.DepressedBgColor			"HoboRedHover"
		Button.FocusBorderColor			"HoboClear"

		CheckButton.TextColor			"HoboText"
		CheckButton.SelectedTextColor	"HoboWhite"
		CheckButton.BgColor				"HoboDark"
		CheckButton.HighlightFgColor	"HoboWhite"
		CheckButton.ArmedBgColor		"HoboClear"
		CheckButton.DepressedBgColor	"HoboClear"
		CheckButton.Border1				"HoboBandLight"
		CheckButton.Border2				"HoboBandLight"
		CheckButton.Check				"HoboRed"
		CheckButton.DisabledBgColor		"HoboDark"

		ToggleButton.SelectedTextColor	"HoboWhite"

		ComboBoxButton.ArrowColor		"HoboDim"
		ComboBoxButton.ArmedArrowColor	"HoboRed"
		ComboBoxButton.BgColor			"HoboClear"
		ComboBoxButton.DisabledBgColor	"HoboClear"

		RadioButton.TextColor			"HoboText"
		RadioButton.SelectedTextColor	"HoboWhite"
		RadioButton.ArmedTextColor		"HoboRed"

		Frame.BgColor					"HoboBG"
		Frame.OutOfFocusBgColor			"HoboBGFaded"
		Frame.FocusTransitionEffectTime	"0"
		Frame.TransitionEffectTime		"0"
		FrameGrip.Color1				"HoboRed"
		FrameGrip.Color2				"HoboBG"
		FrameTitleButton.FgColor		"HoboWhite"
		FrameTitleButton.BgColor		"HoboClear"
		FrameTitleButton.DisabledFgColor	"HoboDim"
		FrameTitleButton.DisabledBgColor	"HoboClear"
		FrameSystemButton.FgColor		"HoboClear"
		FrameSystemButton.BgColor		"HoboClear"
		FrameTitleBar.Font				"HoboTitle"
		FrameTitleBar.TextColor			"HoboWhite"
		FrameTitleBar.BgColor			"HoboClear"
		FrameTitleBar.DisabledTextColor	"HoboDim"
		FrameTitleBar.DisabledBgColor	"HoboClear"

		Label.TextDullColor				"HoboDim"
		Label.TextColor					"HoboText"
		Label.TextBrightColor			"HoboWhite"
		Label.SelectedTextColor			"HoboWhite"
		Label.BgColor					"HoboClear"
		Label.DisabledFgColor1			"HoboDimmer"
		Label.DisabledFgColor2			"HoboClear"

		ListPanel.TextColor					"HoboText"
		ListPanel.BgColor					"HoboDark"
		ListPanel.SelectedTextColor			"HoboWhite"
		ListPanel.SelectedBgColor			"HoboRed"
		ListPanel.SelectedOutOfFocusBgColor	"SelectionBG2"
		ListPanel.EmptyListInfoTextColor	"HoboDim"

		Menu.FgColor			"HoboText"
		Menu.BgColor			"HoboDark"
		Menu.ArmedFgColor		"HoboWhite"
		Menu.ArmedBgColor		"HoboRed"
		Menu.DividerColor		"HoboBandLight"

		Panel.FgColor			"HoboRed"
		Panel.BgColor			"HoboBG"

		ProgressBar.FgColor		"HoboRed"
		ProgressBar.BgColor		"HoboDark"

		PropertySheet.TextColor				"HoboDim"
		PropertySheet.SelectedTextColor		"HoboWhite"
		PropertySheet.TransitionEffectTime	"0"

		RichText.TextColor				"HoboText"
		RichText.BgColor				"HoboDark"
		RichText.SelectedTextColor		"HoboWhite"
		RichText.SelectedBgColor		"HoboRed"

		ScrollBarButton.FgColor				"HoboWhite"
		ScrollBarButton.BgColor				"HoboBand"
		ScrollBarButton.ArmedFgColor		"HoboWhite"
		ScrollBarButton.ArmedBgColor		"HoboRed"
		ScrollBarButton.DepressedFgColor	"HoboWhite"
		ScrollBarButton.DepressedBgColor	"HoboRedHover"
		ScrollBarSlider.BgColor				"HoboDark"
		ScrollBarSlider.FgColor				"HoboRed"

		Slider.NobColor				"HoboRed"
		Slider.TextColor			"HoboText"
		Slider.TrackColor			"HoboDark"
		Slider.DisabledTextColor1	"HoboDimmer"
		Slider.DisabledTextColor2	"HoboClear"

		TextEntry.TextColor			"HoboWhite"
		TextEntry.BgColor			"HoboDark"
		TextEntry.CursorColor		"HoboRed"
		TextEntry.DisabledTextColor	"HoboDim"
		TextEntry.DisabledBgColor	"HoboBand"
		TextEntry.SelectedTextColor	"HoboWhite"
		TextEntry.SelectedBgColor	"HoboRed"
		TextEntry.OutOfFocusSelectedBgColor	"SelectionBG2"
		TextEntry.FocusEdgeColor	"HoboRed"

		TreeView.BgColor			"HoboDark"
		WizardSubPanel.BgColor		"HoboBG"
	}

	Fonts
	{
		// Window titles in Daydream (Daydream.ttf in hoboHUD/resource/fonts/).
		// Body text stays in the stock font so server names and settings stay readable.
		"HoboTitle"
		{
			"1"
			{
				"name"		"Daydream"
				"tall"		"20"
				"weight"	"0"
				"antialias"	"1"
				"yres"		"480 899"
			}
			"2"
			{
				"name"		"Daydream"
				"tall"		"28"
				"weight"	"0"
				"antialias"	"1"
				"yres"		"900 1199"
			}
			"3"
			{
				"name"		"Daydream"
				"tall"		"36"
				"weight"	"0"
				"antialias"	"1"
				"yres"		"1200 10000"
			}
		}
	}

	Borders
	{
		// Window frame: 3px #d84040
		FrameBorder
		{
			"inset" "0 0 0 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } "3" { "color" "HoboRed" "offset" "0 0" } }
		}

		// Flat 1px edges for everything else
		RaisedBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
		}
		InsetBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
		}
		DepressedBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } }
		}

		// Buttons: flat, no outline (the background colour does the work)
		ButtonBorder
		{
			"inset" "0 0 0 0"
		}
		ButtonDepressedBorder
		{
			"inset" "0 0 0 0"
		}
		ButtonKeyFocusBorder
		{
			"inset" "0 0 0 0"
		}

		ComboBoxBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
		}
		BrowserBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
		}
		MenuBorder
		{
			"inset" "1 1 1 1"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } }
		}
		ToolTipBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboRed" "offset" "0 0" } }
		}

		// Tabs: inactive tabs are plain, the active tab gets a red underline
		PropertySheetBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
		}
		TabBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
		}
		TabActiveBorder
		{
			"inset" "0 0 1 0"
			Left	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboRed" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboRed" "offset" "0 0" } "2" { "color" "HoboRed" "offset" "0 0" } }
		}

		CheckBorder
		{
			"inset" "0 0 1 1"
			Left	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Right	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Top		{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
			Bottom	{ "1" { "color" "HoboBandLight" "offset" "0 0" } }
		}

		ScrollBarButtonBorder
		{
			"inset" "0 0 0 0"
		}
		ScrollBarButtonDepressedBorder
		{
			"inset" "0 0 0 0"
		}

		TitleButtonBorder
		{
			"inset" "0 0 0 0"
		}
		TitleButtonDepressedBorder
		{
			"inset" "0 0 0 0"
		}
		TitleButtonDisabledBorder
		{
			"inset" "0 0 0 0"
		}
	}

	CustomFontFiles
	{
		"50"
		{
			"font"	"resource/fonts/Daydream.ttf"
			"name"	"Daydream"
		}
	}
}
