return {
 	"catppuccin/nvim",
  	as = "catppuccin",
  	config = function()
  		require("catppuccin").setup({
  			flavour = "frappe", -- Choose from latte, frappe, macchiato, mocha
  			transparent_background = true,  -- Set to true if you want transparency
  			term_colors = true,
  			styles = {
  				comments = { "italic" },
  				functions = { "bold" },
  				loops = { "italic" },
  				keywords = { "italic" },
  				variables = {},
  			},
  			integrations = {
  				cmp = true,
  				gitsigns = true,
  				nvimtree = true,
  				treesitter = true,
  				notify = false,
  				mini = {
  					enabled = true,
  					indentscope_color = "",
  				},
  			},
              custom_highlights = function(colors)
                return {
                  -- Floating windows
                  NormalFloat = { bg = colors.none },
                  FloatBorder = { bg = colors.none },

                  -- Telescope
                  TelescopeNormal = { bg = colors.none },
                  TelescopeBorder = { bg = colors.none },

                  -- Fine-cmdline (uses floating windows)
                  FineCmdlineNormal = { bg = colors.none },
                }
              end,
  		})
  		vim.cmd("colorscheme catppuccin")
  	end,
  }



