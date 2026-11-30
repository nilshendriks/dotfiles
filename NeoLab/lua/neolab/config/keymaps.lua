-- Core keymaps (plugin keymaps live in neolab.plugins.keymaps)
local map = vim.keymap.set

-- Editing: don't overwrite the clipboard
map("n", "x", '"_x', { desc = "Delete char (no copy)" })
map({ "n", "x" }, "<leader>d", '"_d', { desc = "Delete (no copy)" })
map(
  { "n", "x" },
  "<leader>D",
  '"_D',
  { desc = "Delete to end of line (no copy)" }
)
map({ "n", "x" }, "<leader>c", '"_c', { desc = "Change (no copy)" })
map(
  { "n", "x" },
  "<leader>C",
  '"_C',
  { desc = "Change to end of line (no copy)" }
)
map({ "n", "x" }, "<leader>p", '"0p', { desc = "Paste last yank" })
map(
  { "n", "x" },
  "<leader>P",
  '"0P',
  { desc = "Paste last yank before cursor" }
)

-- Numbers and selection
map("n", "+", "<C-a>", { desc = "Increment number" })
map("n", "-", "<C-x>", { desc = "Decrement number" })
map("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Buffers
map("n", "<Tab>", "<Cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<Cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bo", function()
  require("neolab.utils").close_hidden_buffers()
end, { desc = "Close hidden buffers (skip unsaved)" })

-- Keep the cursor centered when jumping
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

-- Clear search highlight
map("n", "<Esc>", "<Cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Visual mode: move lines, keep selection when indenting
map(
  "x",
  "J",
  ":m '>+1<CR>gv=gv",
  { desc = "Move selection down", silent = true }
)
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })
map("x", ">", ">gv", { desc = "Indent (keep selection)" })
map("x", "<", "<gv", { desc = "Outdent (keep selection)" })

-- Incremental selection (built-in an / in: Treesitter, falls back to LSP)
-- Enter starts and grows the selection, Backspace shrinks it
map("n", "<CR>", function()
  if vim.bo.buftype ~= "" then
    -- quickfix, help, …: keep Enter's normal behavior
    vim.api.nvim_feedkeys(vim.keycode("<CR>"), "n", false)
    return
  end
  vim.api.nvim_feedkeys("v", "n", false)
  vim.api.nvim_feedkeys("an", "m", false)
end, { desc = "Start selection (code block)" })
map("x", "<CR>", "an", { remap = true, desc = "Grow selection" })
map("x", "<BS>", "in", { remap = true, desc = "Shrink selection" })

-- Save
map({ "n", "i" }, "<C-s>", "<Cmd>write<CR>", { desc = "Save file" })

-- Agentic coding: copy paths and code for pasting into Claude Code
local agent = require("neolab.utils").agent
map({ "n", "x" }, "<leader>yf", function()
  agent.copy_path(false)
end, { desc = "Copy relative path + line(s)" })
map({ "n", "x" }, "<leader>yp", function()
  agent.copy_path(true)
end, { desc = "Copy absolute path + line(s)" })
map("n", "<leader>yn", function()
  agent.copy_file("name")
end, { desc = "Copy file name" })
map("n", "<leader>yr", function()
  agent.copy_file("relative")
end, { desc = "Copy relative path" })
map("n", "<leader>ya", function()
  agent.copy_file("absolute")
end, { desc = "Copy absolute path" })
map("x", "<leader>yc", agent.copy_code_block, { desc = "Copy as code block" })
map("n", "<leader>j", agent.open_package_json, { desc = "Open package.json" })
