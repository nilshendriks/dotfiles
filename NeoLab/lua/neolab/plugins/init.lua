-- All plugins are declared here, in one vim.pack.add call
vim.pack.add({
  "https://github.com/folke/tokyonight.nvim",
})

-- One file per plugin group
require("neolab.plugins.colorscheme")

-- Plugin keymaps last
require("neolab.plugins.keymaps")
