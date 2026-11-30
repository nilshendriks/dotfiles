-- oil.nvim: file explorer as an editable buffer, replaces netrw
require("oil").setup({
  default_file_explorer = true,
  float = {
    max_width = 0.8,
    max_height = 0.8,
    preview_split = "right",
  },
  keymaps = {
    ["q"] = { "actions.close", mode = "n" },
  },
})
