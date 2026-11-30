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
