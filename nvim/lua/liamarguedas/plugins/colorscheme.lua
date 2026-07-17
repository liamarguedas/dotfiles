return {
	"morhetz/gruvbox",
	priority = 1000, -- make sure it loads first
	config = function()
		-- Core options
		vim.o.background = "dark" -- or "light"

		-- Gruvbox settings
		vim.g.gruvbox_contrast_dark = "hard" -- soft | medium | hard
		vim.g.gruvbox_italic = 1
		vim.g.gruvbox_bold = 1
		vim.g.gruvbox_underline = 1

		-- Transparency (matches what you had in catppuccin)
		vim.g.gruvbox_transparent_bg = 1

		vim.cmd("colorscheme gruvbox")
	end,
}

--
-- return {
--  	"catppuccin/nvim",
--   	as = "catppuccin",
--   	config = function()
--   		require("catppuccin").setup({
--   			flavour = "frappe", -- Choose from latte, frappe, macchiato, mocha
--   			transparent_background = true,  -- Set to true if you want transparency
--   			term_colors = true,
--   			styles = {
--   				comments = { "italic" },
--   				functions = { "bold" },
--   				loops = { "italic" },
--   				keywords = { "italic" },
--   				variables = {},
--   			},
--   			integrations = {
--   				cmp = true,
--   				gitsigns = true,
--   				nvimtree = true,
--   				treesitter = true,
--   				notify = false,
--   				mini = {
--   					enabled = true,
--   					indentscope_color = "",
--   				},
--   			},
--               custom_highlights = function(colors)
--                 return {
--                   -- Floating windows
--                   NormalFloat = { bg = colors.none },
--                   FloatBorder = { bg = colors.none },
--
--                   -- Telescope
--                   TelescopeNormal = { bg = colors.none },
--                   TelescopeBorder = { bg = colors.none },
--
--                   -- Fine-cmdline (uses floating windows)
--                   FineCmdlineNormal = { bg = colors.none },
--                 }
--               end,
--   		})
--   		vim.cmd("colorscheme catppuccin")
--   	end,
--   }
--
--
