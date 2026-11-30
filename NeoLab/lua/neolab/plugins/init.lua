-- Plugin hooks (must be registered before vim.pack.add)
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("neolab_pack", { clear = true }),
  desc = "Rebuild Treesitter parsers when nvim-treesitter updates",
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

-- All plugins are declared here, in one vim.pack.add call
vim.pack.add({
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/nvim-mini/mini.icons",
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/b0o/incline.nvim",
  "https://github.com/folke/snacks.nvim",
  "https://github.com/folke/which-key.nvim",
  "https://github.com/stevearc/oil.nvim",
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "main",
  },
  "https://github.com/folke/todo-comments.nvim",
  "https://github.com/brenoprata10/nvim-highlight-colors",
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/mason-org/mason.nvim",
  "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("1.*"),
  },
  "https://github.com/nvim-mini/mini.pairs",
  "https://github.com/nvim-mini/mini.surround",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/nvim-mini/mini.diff",
  "https://github.com/esmuellert/codediff.nvim",
  "https://github.com/linrongbin16/gitlinker.nvim",
})

-- One file per plugin group
require("neolab.plugins.colorscheme")
require("neolab.plugins.ui")
require("neolab.plugins.snacks")
require("neolab.plugins.explorer")
require("neolab.plugins.syntax")
require("neolab.plugins.lsp")
require("neolab.plugins.completion")
require("neolab.plugins.editing")
require("neolab.plugins.formatting")
require("neolab.plugins.git")

-- Plugin keymaps last
require("neolab.plugins.keymaps")
