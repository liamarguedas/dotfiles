return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	config = function()
		local has_ruff = vim.fn.executable("ruff") == 1
		local has_black = vim.fn.executable("black") == 1

		local python_formatters = {}
		if has_ruff then
			python_formatters = { "ruff_format" }
		elseif has_black then
			python_formatters = { "black" }
		end

		require("conform").setup({
			formatters_by_ft = {
				python = python_formatters,
			},
			format_on_save = {
				timeout_ms = 2000,
				lsp_fallback = false,
			},
		})
	end,
}
