-- Autocommands
local group = vim.api.nvim_create_augroup("neolab", { clear = true })

-- Briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  desc = "Highlight yanked text",
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Cursor line only in the active window
-- (only restores it in windows that had it, so floats stay untouched)
vim.api.nvim_create_autocmd("WinLeave", {
  group = group,
  desc = "Hide cursor line in inactive window",
  callback = function()
    if vim.wo.cursorline then
      vim.w.neolab_cursorline = true
      vim.wo.cursorline = false
    end
  end,
})
vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
  group = group,
  desc = "Show cursor line in active window",
  callback = function()
    if vim.w.neolab_cursorline then
      vim.w.neolab_cursorline = nil
      vim.wo.cursorline = true
    end
  end,
})
