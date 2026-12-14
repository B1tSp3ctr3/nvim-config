return {
    "nvim-lualine/lualine.nvim",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = function()
        local auto = require("lualine.themes.auto")
        local theme = {}

        local plain = {
            fg = auto.normal.c.fg,
            bg = auto.normal.c.bg,
        }
        vim.api.nvim_set_hl(0, "StatusLine", plain)
        vim.api.nvim_set_hl(0, "StatusLineNC", plain)

        -- Extract colours and construct our own theme
        local modes = {
            "normal",
            "insert",
            "visual",
            "replace",
            "command",
            "terminal",
        }

        for _, mode in ipairs(modes) do
            local accent = (auto[mode] or {}).a or auto.normal.a

            theme[mode] = {
                a = {
                    fg = accent.fg,
                    bg = accent.bg,
                    gui = "bold",
                },

                b = {
                    fg = accent.bg,
                    bg = plain.bg,
                },

                c = plain,
                x = plain,
                y = plain,

                z = {
                    fg = accent.fg,
                    bg = accent.bg,
                    gui = "bold",
                },
            }
        end

        theme.inactive = {
            a = plain,
            b = plain,
            c = plain,
            x = plain,
            y = plain,
            z = plain,
        }
        local separators = {
            right = "",
            left = "",
        } 
        local function bubble(component, side, opts)
            return vim.tbl_extend("force", {
                component,
                separator = side == "left"
                    and { right = separators.right }
                    or  { left = separators.left },
                padding = 1,
            }, opts or {})
        end

        return {
            options = {
                theme = theme,
                component_separators = "",
                section_separators = "",
                globalstatus = false,
            },

            sections = {
                lualine_a = {
                    bubble("mode","left"),
                },

                lualine_b = {
                    {
                        "branch",
                        padding = { left = 3, right = 1 },
                    },
                    "diff",
                    "diagnostics",
                },

                lualine_c = {
                    {
                        "filename",
                        path = 1,
                        symbols = {
                            modified = " ●",
                            readonly = " ",
                            unnamed = "[No Name]",
                        },
                    },
                },

                lualine_x = {
                    "fileformat",
                },

                lualine_y = {
                    "progress",
                    "location",
                },

                lualine_z = {
                    bubble("filetype", "right",{
                        colored = false,
                    }),
                },
            },

            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = { "filename" },
                lualine_x = { "location" },
                lualine_y = {},
                lualine_z = {},
            },
        }
    end,
}