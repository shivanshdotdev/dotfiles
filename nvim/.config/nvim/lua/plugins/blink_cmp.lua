
return {
    "saghen/blink.cmp",
    version = "1.*",

    dependencies = {
        "rafamadriz/friendly-snippets",
    },

    opts = {
        keymap = {
            preset = "super-tab",
            ['<CR>'] = { 'select_and_accept', 'fallback' },
        },

        completion = {
            documentation = {
                auto_show = true,
            },
        },

        sources = {
            default = { "lsp", "path", "snippets", "buffer" },

            providers = {
                snippets = {
                    opts = {
                        score_offset = 100,
                        search_paths = {
                            vim.fn.stdpath("config") .. "/lua/snippets",
                        },
                    },
                },
            },
        },

        fuzzy = {
            implementation = "prefer_rust_with_warning",
        },
    },
}
