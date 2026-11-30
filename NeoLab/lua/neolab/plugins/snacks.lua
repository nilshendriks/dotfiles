-- snacks.nvim: notifier, indent guides, status column, word highlighting
require("snacks").setup({
  notifier = { enabled = true },
  indent = { enabled = true },
  statuscolumn = { enabled = true },
  words = { enabled = true },
  scroll = { enabled = false },
})
