vim.api.nvim_create_autocmd("FileType", {
    callback = function(event)
        local filetype = vim.bo[event.buf].filetype
        local lang = vim.treesitter.language.get_lang(filetype)

        if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(event.buf, lang)
        end
    end,
})

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install({
            "c",
            "cpp",
            "lua",
            "python",
            "bash",
            "json",
            "markdown",
            "markdown_inline",
            "vim",
            "vimdoc",
            "query",
        })
    end,
}