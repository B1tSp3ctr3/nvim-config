-- return {
--     "catppuccin/nvim",
--     name = "catppuccin",
--     lazy = false,
--     priority = 1000,
--     opts = {
--         flavour = "mocha",
--         color_overrides={
--             mocha = {
--                 base="#1F1F29",
--             },
--         },
--     },
--     config = function(_,opts)
--         require("catppuccin").setup(opts)
--         vim.cmd.colorschem("catppuccin")
--     end,
-- }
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
        }
    },
    config = function(_,opts)
        require("kanagawa").setup(opts)
        vim.cmd.colorscheme("kanagawa")
        vim.api.nvim_set_hl(0,"Whitespace",{fg='#353546'})
    end
}