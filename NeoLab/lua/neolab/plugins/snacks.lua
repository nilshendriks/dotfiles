-- snacks.nvim: dashboard, notifier, indent guides, status column, word highlighting, picker
require("snacks").setup({
  dashboard = {
    enabled = true,
    preset = {
      header = [[
███╗   ██╗███████╗ ██████╗ ██╗      █████╗ ██████╗
████╗  ██║██╔════╝██╔═══██╗██║     ██╔══██╗██╔══██╗
██╔██╗ ██║█████╗  ██║   ██║██║     ███████║██████╔╝
██║╚██╗██║██╔══╝  ██║   ██║██║     ██╔══██║██╔══██╗
██║ ╚████║███████╗╚██████╔╝███████╗██║  ██║██████╔╝
╚═╝  ╚═══╝╚══════╝ ╚═════╝ ╚══════╝╚═╝  ╚═╝╚═════╝
]],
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
