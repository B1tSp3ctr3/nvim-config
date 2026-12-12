-- return {
--     "catppuccin/nvim",
--     name = "catppuccin",
--     lazy = false,
--     priority = 1000,
--     init=function()
--         vim.cmd.colorscheme("catppuccin")
--     end,
-- }
return {
    "rebelot/kanagawa.nvim",
    name="kanagawa",
    lazy=false,
    priority=1000,
    init =function()
        vim.cmd.colorscheme("kanagawa")
    end,
}