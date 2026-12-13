
return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },

    opts = {
        signs = {
            add = { text = "A" },
            change = { text = "M" },
            delete = { text = "D" },
            topdelete = { text = "D" },
            changedelete = { text = "M" },
            untracked = { text = "U" },
        },

        signs_staged = {
            add = { text = "A" },
            change = { text = "M" },
            delete = { text = "D" },
            topdelete = { text = "D" },
            changedelete = { text = "M" },
            untracked = { text = "U" },
        },

        signs_staged_enable = true,

        on_attach = function(bufnr)
            -- Your existing keymaps
        end,

        current_line_blame = false,

        on_attach = function(bufnr)
            local gs = package.loaded.gitsigns

            local function map(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, {
                    buffer = bufnr,
                    desc = desc,
                })
            end

            -- Navigation between changed sections
            map("n", "]c", gs.next_hunk, "Next Git hunk")
            map("n", "[c", gs.prev_hunk, "Previous Git hunk")

            -- Hunk actions
            map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
            map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
            map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
            map("n", "<leader>hb", gs.blame_line, "Blame line")
            map("n", "<leader>hd", gs.diffthis, "Diff this")

            -- Visual mode: stage/reset selected lines
            map("v", "<leader>hs", function()
                gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "Stage selected lines")

            map("v", "<leader>hr", function()
                gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "Reset selected lines")
        end,
    },
}

