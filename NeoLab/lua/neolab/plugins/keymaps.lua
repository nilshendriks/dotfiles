-- Plugin keymaps, loaded after all plugin setup
local map = vim.keymap.set

-- Picker (snacks)
map("n", "<leader>ff", function()
  Snacks.picker.files({ cwd = require("neolab.utils").project_root() })
end, { desc = "Find files" })
map("n", "<leader><space>", function()
  Snacks.picker.files({ cwd = require("neolab.utils").project_root() })
end, { desc = "Find files" })
map("n", "<leader>/", function()
  Snacks.picker.grep({ cwd = require("neolab.utils").project_root() })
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

-- Git
map("n", "<leader>gg", function()
  require("neolab.utils").lazygit.open()
end, { desc = "Lazygit" })
map("n", "<leader>gb", function()
  require("gitsigns").blame_line()
end, { desc = "Blame line" })
map("n", "<leader>gB", function()
  require("gitsigns").blame()
end, { desc = "Blame file" })
map("n", "<leader>gs", function()
  local gs = require("gitsigns")
  if #(gs.get_hunks() or {}) > 0 then
    gs.stage_buffer()
  else
    gs.reset_buffer_index()
  end
end, { desc = "Stage/unstage file" })
map("n", "<leader>gh", function()
  require("gitsigns").stage_hunk()
end, { desc = "Stage/unstage hunk" })
map("n", "<leader>go", function()
  require("neolab.utils").open_blamed_version()
end, { desc = "Open old version (from blame)" })
map("n", "<leader>gD", function()
  MiniDiff.toggle_overlay()
end, { desc = "Diff overlay" })
map("n", "<leader>gv", "<Cmd>CodeDiff<CR>", { desc = "Side-by-side diff" })
map(
  "n",
  "<leader>gf",
  "<Cmd>CodeDiff history %<CR>",
  { desc = "History of this file" }
)
map(
  "n",
  "<leader>gl",
  "<Cmd>CodeDiff history<CR>",
  { desc = "History of repo" }
)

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
