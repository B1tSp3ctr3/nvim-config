return {
    "rebelot/kanagawa.nvim",
    name="kanagawa",
    lazy=false,
    priority=1000,
    opts = {
        colors = {
            theme = {
                all = {
                    ui = {
                        bg_gutter = "none"
                    }
                }
            }
        },
        overrides = function(colors)
            return {
                Whitespace = {fg = colors.palette.sumiInk3},
                Comment = {
                    fg = colors.theme.syn.comment,
                },
            }
        end
    },
    config = function(_,opts)
        require("kanagawa").setup(opts)
        vim.cmd.colorscheme("kanagawa")
        -- vim.api.nvim_set_hl(0,"Whitespace",{fg='#353546'})
    end
}