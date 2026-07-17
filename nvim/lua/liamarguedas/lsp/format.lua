vim.api.nvim_create_autocmd("BufWritePre", {
	group = vim.api.nvim_create_augroup("FormatOnSave", {}),
	callback = function(args)
		vim.lsp.buf.format({
			bufnr = args.buf,
			timeout_ms = 2000,
			filter = function(client)
				-- Let Black handle formatting, not Pyright
				return client.name ~= "pyright"
			end,
		})
	end,
})

