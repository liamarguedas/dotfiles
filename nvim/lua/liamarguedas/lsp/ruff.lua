vim.lsp.config("ruff", {
	on_attach = function(client)
		-- Ruff is a linter, not a formatter
		client.server_capabilities.documentFormattingProvider = false
	end,
})
