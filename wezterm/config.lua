local wezterm = require("wezterm")
local config = {}

if wezterm.config_builder then
	config = wezterm.config_builder()
end

config.initial_cols = 180
config.initial_rows = 55
config.default_prog = { "pwsh.exe", "-NoLogo" }
config.default_cursor_style = "BlinkingBlock"
-- Smooth blink; color is left to the theme (unchanged).
config.cursor_blink_rate = 600
config.cursor_blink_ease_in = "EaseOut"
config.cursor_blink_ease_out = "EaseOut"
-- Keep the block cursor full-size (don't let programs shrink it to a bar/underline).
config.force_reverse_video_cursor = true
config.automatically_reload_config = true
config.window_close_confirmation = "NeverPrompt"
config.adjust_window_size_when_changing_font_size = false
config.window_decorations = "RESIZE"
config.check_for_updates = false
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.font_size = 12.5
config.font = wezterm.font("JetBrains Mono", { weight = "Bold" })
config.enable_tab_bar = true
config.show_new_tab_button_in_tab_bar = false
config.window_padding = {
	left = 8,
	right = 8,
	top = 8,
	bottom = 8,
}
-- config.background = {
-- 	{
-- 		source = {
-- 			File = "/Users/" .. os.getenv("USER") .. "/.config/wezterm/dark-desert.jpg",
-- 		}wqa,
-- 		hsb = {
-- 			hue = 1.0,
-- 			saturation = 1.02,
-- 			brightness = 0.25,
-- 		},
-- 		-- attachment = { Parallax = 0.3 },
-- 		-- width = "100%",
-- 		-- height = "100%",
-- 	},
-- 	{
-- 		source = {
-- 			Color = "#282c35",
-- 		},
-- 		width = "100%",
-- 		height = "100%",
-- 		opacity = 0.55,
-- 		-- opacity = 0.75,
-- 		-- opacity = 1,
-- 	},
-- }
config.window_background_opacity = 0.96
-- config.macos_window_background_blur = 20
config.keys = {
	{ key = "Enter", mods = "CTRL", action = wezterm.action({ SendString = "\x1b[13;5u" }) },
	{ key = "Enter", mods = "SHIFT", action = wezterm.action({ SendString = "\x1b[13;2u" }) },
}

-- Pane splits with simple single-chord shortcuts (no leader needed):
--   Ctrl+Shift+Right -> open a new pane to the right (vertical split)
--   Ctrl+Shift+Left  -> open a new pane to the left  (vertical split)
local act = wezterm.action
local pane_keys = {
	{
		key = "RightArrow",
		mods = "CTRL|SHIFT",
		action = act.SplitPane({ direction = "Right", size = { Percent = 50 } }),
	},
	{
		key = "LeftArrow",
		mods = "CTRL|SHIFT",
		action = act.SplitPane({ direction = "Left", size = { Percent = 50 } }),
	},
}
for _, k in ipairs(pane_keys) do
	table.insert(config.keys, k)
end

-- Ctrl+W cycles to the next pane (like pressing Ctrl+W repeatedly in Neovim).
-- When a full-screen TUI (e.g. Neovim) is running it uses the terminal's
-- alternate screen buffer, so in that case forward Ctrl+W to the program
-- instead of consuming it for pane navigation.
table.insert(config.keys, {
	key = "w",
	mods = "CTRL",
	action = wezterm.action_callback(function(window, pane)
		if pane:is_alt_screen_active() then
			window:perform_action(
				act.SendKey({ key = "w", mods = "CTRL" }),
				pane
			)
		else
			window:perform_action(act.ActivatePaneDirection("Next"), pane)
		end
	end),
})
-- from: https://akos.ma/blog/adopting-wezterm/
config.hyperlink_rules = {
	-- Matches: a URL in parens: (URL)
	{
		regex = "\\((\\w+://\\S+)\\)",
		format = "$1",
		highlight = 1,
	},
	-- Matches: a URL in brackets: [URL]
	{
		regex = "\\[(\\w+://\\S+)\\]",
		format = "$1",
		highlight = 1,
	},
	-- Matches: a URL in curly braces: {URL}
	{
		regex = "\\{(\\w+://\\S+)\\}",
		format = "$1",
		highlight = 1,
	},
	-- Matches: a URL in angle brackets: <URL>
	{
		regex = "<(\\w+://\\S+)>",
		format = "$1",
		highlight = 1,
	},
	-- Then handle URLs not wrapped in brackets
	{
		regex = "[^(]\\b(\\w+://\\S+[)/a-zA-Z0-9-]+)",
		format = "$1",
		highlight = 1,
	},
}
return config
