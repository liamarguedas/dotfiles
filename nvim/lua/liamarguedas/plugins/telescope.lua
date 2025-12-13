
return {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    cmd = { "Telescope" },
    dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
    config = function()
        local telescope = require("telescope")
        local actions = require("telescope.actions")
        local builtin = require("telescope.builtin")

        telescope.setup({
            defaults = {
                mappings = {
                    i = {
                        ["<C-k>"] = actions.move_selection_previous,
                        ["<C-j>"] = actions.move_selection_next,
                        ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
                        ["<Esc>"] = actions.close,
                    },
                },
                vimgrep_arguments = {
                    "rg",
                    "--color=never",
                    "--no-heading",
                    "--with-filename",
                    "--line-number",
                    "--column",
                    "--smart-case",
                    "--hidden",
                },
                file_ignore_patterns = {
                    -- Version control
                    "^.git/",
                    -- Python virtual environments
                    "^\\.venv/",
                    "^venv/",
                    -- Environment directories
                    "^\\.env/",
                    "^env/",
                    -- Node modules
                    "^node_modules/",
                    -- OS specific
                    "^\\.DS_Store$",
                    "^thumbs\\.db$",
                    "^desktop\\.ini$",
                    -- Windows specific
                    "^NTUSER%..*",
                    "^ntuser%..*",
                },
                hidden = true,
                path_display = { "truncate" },
                layout_strategy = "horizontal",
                layout_config = {
                    horizontal = {
                        prompt_position = "bottom",
                        preview_width = 0.6,
                        results_width = 0.8,
                        preview_cutoff = 1,
                    },
                    vertical = {
                        mirror = false,
                    },
                    width = 0.9,
                    height = 0.9,
                    preview_cutoff = 120,
                },
                sorting_strategy="ascending",
            },
            pickers = {
                find_files = {
                    find_command = {
                        "rg",
                        "--files",
                        "--hidden",
                        "--glob",
                        "!**/.git/*",
                        "--glob",
                        "!**/.venv/*",
                        "--glob",
                        "!**/venv/*",
                        "--glob",
                        "!**/.env/*",
                        "--glob",
                        "!**/env/*",
                        "--glob",
                        "!**/node_modules/*",
                    },
                },
                live_grep = {
                    additional_args = function(_)
                        return { "--hidden", "--glob", "!**/.git/*", "--glob", "!**/.venv/*", "--glob", "!**/venv/*" }
                    end,
                },
            },
            extensions = {},
        })

        -- Load extensions if needed
        -- telescope.load_extension("fzf")

        -- Keymaps
        local keymap = vim.keymap.set
        local opts = { noremap = true, silent = true }

        keymap("n", "<leader>ff", builtin.find_files, { desc = "Find Files" })
        keymap("n", "<leader>fg", builtin.live_grep, { desc = "Live Grep" })
        keymap("n", "<leader>fb", builtin.buffers, { desc = "Find Buffers" })
        keymap("n", "<leader>fh", builtin.help_tags, { desc = "Help Tags" })
        keymap("n", "<leader>fr", builtin.oldfiles, { desc = "Recent Files" })
        keymap("n", "<leader>fs", builtin.grep_string, { desc = "Grep String" })
        keymap("n", "<leader>fc", builtin.commands, { desc = "Commands" })
        keymap("n", "<leader>fk", builtin.keymaps, { desc = "Keymaps" })
    end,
}
