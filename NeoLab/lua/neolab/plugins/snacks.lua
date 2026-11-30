-- snacks.nvim: dashboard, notifier, indent guides, status column, word highlighting, picker
-- Dashboard header (every line the same width, so it stays aligned)
local header = table.concat({
  "███╗   ██╗███████╗ ██████╗ ██╗      █████╗ ██████╗ ",
  "████╗  ██║██╔════╝██╔═══██╗██║     ██╔══██╗██╔══██╗",
  "██╔██╗ ██║█████╗  ██║   ██║██║     ███████║██████╔╝",
  "██║╚██╗██║██╔══╝  ██║   ██║██║     ██╔══██║██╔══██╗",
  "██║ ╚████║███████╗╚██████╔╝███████╗██║  ██║██████╔╝",
  "╚═╝  ╚═══╝╚══════╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═════╝ ",
}, "\n")

require("snacks").setup({
  dashboard = {
    enabled = true,
    preset = { header = header },
    -- No "startup" section: it reads lazy.nvim's stats, and NeoLab uses vim.pack
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
    },
  },
  notifier = { enabled = true },
  indent = { enabled = true },
  statuscolumn = { enabled = true },
  words = { enabled = true },
  scroll = { enabled = false },
  picker = {
    enabled = true,
    sources = {
      files = { hidden = true },
    },
  },
})
