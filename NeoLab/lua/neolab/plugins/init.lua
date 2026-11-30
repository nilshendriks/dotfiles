-- All plugins are declared here, in one vim.pack.add call
vim.pack.add({
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/nvim-mini/mini.icons",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/b0o/incline.nvim",
  "https://github.com/folke/snacks.nvim",
})

-- One file per plugin group
require("neolab.plugins.colorscheme")
require("neolab.plugins.ui")
require("neolab.plugins.snacks")

-- Plugin keymaps last
require("neolab.plugins.keymaps")
