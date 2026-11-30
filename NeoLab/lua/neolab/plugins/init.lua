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
  "https://github.com/stevearc/oil.nvim",
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "main",
  },
  "https://github.com/folke/todo-comments.nvim",
  "https://github.com/brenoprata10/nvim-highlight-colors",
})

-- One file per plugin group
require("neolab.plugins.colorscheme")
require("neolab.plugins.ui")
require("neolab.plugins.snacks")
require("neolab.plugins.explorer")
require("neolab.plugins.syntax")

-- Plugin keymaps last
require("neolab.plugins.keymaps")
