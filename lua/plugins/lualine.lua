return {
    "nvim-lualine/lualine.nvim",

    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    opts = function()
        local colors = {
            bg        = "#16161D",
            secondary = "#223249",
            fg        = "#DCD7BA",
            muted     = "#727169",

            green     = "#76946A",
            blue      = "#7E9CD8",
            purple    = "#957FB8",
            red       = "#E46876",
            yellow    = "#E6C384",
            cyan      = "#7AA89F",
            orange    = "#FFA066",
        }

        -- Dynamic mode colours
        local mode_colors = {
            normal   = colors.green,
            insert   = colors.blue,
            visual   = colors.purple,
            replace  = colors.red,
            command  = colors.yellow,
            terminal = colors.cyan,
            inactive = colors.muted,
        }

        -- Custom theme
        local theme = {}

        for mode, accent in pairs(mode_colors) do
            theme[mode] = {
                a = {
                    fg = colors.bg,
                    bg = accent,
                    gui = "bold",
                },

                b = {
                    fg = colors.yellow,
                    bg = colors.secondary,
                },

                c = {
                    fg = colors.fg,
                    bg = colors.bg,
                },

                x = {
                    fg = colors.muted,
                    bg = colors.bg,
                },

                y = {
                    fg = colors.fg,
                    bg = colors.secondary,
                },

                z = {
                    fg = colors.bg,
                    bg = accent,
                    gui = "bold",
                },
            }
        end

        -- Empty component for slanted gaps
        local empty = require("lualine.component"):extend()

        function empty:draw(default_highlight)
            self.status = ""
            self.applied_separator = ""
            self:apply_highlights(default_highlight)
            self:apply_section_separators()
            return self.status
        end

        local function add_spacer(section, side)
            local left = side == "left"

            local separator = left
                and { right = "" }
                or { left = "" }

            local component = section[1]

            if type(component) == "string" then
                component = { component }
            end

            component.separator = separator
            section[1] = component

            local spacer = {
                empty,
                color = {
                    fg = colors.bg,
                    bg = colors.bg,
                },
                separator = separator,
            }

            table.insert(
                section,
                left and #section + 1 or 1,
                spacer
            )

            return section
        end

        -- Display attached LSP clients
        local function lsp_name()
            local clients = vim.lsp.get_clients({ bufnr = 0 })
            local names = {}

            for _, client in ipairs(clients) do
                table.insert(names, client.name)
            end

            return table.concat(names, ", ")
        end

        local function path_option()
            if vim.o.columns > 78 then
                return 4
            else
                return 0
            end
        end

        return {
            options = {
                theme = theme,
                globalstatus = true,
                icons_enabled = true,

                section_separators = {
                    left = "",
                    right = "",
                },

                component_separators = {
                    left = "╲",
                    right = "╱",
                },
            },

            sections = {
                lualine_a = add_spacer({
                    {
                        "mode",
                        padding = 1,
                    },
                }, "left"),

                lualine_b = {
                    {
                        "branch",
                        icon = "",
                    },

                    {
                        "diff",
                        colored = true,

                        diff_color = {
                            added = { fg = colors.green },
                            modified = { fg = colors.yellow },
                            removed = { fg = colors.red },
                        },
                    },

                    {
                        "diagnostics",
                        sources = { "nvim_diagnostic" },

                        sections = {
                            "error",
                            "warn",
                            "info",
                            "hint",
                        },

                        symbols = {
                            error = "󰅚 ",
                            warn  = "󰀪 ",
                            info  = "󰋽 ",
                            hint  = "󰌶 ",
                        },

                        diagnostics_color = {
                            error = { fg = colors.red },
                            warn  = { fg = colors.yellow },
                            info  = { fg = colors.blue },
                            hint  = { fg = colors.cyan },
                        },

                        colored = true,
                        always_visible = false,
                    },
                },

                lualine_c = {
                    {
                        "filename",
                        path = path_option(),

                        symbols = {
                            modified = " ●",
                            readonly = " ",
                            unnamed = "[No Name]",
                            newfile = "[New]",
                        },
                    },
                },

                lualine_x = {
                    {
                        lsp_name,
                        color = { fg = colors.muted },
                    },

                    {
                        "filetype",
                        icons_enabled = true,
                        colored = true,
                        color = { fg = colors.blue },
                    },
                },

                lualine_y = {
                    "progress",
                },

                lualine_z = add_spacer({
                    {
                        "location",
                        padding = 1,
                    },
                }, "right"),
            },

            inactive_sections = {
                lualine_a = {},
                lualine_b = {},
                lualine_c = { "filename" },
                lualine_x = { "location" },
                lualine_y = {},
                lualine_z = {},
            },

            tabline = {},
            winbar = {},
            inactive_winbar = {},
            extensions = {},
        }
    end,
}