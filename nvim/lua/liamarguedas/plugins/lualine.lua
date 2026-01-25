return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count

		local colors = {
			blue = "#65D1FF",
			green = "#3EFFDC",
			violet = "#FF61EF",
			yellow = "#FFDA7B",
			red = "#FF4A4A",
			fg = "#c3ccdc",
			bg = "NONE", --"#112638",
			inactive_bg = "#2c3043",
			dark_text = "#000000",
		}

		local my_lualine_theme = {
			normal = {
				a = { bg = colors.blue, fg = colors.dark_text, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			insert = {
				a = { bg = colors.green, fg = colors.dark_text, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			visual = {
				a = { bg = colors.violet, fg = colors.dark_text, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			command = {
				a = { bg = colors.yellow, fg = colors.dark_text, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			replace = {
				a = { bg = colors.red, fg = colors.dark_text, gui = "bold" },
				b = { bg = colors.bg, fg = colors.fg },
				c = { bg = colors.bg, fg = colors.fg },
			},
			inactive = {
				a = { bg = colors.inactive_bg, fg = colors.semilightgray, gui = "bold" },
				b = { bg = colors.inactive_bg, fg = colors.semilightgray },
				c = { bg = colors.inactive_bg, fg = colors.semilightgray },
			},
		}

		lualine.setup({
			options = {
				theme = "auto",
				globalstatus = true,
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
			},
		})

		--     lualine.setup({
		--   options = {
		--     theme = my_lualine_theme,
		--
		--     globalstatus = true,
		--
		--     disabled_filetypes = {
		--       statusline = { "NvimTree" },
		--       winbar = { "NvimTree" },
		--     },
		--
		--     section_separators = { left = "", right = "" },
		--     component_separators = { left = "", right = "" },
		--   },
		--
		--   winbar = {},
		--   inactive_winbar = {},
		--
		--   sections = {
		--     lualine_x = {
		--       {
		--         lazy_status.updates,
		--         cond = lazy_status.has_updates,
		--         color = { fg = "#ff9e64" },
		--       },
		--       { "encoding" },
		--       { "fileformat" },
		--       { "filetype" },
		--     },
	end,
}
