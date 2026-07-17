vim.g.mapleader = " "

local keymap = vim.keymap

local hide_alerts = function()
	-- Close floating windows (LSP hover, diagnostics, etc.)
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local cfg = vim.api.nvim_win_get_config(win)
		if cfg and cfg.relative and cfg.relative ~= "" then
			pcall(vim.api.nvim_win_close, win, true)
		end
	end

	-- Dismiss notifications if nvim-notify is installed
	local ok_notify, notify = pcall(require, "notify")
	if ok_notify and type(notify.dismiss) == "function" then
		notify.dismiss({ silent = true, pending = true })
	end

	-- Clear cmdline + message history (if supported)
	vim.cmd("echo ''")
	pcall(vim.cmd, "messages clear")
end
local toggle_virtual_text = function()
	local current = vim.diagnostic.config().virtual_text
	vim.diagnostic.config({ virtual_text = not current })
	if not current then
		vim.notify("VT Enable")
	else
		vim.notify("VT Disabled")
	end
end

local toggle_cmd = function()
	local ok_lazy, lazy = pcall(require, "lazy")
	if ok_lazy then
		pcall(lazy.load, { plugins = { "fine-cmdline.nvim" } })
	end

	local ok, fine = pcall(require, "fine-cmdline")
	if ok and type(fine.open) == "function" then
		fine.open()
	else
		vim.cmd("normal! :")
	end
end 

-- general keymaps

keymap.set("n", "<C-z>", hide_alerts, { desc = "Hide alerts", silent = true })

keymap.set("v", "qq", "<ESC>") -- qq to go to normal in visual
keymap.set("i", "qq", "<ESC>") -- qq to go to normal mode in insert
keymap.set("c", "qq", "<ESC>") -- qq to go to normal mode in command
keymap.set("v", "QQ", "<ESC>") -- qq to go to normal in visual
keymap.set("i", "QQ", "<ESC>") -- qq to go to normal mode in insert
keymap.set("c", "QQ", "<ESC>") -- qq to go to normal mode in command
keymap.set("n", "x", '"_x') -- Delete single character but not copy it
keymap.set("n", "q", "<Nop>", { noremap = true, silent = true })
-- num increment/decrement
keymap.set("n", "<leader>=", "<C-a>") -- increment
keymap.set("n", "<leader>-", "<C-x>") -- decrement

-- window managment
keymap.set("n", "<leader>t", ":tabnew<CR>") -- Opens new tab with SPACE+T
keymap.set("n", "<leader>w", ":tabclose<CR>") -- Closes tab with SPACE+W
keymap.set("n", "<leader>i", ":tabn<CR>") --  go to next tab
keymap.set("n", "<leader>e", ":tabp<CR>") --  go to previous tab

keymap.set("n", "<leader>sv", "<C-w>v") -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s") -- split window horizontally
keymap.set("n", "<leader>sx", ":close<CR>") -- close current split window

-- file explorer management
keymap.set("n", "<leader>q", ":NvimTreeToggle<CR>") -- Open File Explorer

-- show/hide Erros
keymap.set("n", "<leader>z", toggle_virtual_text, { desc = "Toggle LSP virtual text" })

-- telescope
keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>") -- find files within current working directory, respects .gitignore
keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>") -- find string in current working directory as you type
keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>") -- find string under cursor in current working directory
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>") -- list open buffers in current neovim instance
keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<cr>") -- list available help tags

-- format (conform.nvim)
keymap.set("n", "<leader>f", function()
	local ok, conform = pcall(require, "conform")
	if ok then
		conform.format({ async = true, lsp_fallback = false })
	end
end, { desc = "Format buffer", silent = true })

keymap.set("n", ":", toggle_cmd, { noremap = true }) 
keymap.set("v", ":", toggle_cmd, { noremap = true }) 
