return {
	"nvim-tree/nvim-tree.lua",
	cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile", "NvimTreeOpen" },
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
		local nvimtree = require("nvim-tree")

		-- recommended settings from nvim-tree documentation
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1

		nvimtree.setup({
			view = {
				width = 40,
                side="right",
				relativenumber = false,
                number = false,
                signcolumn = "no",
			},
			-- change folder arrow icons
			renderer = {
                root_folder_label = false,
				indent_markers = {
					enable = true,
				},
                highlight_opened_files = "name",
				icons = {
					glyphs = {
						folder = {
							arrow_closed = "➝", -- arrow when folder is closed
							arrow_open = "↳", -- arrow when folder is open
						},
					},
				},
			},
			-- disable window_picker for
			-- explorer to work well with
			-- window splits
			actions = {
				open_file = {
					window_picker = {
						enable = false,
					},
				},
			},
			filters = {
				custom = { ".DS_Store" },
			},
			git = {
				ignore = false,
			},
		})
	end,
}
