return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.config
    opts = {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
        bigfile = { enabled = false},
        dashboard = { enabled = true },
        explorer = { enabled = true},
        indent = { enabled = true },
        input = { enabled = false },
        picker = {
            enabled = true,
            sources = {
                explorer = {
                    win = {
                        list = {
                            wo = {
                                number = true,
                                relativenumber = true,
                            },
                        },
                    },
                },
            },
        },
        notifier = { enabled = true },
        terminal = {
            enabled = true,
            win = {
                style = "float",
                border = "rounded",
                width = 0.85,
                height = 0.85,
            },
        },
        scope = { enabled = true },
        scroll = { enabled = false },
        statuscolumn = { enabled = false },
        words = { enabled = false },
    },
    keys = {
        {
            "<C-_>",
            function()
                Snacks.terminal()
            end,
            desc = "Toggle Terminal",
        },
    },
}
