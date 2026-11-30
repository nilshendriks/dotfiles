-- Plugin keymaps, loaded after all plugin setup
local map = vim.keymap.set

-- Picker (snacks)
map("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "Find files" })
map("n", "<leader><space>", function()
  Snacks.picker.files()
end, { desc = "Find files" })
map("n", "<leader>/", function()
  Snacks.picker.grep()
end, { desc = "Grep" })
map("n", "<leader>sR", function()
  Snacks.picker.resume()
end, { desc = "Resume last picker" })
map("n", "<leader>,", function()
  Snacks.picker.buffers()
end, { desc = "Buffers" })
map("n", "<leader>sd", function()
  Snacks.picker.diagnostics()
end, { desc = "Diagnostics" })
map("n", "<leader>n", function()
  Snacks.picker.notifications()
end, { desc = "Notifications" })
map("n", "<leader>gd", function()
  Snacks.picker.git_diff()
end, { desc = "Git hunks" })

-- Dashboard (snacks)
map("n", "<leader>h", function()
  Snacks.dashboard.open()
end, { desc = "Dashboard" })
map("n", "<Home>", function()
  Snacks.dashboard.open()
end, { desc = "Dashboard" })

-- Key hints (which-key)
map("n", "<leader>?", function()
  require("which-key").show({ global = false })
end, { desc = "Keymaps for this buffer" })

-- File explorer (oil)
map("n", "<leader>e", function()
  require("oil").open_float(nil, { preview = {} })
end, { desc = "File explorer" })

-- LSP (Neovim built-ins: grn rename, gra code actions, grr references,
-- gri implementation, grt type definition, K hover; <C-k> signature via blink)
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("neolab_lsp_keymaps", { clear = true }),
  callback = function(ev)
    map(
      "n",
      "gd",
      vim.lsp.buf.definition,
      { buffer = ev.buf, desc = "Go to definition" }
    )
    map(
      "n",
      "gD",
      vim.lsp.buf.declaration,
      { buffer = ev.buf, desc = "Go to declaration" }
    )
  end,
})
map({ "n", "x" }, "<leader>lf", function()
  require("conform").format({ async = true })
end, { desc = "Format" })
map("n", "<leader>lr", function()
  Snacks.rename.rename_file()
end, { desc = "Rename file (update imports)" })
map("n", "<leader>li", "<Cmd>checkhealth vim.lsp<CR>", { desc = "LSP info" })
