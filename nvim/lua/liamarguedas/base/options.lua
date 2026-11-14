vim.cmd("let g:netrw_liststyle = 3")
vim.cmd("let g:tmux_navigator_disable_netrw_workaround = 1")

-- When Neovim is started on a directory (e.g. `nvim .`), open nvim-tree instead
-- of the plain netrw listing. This triggers nvim-tree's lazy (cmd) load only in
-- that case, so normal file opens keep the fast startup.
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function(data)
		local is_directory = vim.fn.isdirectory(data.file) == 1
		if is_directory then
			vim.cmd.cd(data.file)
			vim.cmd("NvimTreeOpen")
		end
	end,
})

local opt = vim.opt

opt.relativenumber = true
opt.number = true
vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = "bg" })

-- Hide end-of-buffer tildes (~)
opt.fillchars:append({ eob = " " })

-- tabs & indentation
opt.tabstop = 4 -- 2 spaces for tabs (prettier default)
opt.shiftwidth = 4 -- 2 spaces for indent width
opt.expandtab = true -- expand tab to spaces
opt.autoindent = true -- copy indent from current line when starting new one

opt.wrap = false

-- search settings
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

opt.cursorline = true

-- turn on termguicolors for tokyonight colorscheme to work
-- (have to use iterm2 or any other true color terminal)
opt.termguicolors = true
opt.background = "dark" -- colorschemes that can be light or dark will be made dark
opt.signcolumn = "yes" -- show sign column so that text doesn't shift

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

-- clipboard
opt.clipboard:append("unnamedplus") -- use system clipboard as default register

-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom

-- turn off swapfile
opt.swapfile = false

opt.iskeyword:append("-")
opt.iskeyword:append("_")

opt.laststatus = 3 -- single global statusline
opt.cmdheight = 1 -- prevents empty command gap

opt.cmdheight = 0
opt.showmode = false
opt.winbar = "%{%v:lua.Winbar()%}"

vim.g.python_recommended_style = 0
vim.cmd([[
  cnoreabbrev W w
  cnoreabbrev Q q
  cnoreabbrev WQ wq
  cnoreabbrev Wq wq
  cnoreabbrev Qa qa
]])

function _G.Winbar()
	local ft = vim.bo.filetype

	-- NvimTree: show friendly label
	if ft == "NvimTree" then
		return "  Files"
	end

	-- Disable winbar for these filetypes
	if ft == "TelescopePrompt" or ft == "TelescopeResults" or ft == "lazy" or ft == "help" then
		return ""
	end

	-- File name only (no path)
	local filename = vim.fn.expand("%:t")
	if filename == "" then
		return ""
	end

	-- Optional modified indicator
	local modified = vim.bo.modified and " ●" or ""

	return "  " .. filename .. modified
end
