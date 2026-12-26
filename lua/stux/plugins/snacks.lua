return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
        bigfile = { enabled = true },
        dashboard = { enabled = true },
        explorer = { enabled = true },
        indent = { enabled = true },
        input = { enabled = true },
        picker = {
            enabled = true,
            win = {
                input = {
                    keys = {
                        ["<a-o>"] = { "opencode_send", mode = { "n", "i" } },
                    },
                },
            },
            actions = {
                opencode_send = function(picker) ---@param picker snacks.Picker
                    local items = vim.tbl_map(function(item) ---@param item snacks.picker.Item
                        return item.file
                            and require("opencode").format({ path = item.file, from = item.pos, to = item.end_pos })
                            or item.text
                    end, picker:selected({ fallback = true }))

                    require("opencode").prompt(table.concat(items, ", ") .. " ")
                end,
            },
        },
        notifier = { enabled = true },
        quickfile = { enabled = true },
        scope = { enabled = true },
        scroll = { enabled = true },
        statuscolumn = { enabled = true },
        words = { enabled = true },
    },
    keys = {
        { "<leader>e", function() Snacks.explorer() end, desc = "Snacks Explorer" },
        { "<C-p>", function() Snacks.picker.git_files() end, desc = "Snacks Picker" },
        { "<leader>ff", function() Snacks.picker.files() end, desc = "Snacks Picker" },
        { "<leader>fg", function() Snacks.picker.grep() end, desc = "Snacks Picker" },
        { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Snacks Picker" },
        { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
        { "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
        { "gi", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
        { "gt", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto Type Definition" },
        { "gr", function() Snacks.picker.lsp_references() end, desc = "Goto References" },
    },
}
