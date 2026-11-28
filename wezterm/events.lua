local wezterm = require("wezterm")
local mux = wezterm.mux

-- Custom tab titles: show the current folder name instead of the process
-- (e.g. "pwsh.exe"). Falls back to any explicitly set tab title.
wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
	-- If a title was set explicitly (e.g. via `wezterm cli set-tab-title`), use it.
	if tab.tab_title and #tab.tab_title > 0 then
		return " " .. tab.tab_title .. " "
	end

	local pane = tab.active_pane
	local title = "shell"

	-- Derive the folder name from the pane's current working directory.
	local cwd = pane.current_working_dir
	if cwd then
		local path = cwd.file_path or tostring(cwd)
		-- Strip trailing slash, then take the last path component.
		path = path:gsub("[/\\]+$", "")
		local folder = path:match("([^/\\]+)$")
		if folder and #folder > 0 then
			title = folder
		end
	end

	return " " .. (tab.tab_index + 1) .. ": " .. title .. " "
end)

wezterm.on("gui-startup", function()
	local screen_width = 2560
	local screen_height = 1400
	local window_width = 1920
	local window_height = 1080

	local x = math.floor((screen_width - window_width) / 2)
	local y = math.floor((screen_height - window_height) / 2)

	local _, _, window = mux.spawn_window({})
	local gui_window = window:gui_window()

	gui_window:set_inner_size(window_width, window_height)
	gui_window:set_position(x, y)
end)

function readjust_font_size(window, pane)
	local window_dims = window:get_dimensions()
	local pane_dims = pane:get_dimensions()

	local config_overrides = {}
	local initial_font_size = 13 -- Set to your desired font size
	config_overrides.font_size = initial_font_size

	local max_iterations = 5
	local iteration_count = 0
	local tolerance = 3

	-- Calculate the initial difference between window and pane heights
	local current_diff = window_dims.pixel_height - pane_dims.pixel_height
	local min_diff = math.abs(current_diff)
	local best_font_size = initial_font_size

	-- Loop to adjust font size until the difference is within tolerance or max iterations reached
	while current_diff > tolerance and iteration_count < max_iterations do
		-- wezterm.log_info(window_dims, pane_dims, config_overrides.font_size)
		wezterm.log_info(
			string.format(
				"Win Height: %d, Pane Height: %d, Height Diff: %d, Curr Font Size: %.2f, Cells: %d, Cell Height: %.2f",
				window_dims.pixel_height,
				pane_dims.pixel_height,
				window_dims.pixel_height - pane_dims.pixel_height,
				config_overrides.font_size,
				pane_dims.viewport_rows,
				pane_dims.pixel_height / pane_dims.viewport_rows
			)
		)

		-- Increment the font size slightly
		config_overrides.font_size = config_overrides.font_size + 0.5
		window:set_config_overrides(config_overrides)

		-- Update dimensions after changing font size
		window_dims = window:get_dimensions()
		pane_dims = pane:get_dimensions()
		current_diff = window_dims.pixel_height - pane_dims.pixel_height

		-- Check if the current difference is the smallest seen so far
		local abs_diff = math.abs(current_diff)
		if abs_diff < min_diff then
			min_diff = abs_diff
			best_font_size = config_overrides.font_size
		end

		iteration_count = iteration_count + 1
	end

	-- If no acceptable difference was found, set the font size to the best one encountered
	if current_diff > tolerance then
		config_overrides.font_size = best_font_size
		window:set_config_overrides(config_overrides)
	end
end
