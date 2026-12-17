return {
    "nvim-telescope/telescope.nvim",
    version = "*",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    cmd="Telescope",
    keys = {
        {
            "<leader>ff",
            function()
                require("telescope.builtin").find_files()
            end,
            desc="Find Files in pwd",
        },
        {
            "<leader>fw",
            function()
                require("telescope.builtin").live_grep()
            end,
            desc="Search for string in pwd",
        },
        {
            "<leader>fh",
            function()
                require("telescope.builtin").help_tags()
            end,
            desc="List available help tags",
        },
        {
            "<leader>th",
            function()
                require("telescope.builtin").colorscheme()
            end,
            desc="List available themes",
        },
        {
            "<leader>fc",
            function()
                require("telescope.builtin").find_files({
                    cwd=vim.fn.stdpath("config"),
                })
            end,
            desc="Search files in Neovim config directory",
        },
        {
            "<leader>fz",
            function()
                require("telescope.builtin").current_buffer_fuzzy_find()
            end,
            desc="Fuzzy search inside of the currently open buffer"
        },
        {
            "<leader>fb",
            function()
                require("telescope.builtin").buffers()
            end,
            desc = "Find open buffers",
        },
        {
            "<leader>fr",
            function()
                require("telescope.builtin").resume()
            end,
            desc = "Resume previous search",
        },
        {
            "<leader>pp",
            function()
                require("telescope.builtin").planets()
            end
        },
    },
    opts = {
        defaults={
            mappings = {
                i = {
                    ["<C-k>"] = "move_selection_previous",
                    ["<C-j>"] = "move_selection_next",
                    ["<C-l>"] = "preview_scrolling_right",
                    ["<C-h>"] = "preview_scrolling_left",
                }
            },
            borderchars = {'─','│','─','│','┌','┐','┘','└'},
        },
        pickers = {},
        extensions = {},
    },
    config = function(_, opts)
        require("telescope").setup(opts)
        require("telescope").load_extension("fzf")
    end,
}