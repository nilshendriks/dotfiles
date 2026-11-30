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

-- Search
opt.ignorecase = true
opt.smartcase = true

-- Files and command-line completion
opt.path:append("**")
opt.wildmode = "longest:full,full"
opt.wildignorecase = true
opt.wildignore:append({
  "*/.git/*",
  "*/node_modules/*",
  "*/dist/*",
  "*/build/*",
  "*/.next/*",
  "*/.astro/*",
  "*/vendor/*",
  "*/__pycache__/*",
  "*.pyc",
  ".DS_Store",
})

-- No swap/backup files, persistent undo
opt.swapfile = false
opt.backup = false
opt.writebackup = false
opt.undofile = true

-- Timeouts
opt.updatetime = 250
opt.timeoutlen = 300

-- Splits
opt.splitbelow = true
opt.splitright = true

-- Folds: Treesitter-based, start unfolded
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = ""
opt.foldlevel = 99
opt.foldlevelstart = 99
