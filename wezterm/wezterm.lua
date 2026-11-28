local wezterm = require("wezterm")
local config = require("config")
require("events")

local themes = {
	nord = "Nord (Gogh)",
	onedark = "One Dark (Gogh)",
	catppuccin = "Catppuccin Frappe",
}
-- Read the theme from the environment in-process (no cmd.exe subprocess).
-- Default to Catppuccin Frappe to match the Neovim colorscheme.
local selected_theme = (os.getenv("WEZTERM_THEME") or ""):gsub("%s+", "")
config.color_scheme = themes[selected_theme] or themes.catppuccin

return config
