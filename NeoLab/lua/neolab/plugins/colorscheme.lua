-- Tokyo Night, transparent; follows the terminal (night when dark, day when light)
require("tokyonight").setup({
  style = "night",
  light_style = "day",
  transparent = true,
  styles = {
    comments = { italic = true },
    keywords = { italic = false, bold = true },
    functions = { italic = true, bold = true },
    variables = { italic = false, bold = false },
    sidebars = "transparent",
    floats = "transparent",
  },
})

-- Plain "tokyonight" follows vim.o.background, which Neovim detects from the terminal
vim.cmd.colorscheme("tokyonight")
