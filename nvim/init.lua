-- Disable netrw at the very start so nvim-tree can hijack directory opens
-- (e.g. `nvim .`). Must run before any plugin or directory buffer loads.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("liamarguedas.base")
require("liamarguedas.lazy")

