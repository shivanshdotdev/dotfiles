return {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")

        -- Colors (linked to your colorscheme, so they always match)
        local function set_colors()
            local links = {
                AlphaLogo = "Function",
                AlphaVersion = "String",
                AlphaButton = "Normal",
                AlphaShortcut = "Keyword",
                AlphaFooter = "Comment",
            }
            for group, target in pairs(links) do
                vim.api.nvim_set_hl(0, group, { link = target })
            end
        end
        set_colors()
        vim.api.nvim_create_autocmd("ColorScheme", { callback = set_colors })

        -- Logo
        local logo = {
            [[███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗]],
            [[████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║]],
            [[██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║]],
            [[██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║]],
            [[██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║]],
            [[╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝]],
        }

        -- Version line
        local v = vim.version()
        local version = string.format(
            "\u{e62b}  Neovim v%d.%d.%d   \u{f073}  %s",
            v.major, v.minor, v.patch, os.date("%a, %d %b %Y")
        )

        local function text(val, hl)
            return { type = "text", val = val, opts = { position = "center", hl = hl } }
        end

        -- Menu buttons
        local function button(key, icon, label, cmd)
            local b = dashboard.button(key, icon .. "  " .. label, cmd)
            b.opts.hl = "AlphaButton"
            b.opts.hl_shortcut = "AlphaShortcut"
            b.opts.width = 44
            return b
        end

        dashboard.section.buttons.val = {
            button("f", "\u{f002}", "Find file", "<cmd>Telescope find_files<CR>"),
            button("r", "\u{f1da}", "Recent files", "<cmd>Telescope oldfiles<CR>"),
            button("g", "\u{f0b0}", "Find text", "<cmd>Telescope live_grep<CR>"),
            button("n", "\u{f15b}", "New file", "<cmd>ene <BAR> startinsert<CR>"),
            button("c", "\u{f013}", "Neovim config", "<cmd>e $MYVIMRC<CR>"),
            button("l", "\u{f1b2}", "Plugins", "<cmd>Lazy<CR>"),
            button("q", "\u{f011}", "Quit", "<cmd>qa<CR>"),
        }

        -- Footer
        local footer = dashboard.section.footer
        footer.val = "Happy coding!"
        footer.opts.position = "center"
        footer.opts.hl = "AlphaFooter"

        -- Layout: everything centered, horizontally and vertically
        local spacing = vim.o.lines >= 30 and 1 or 0
        dashboard.section.buttons.opts.spacing = spacing

        local count = #dashboard.section.buttons.val
        local height = #logo                      -- logo
            + 1 + 1                               -- gap + version
            + 2 + count + spacing * (count - 1)   -- gap + buttons
            + 2 + 1                               -- gap + footer

        local function top_padding()
            return math.max(0, math.floor((vim.fn.winheight(0) - height) / 2))
        end

        local layout = {
            { type = "padding", val = top_padding },
            text(logo, "AlphaLogo"),
            { type = "padding", val = 1 },
            text(version, "AlphaVersion"),
            { type = "padding", val = 2 },
            dashboard.section.buttons,
            { type = "padding", val = 2 },
            footer,
        }

        dashboard.opts.layout = layout
        dashboard.opts.opts.noautocmd = true
        alpha.setup(dashboard.opts)

        -- Show plugin count and startup time once lazy.nvim finishes
        vim.api.nvim_create_autocmd("User", {
            pattern = "LazyVimStarted",
            once = true,
            callback = function()
                local stats = require("lazy").stats()
                footer.val = string.format(
                    "\u{f0e7} %d/%d plugins loaded in %.1f ms  ·  Happy coding!",
                    stats.loaded, stats.count, stats.startuptime
                )
                pcall(vim.cmd.AlphaRedraw)
            end,
        })
    end,
}
