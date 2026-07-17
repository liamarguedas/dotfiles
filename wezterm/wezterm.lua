local wezterm = require("wezterm")
local config = require("config")
require("events")

local themes = {
	nord = "Nord (Gogh)",
	onedark = "One Dark (Gogh)",
}
local success, stdout, stderr = wezterm.run_child_process({ "cmd.exe", "/c", "echo %WEZTERM_THEME%" })
local selected_theme = stdout:gsub("%s+", "") -- Remove all whitespace characters including newline
config.color_scheme = themes[selected_theme]

return config
