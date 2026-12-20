local telescope = require('telescope')

telescope.setup({
    defaults = {
        mappings = {
            i = {
                ["<C-j>"] = "move_selection_next",
                ["<C-k>"] = "move_selection_previous",
                ["<C-q>"] = "send_to_qflist",
            },
        },
        path_display = { "filename_first" },
        file_ignore_patterns = {
            "node_modules",
            "%.git/",
            "%.angular/",
            "dist/",
            "build/",
            "target/",
            "%.next/",
            "%.venv/",
            "venv/",
            "__pycache__/",
        },
    },
    pickers = {
        live_grep = {
            additional_args = function()
                return {
                    "--hidden",
                    "--no-ignore",
                    "--glob", "!node_modules/**",
                    "--glob", "!.git/**",
                    "--glob", "!.angular/**",
                    "--glob", "!dist/**",
                    "--glob", "!build/**",
                    "--glob", "!target/**",
                    "--glob", "!.next/**",
                    "--glob", "!.venv/**",
                    "--glob", "!venv/**",
                    "--glob", "!__pycache__/**",
                }
            end,
        },
        grep_string = {
            additional_args = function()
                return {
                    "--hidden",
                    "--no-ignore",
                    "--glob", "!node_modules/**",
                    "--glob", "!.git/**",
                    "--glob", "!dist/**",
                    "--glob", "!build/**",
                    "--glob", "!target/**",
                    "--glob", "!.next/**",
                    "--glob", "!.venv/**",
                    "--glob", "!venv/**",
                    "--glob", "!__pycache__/**",
                }
            end,
        },
    },
})

-- Load Telescope
local builtin = require('telescope.builtin')

-- Keybindings (global, not buffer-specific)
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = "Live grep in project" })
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = "Find buffers" })
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
vim.keymap.set('n', '<leader>ps', function()
    builtin.grep_string({ search = vim.fn.input("Grep > ") });
end)

-- fidget integration
telescope.load_extension("fidget")
