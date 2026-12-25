return {
    "MagicDuck/grug-far.nvim",
    config = function()
        require("grug-far").setup({})
    end,

    keys = {
        -- Search and replace in the current file/project
        {
            "<leader>sr",
            function()
                require("grug-far").open()
            end,
            mode = "n",
            desc = "Search and Replace",
        },

        -- Search and replace within visual selection
        {
            "<leader>sr",
            function()
                require("grug-far").with_visual_selection()
            end,
            mode = "v",
            desc = "Search and Replace Selection",
        },
    },
}
