-- Editor options
local opt = vim.opt

-- Basics
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.iskeyword:append("-")

-- Indentation: 2 spaces
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2

-- Buffer look
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.signcolumn = "yes"
opt.laststatus = 3

-- Floats and popups
opt.winborder = "rounded"
opt.pumheight = 10
opt.pummaxwidth = 60
