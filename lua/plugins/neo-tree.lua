return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",

    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
    },

    lazy = false,

    keys = {
        {
            "<C-n>",
            function()
                require("neo-tree.command").execute({
                    toggle = true,
                    source = "filesystem",
                    position = "left",
                    reveal = true,
                })
            end,
            desc = "Toggle file explorer",
        },
        {
            "<leader>e",
            "<cmd>Neotree focus<CR>",
            desc = "Focus neo-tree",
        }
    },

    opts = {
        window = {
            position = "left",
            width = math.min(45, math.max(25, math.floor(vim.o.columns * 0.20))),

        },
        filesystem = {
            follow_current_file = {
                enabled = true,
                leave_dirs_open = true,
            },
            use_libuv_file_watcher = true,
            hijack_netrw_behavior = "open_default",
            filtered_items = {
                hide_gitignored=false,
                hide_ignored=false,
            }
        },
    },
    
}