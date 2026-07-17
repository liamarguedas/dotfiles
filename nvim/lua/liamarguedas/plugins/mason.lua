return {
	"williamboman/mason.nvim",

	dependencies = {
		"williamboman/mason-lspconfig.nvim",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
	},

	config = function()
		local mason = require("mason")
		local mason_lspconfig = require("mason-lspconfig")
		local mason_tool_installer = require("mason-tool-installer")

		-- Mason UI
		mason.setup({
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		})

		-- LSP servers
		mason_lspconfig.setup({
			ensure_installed = {
				"pyright", -- Python LSP
				"lua_ls", -- Neovim config (Lua)
			},
		})

		-- External tools
		mason_tool_installer.setup({
			ensure_installed = {
				-- Python
				"black",
				"isort",
				"ruff",
			},
			auto_update = false,
			run_on_start = true,
		})
	end,
}
