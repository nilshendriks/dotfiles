-- Formatting (conform.nvim): format on save, toggle with :FormatToggle

-- Web files: oxfmt when the project has its own oxfmt config,
-- otherwise prettierd, falling back to prettier
local function web(bufnr)
  if vim.fs.root(bufnr, { ".oxfmtrc.json", ".oxfmtrc.jsonc" }) then
    return { "oxfmt" }
  end
  return { "prettierd", "prettier", stop_after_first = true }
end

local prettier = { "prettierd", "prettier", stop_after_first = true }

require("conform").setup({
  formatters_by_ft = {
    css = web,
    html = web,
    javascript = web,
    javascriptreact = web,
    json = web,
    jsonc = web,
    less = web,
    markdown = web,
    scss = web,
    typescript = web,
    typescriptreact = web,
    vue = web,
    yaml = web,
    -- oxfmt doesn't handle these
    astro = prettier,
    svelte = prettier,
    -- Other
    lua = { "stylua" },
    sh = { "shfmt" },
    bash = { "shfmt" },
  },
  default_format_opts = { lsp_format = "fallback" },
  format_on_save = function()
    if vim.g.autoformat == false then
      return
    end
    return { timeout_ms = 1000, lsp_format = "fallback" }
  end,
})
