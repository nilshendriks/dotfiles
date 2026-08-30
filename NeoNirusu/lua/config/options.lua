-- line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Show which line your cursor is on
vim.opt.cursorline = true
vim.opt.scrolloff = 10 -- Minimal number of screen lines to keep above and below the cursor.
vim.opt.sidescrolloff = 8
vim.opt.wrap = false
vim.opt.cmdheight = 0
vim.opt.spelllang = { "en", "nl" }

-- tabs and spaces etc
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.smarttab = true

-- search settings
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.g.have_nerd_font = false

-- Visual settings
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.colorcolumn = "100"
vim.opt.showmatch = true
vim.opt.matchtime = 2
vim.o.showmode = false
vim.opt.conceallevel = 0
vim.opt.concealcursor = ""
vim.opt.completeopt = "menuone,noinsert,noselect"
vim.opt.pumheight = 10
vim.opt.pumblend = 10
vim.opt.winblend = 0
vim.opt.lazyredraw = false
vim.opt.redrawtime = 10000
vim.opt.maxmempattern = 20000
vim.opt.synmaxcol = 300

-- File Handling
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true

-- Non-blocking clipboard for Herdr / SSH
if os.getenv("SSH_TTY") or os.getenv("HERDR_ENV") then
    vim.g.clipboard = {
        name = "OSC 52 (Copy Only)",
        copy = {
            ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
            ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
        },
        paste = {
            -- NEVER query the terminal for OSC 52 paste over SSH/Herdr
            -- Returning an empty array prevents Neovim from locking up the TTY
            ["+"] = function()
                if vim.fn.executable("pbpaste") == 1 then
                    return vim.fn.systemlist("pbpaste")
                end
                return {}
            end,
            ["*"] = function()
                if vim.fn.executable("pbpaste") == 1 then
                    return vim.fn.systemlist("pbpaste")
                end
                return {}
            end,
        },
    }
end

vim.opt.clipboard:append("unnamedplus")

-- Fast, local-friendly clipboard config
-- if os.getenv("SSH_TTY") or os.getenv("HERDR_ENV") then
--     vim.g.clipboard = {
--         name = "OSC 52 (Copy) + Native (Paste)",
--         copy = {
--             ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
--             ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
--         },
--         paste = {
--             -- Use pbpaste or empty fallback so it NEVER queries the terminal via OSC 52
--             ["+"] = vim.fn.executable("pbpaste") == 1 and { "pbpaste" } or { "true" },
--             ["*"] = vim.fn.executable("pbpaste") == 1 and { "pbpaste" } or { "true" },
--         },
--     }
-- end
--
-- vim.opt.clipboard:append("unnamedplus")

vim.opt.encoding = "UTF-8"

-- don't set terminal title
vim.opt.title = false
vim.opt.titlestring = ""
vim.opt.titleold = ""

-- Enable break indent
vim.opt.breakindent = true

-- Save undo history
vim.opt.undofile = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Preview substitutions live, as you type!
vim.opt.inccommand = "split"

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm
vim.opt.confirm = true

-- time outs
vim.opt.ttimeoutlen = 1000

-- for harpoon
-- vim.opt.showtabline = 2
