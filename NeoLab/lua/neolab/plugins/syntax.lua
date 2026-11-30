-- Treesitter parsers, TODO highlights, color literals

-- Parsers (installed once, skipped when already present)
require("nvim-treesitter").install({
  -- Core
  "astro",
  "css",
  "html",
  "javascript",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "php",
  "python",
  "tsx",
  "typescript",
  -- Helpers (injected into other languages)
  "bash",
  "comment",
  "jsdoc",
  "luadoc",
  "query",
  "regex",
  "vim",
  "vimdoc",
  -- Styles & data
  "scss",
  "toml",
  "xml",
  "yaml",
  -- Git & config files
  "diff",
  "editorconfig",
  "git_config",
  "gitcommit",
  "gitignore",
  -- Templates
  "liquid",
  "svelte",
  "twig",
  "vue",
})

-- MDX: no parser of its own, highlight with markdown
vim.filetype.add({ extension = { mdx = "mdx" } })
vim.treesitter.language.register("markdown", "mdx")

-- Highlight + indent for every filetype that has a parser
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("neolab_treesitter", { clear = true }),
  desc = "Start Treesitter highlight and indent",
  callback = function(ev)
    if pcall(vim.treesitter.start, ev.buf) then
      vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

-- TODO/FIXME/NOTE/... highlights in comments
require("todo-comments").setup()

-- Color literals (#ff0000, rgb(), …); LSP document colors off to avoid doubles
require("nvim-highlight-colors").setup()
vim.lsp.document_color.enable(false)
