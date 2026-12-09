print("Hello, World!")
-- Editor options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 8
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true 
vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.wrap = false 
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.undofile = true
vim.opt.termguicolors = true
vim.opt.cinoptions = ":0 g0"
vim.opt.list = true 
vim.opt.listchars = "tab:··,lead:·"

-- Keybinds
vim.g.mapleader=" "-- leader = Space
vim.g.maplocalleader=" "

-- general 
vim.keymap.set("n","<Esc>","<cmd>noh<CR>",{
    silent=true,
    desc="Reset search highlighting"
})

-- split
vim.keymap.set("n","<C-h>","<C-W>h<CR>",{
    silent=true,
    desc="Navigate to left split"
})
vim.keymap.set("n","<C-j>","<C-W>j<CR>",{
    silent=true,
    desc="Navigate to split below"
})
vim.keymap.set("n","<C-k>","<C-W>k<CR>",{
    silent=true,
    desc="Navigate to right split"
})
vim.keymap.set("n","<C-l>","<C-W>l<CR>",{
    silent=true,
    desc="Navigate to split above"
})
vim.keymap.set("n","<leader>sh","<cmd>split<CR>",{
    desc="Create horizontal split"
})
vim.keymap.set("n","<leader>sv","<cmd>vsplit<CR>",{
    desc="Create vertical split"
})
vim.keymap.set("n","<leader>se","<C-W>=",{
    desc="Make all splits equal in size"
})

-- fix required ----------------------------
vim.keymap.set("n","<C-S-Up>","<C-W>+",{
    desc="Increase height of current window"
})
vim.keymap.set("n","<C-S-Down>","<C-W>-",{
    desc="Decrease height of current window"
})
vim.keymap.set("n","<C-S-Left>","<C-W>>",{
    desc="Increase width of current window"
})
vim.keymap.set("n","<C-S-Right>","<C-W><",{
    desc="Decrease width of current window"
})
-------------------------------------------

-- Buffers
vim.keymap.set("n","<Tab>","<cmd>bn<CR>",{
    desc="Switch to next buffer"
})
vim.keymap.set("n","<S-Tab>","<cmd>bn<CR>",{
    desc="Switch to previous buffer"
})
vim.keymap.set("n","<leader>x","<cmd>bd<CR>",{
    desc="Delete current buffer/ Quit current buffer"
})


-- moving lines
vim.keymap.set("n","<A-j>","<cmd>m .+1<CR>==",{
    desc="Move the current line down"
})
vim.keymap.set("n","<A-k>","<cmd>m .-2<CR>==",{
    desc="Move the current line up"
})
vim.keymap.set("v","J",":m '>+1<CR>gv=gv",{
    desc="Move selection down"
})
vim.keymap.set("v","K",":m '<-2<CR>gv=gv",{
    desc="Move selection up"
})
