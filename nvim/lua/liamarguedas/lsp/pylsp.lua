-- Python LSP without Node. Install with: pip install python-lsp-server

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

vim.lsp.config("pylsp", {
	capabilities = capabilities,
})

if vim.fn.executable("pylsp") == 1 then
	vim.lsp.enable("pylsp")
end
