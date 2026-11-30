-- Language servers (installed by Mason) and diagnostics
-- Per-server settings live in after/lsp/<server>.lua

require("mason").setup()
require("mason-tool-installer").setup({
  ensure_installed = {
    -- Language servers
    "astro-language-server",
    "basedpyright",
    "css-lsp",
    "emmet-language-server",
    "eslint-lsp",
    "html-lsp",
    "intelephense",
    "lua-language-server",
    "tailwindcss-language-server",
    "vtsls",
    -- Formatters
    "oxfmt",
    "prettier",
    "prettierd",
    "shfmt",
    "stylua",
  },
  auto_update = false,
  run_on_start = true,
})

-- All servers: file-rename support (completion capabilities come from blink.cmp)
vim.lsp.config("*", {
  capabilities = {
    workspace = {
      fileOperations = { didRename = true, willRename = true },
    },
  },
})

local servers = {
  "astro",
  "basedpyright",
  "cssls",
  "emmet_language_server",
  "eslint",
  "html",
  "intelephense",
  "lua_ls",
  "tailwindcss",
  "vtsls",
}
-- Shopify Liquid server comes with the Shopify CLI (not installed by Mason)
if vim.fn.executable("shopify") == 1 then
  table.insert(servers, "shopify_theme_ls")
end
vim.lsp.enable(servers)

-- Diagnostics
local sev = vim.diagnostic.severity
vim.diagnostic.config({
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  virtual_text = { spacing = 2, source = "if_many", prefix = "●" },
  signs = {
    text = {
      [sev.ERROR] = "󰅚 ",
      [sev.WARN] = "󰀪 ",
      [sev.INFO] = "󰋽 ",
      [sev.HINT] = "󰌶 ",
    },
  },
  float = { source = "if_many" },
})
