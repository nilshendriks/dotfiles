-- Git: signs and blame (gitsigns), diff overlay (mini.diff),
-- side-by-side diffs (codediff), GitHub links (gitlinker)

require("gitsigns").setup()

require("mini.diff").setup({
  mappings = {
    -- same keys as codediff.nvim
    goto_next = "]c",
    goto_prev = "[c",
  },
})

require("codediff").setup({
  explorer = {
    width = 50,
    auto_open_on_cursor = true,
    view_mode = "tree",
    line_stats = { enabled = true },
  },
  diff = {
    -- compact mode: only changed regions plus some context
    compact = true,
    compact_context_lines = 8,
    compact_sync_folds = true,
  },
})

-- :GitLink copies a GitHub URL for the current line or selection
require("gitlinker").setup()
