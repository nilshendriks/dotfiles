# NeoLab — spec

A modern Neovim (0.12+) config: built-in features first, plugins only when they clearly add value.
Inspired by craftzdog's "Effective Neovim setup for agentic coding towards 2027"
(https://www.devas.life/effective-neovim-setup-for-agentic-coding-towards-2027/), rewritten for my own setup.

This file is the source of truth. The agent writes the Lua; I describe what I want and why.

---

## How to work with this spec (rules for the agent)

- Implement **only the step I name** (e.g. "do step 1.3"). Add nothing beyond it.
- Read the whole spec first, but only change what the named step asks for.
- After a step, run light checks only:
  - `NVIM_APPNAME=NeoLab nvim --headless +qa` starts without errors
  - new keymaps exist (`:verbose map <key>`)
- Don't build test projects and don't try to drive the UI. I check the behavior myself after `:restart`.
- Don't touch other configs in my dotfiles (NeoNirusu, Rex, etc.).
- When a step is done: tell me what changed and which files, then stop. I review the diff and commit.
- If something in a step is unclear or marked **OPEN**, ask me instead of guessing.

## Context

- Config lives in `~/dotfiles/NeoLab`, linked to `~/.config/NeoLab` by Dotbot.
- Started with `NVIM_APPNAME=NeoLab nvim` (alias `nl`). My daily config is NeoNirusu (`nn`, also `$EDITOR`) — leave it alone.
- macOS (Apple Silicon), zsh, terminal is Rex. Agent runs in a separate Rex tab, so `:restart` in Neovim doesn't kill it.
- Font: JetBrainsMono Nerd Font.

---

## 0. Prerequisites (check only, don't install anything without asking)

- 0.1 Neovim 0.12 or newer (`vim.pack`, `vim.lsp.enable`, new message UI).
- 0.2 CLI tools: git, tree-sitter CLI + C compiler, curl, tar, node/npm, ripgrep, fd, lazygit. git-delta (in Brewfile).
- 0.3 Nerd Font installed (JetBrainsMono Nerd Font — already in Brewfile).
- 0.4 Plugin lock file (`nvim-pack-lock.json`): **commit it** (Neovim's recommendation; craftzdog ignores it).

## 1. Foundation

- 1.1 Layout
  - Entry: `init.lua` — enable the fast module loader (`vim.loader`), then load utils, then config, then plugins, in that order.
  - All custom Lua under one namespace: `lua/neolab/` with
    - `utils/` — shared helpers, exposed via `utils/init.lua`
    - `config/` — `options`, `keymaps`, `autocmds`, `commands`, `workarounds`
    - `plugins/` — `init.lua` declares all plugins in **one** `vim.pack.add` call, then loads one file per plugin group; plugin keymaps in a separate file loaded last
  - Per-server LSP overrides in `after/lsp/<server>.lua`.
  - Lua: 2-space indentation, formatted with stylua (settings come from `.editorconfig`).
  - Keep the existing README.md.
- 1.2 Leader and basics: Space as leader, `\` as local leader. Mouse on (craftzdog: off). System clipboard. 2-space indents. Hyphens count as part of a word.
- 1.3 Buffer look: hybrid (relative + absolute) line numbers, cursor line, scroll margins, sign column always on, no `~` after the end of a buffer, one global statusline, rounded borders on floats, sensible popup sizes.
- 1.4 Search, files, undo: smart case, recursive `:find`, command-line completion with ignore rules, no swap/backup files, persistent undo, snappier timeouts.
- 1.5 Splits and folds: new splits below and to the right; Treesitter-based folds, starting unfolded.
- 1.6 Messages: enable the new (experimental) message UI — short messages in a corner popup, long output in a pager, floating command line.
- 1.7 Autocmds: briefly highlight yanked text; cursor line only in the active window.
- 1.8 Core keymaps: from craftzdog — `x` without copying, `<leader>d/D/c/C` black-hole delete/change, `<leader>p/P` paste last yank, `+`/`-` increment/decrement, `Ctrl-a` select all. From NeoNirusu — `Ctrl-h/j/k/l` window moves, Tab/Shift-Tab cycle buffers, centered `n`/`N`/`Ctrl-d`/`Ctrl-u`, Esc clears search, visual `J`/`K` move lines, `>`/`<` keep selection, `Ctrl-s` saves. Not taken: craftzdog's `s`-window keys, `te`, Tab for tabs.
- 1.9 One keymap that closes hidden buffers, skipping unsaved ones: `<leader>bo` (craftzdog uses `<leader>bd`, but that closes the current buffer in NeoNirusu).

## 2. Look and feel

- 2.1 Colorscheme: **Tokyo Night**, transparent background. Follow the terminal: `night` when dark, `day` when light (plain `colorscheme tokyonight`, `style = "night"`, `light_style = "day"`) — same as NeoNirusu.
- 2.2 Icons: mini.icons, also standing in for the nvim-web-devicons API.
- 2.3 Tabline: custom, no plugin. Only shown with 2+ tabs; styled tabs, truncation, unsaved marker.
- 2.4 Statusline: lualine — mode, branch, project root, filetype, macro recording, diagnostics, git counts, progress, position.
- 2.5 Window labels: incline.nvim — filename in each window's corner, hidden when the cursor is near it.
- 2.6 snacks.nvim: dashboard (start screen with NEOLAB header, like NeoNirusu), notifier, indent guides, status column, word highlighting. Smooth scroll off. `<leader>h` / `<Home>` reopen the dashboard (like NeoNirusu).
- 2.7 which-key (modern preset, like NeoNirusu): shows the keys that follow a prefix like `<leader>`, with group names; `<leader>?` shows this buffer's keymaps.

## 3. Navigating

- 3.1 Picker (snacks): files (incl. hidden), live grep, resume last picker, buffers, diagnostics, notifications, git hunks. Keys from NeoNirusu: `<leader>ff` / `<leader><space>` files, `<leader>/` grep, `<leader>sR` resume, `<leader>,` buffers, `<leader>sd` diagnostics, `<leader>n` notifications, `<leader>gd` git hunks (craftzdog's `;` keys not taken).
- 3.2 File explorer: oil.nvim replaces netrw; opens as a centered float with preview, simple navigation keys; opened with `<leader>e` like NeoNirusu (craftzdog: `sf`).

## 4. Syntax

- 4.1 Treesitter (main branch): a fixed list of parsers — core (html, css, js, ts, tsx, json, lua, markdown, python, php, astro) + helpers, styles & data (scss, yaml, toml, xml; jsonc uses the json parser), git & config files, templates (twig, liquid, vue, svelte). MDX highlighted with the markdown parser (no plugin). Enable highlight + indent per filetype when a parser exists. Rebuild parsers when plugins update (`PackChanged`).
- 4.2 Small highlights: todo-comments; nvim-highlight-colors for color literals, with LSP document colors off to avoid doubles.
- 4.3 Incremental selection (like NeoNirusu): Enter starts and grows the selection to the surrounding code block, Backspace shrinks it. Uses Neovim's built-in `an` / `in` (Treesitter, LSP fallback), no plugin. Enter keeps its normal behavior in special buffers (quickfix, help).

## 5. Code smarts

- 5.1 Language servers via Mason + mason-tool-installer, no auto-updates: lua_ls, vtsls, cssls, html, basedpyright, eslint, tailwindcss, astro, intelephense, emmet_language_server, shopify_theme_ls (only when the Shopify CLI is installed). Add file-rename support to all servers.
- 5.2 Diagnostics: underlined, not updated while typing, sorted by severity, inline messages, gutter icons.
- 5.3 Per-server settings: one file per server in `after/lsp/`.
- 5.4 Completion: blink.cmp with LSP capabilities, auto-brackets, colored menu items, ghost text off, command-line completion.
- 5.5 Pairs: mini.pairs with defaults.
- 5.6 Formatting: conform.nvim — format on save with timeout and LSP fallback; per-filetype formatter chains (prettierd → prettier for web, stylua for Lua, shfmt for shell); a toggle command (`:FormatToggle`). oxfmt only when the project has its own `.oxfmtrc.json` (like craftzdog), otherwise prettierd → prettier.
- 5.7 LSP keymaps: Neovim built-ins (`grn` rename, `gra` code actions, `grr` references, `gri` implementation, `grt` type definition, `K` hover) + `gd` definition, `gD` declaration, `<C-k>` signature (insert), `<leader>lf` format, `<leader>lr` rename file (updating imports), `<leader>li` LSP info. (`<leader>c` is taken by 1.8.)
- 5.8 Surround: mini.surround with NeoNirusu keys — `sa` add, `sd` delete, `sr` replace, `sf` / `sF` find, `sh` highlight, `sn` lines to search; `t` works on HTML tags (`saiwt`, `sdt`, `srtt`).

## 6. Git

- 6.1 gitsigns: signs, blame, stage hunks, open old versions of a file.
- 6.2 Diff overlay: mini.diff, official version (not craftzdog's `feat/grouping` fork); `]c` / `[c` next/previous change.
- 6.3 Diff view: codediff.nvim — side-by-side diffs, file history, compact mode.
- 6.4 lazygit in a float (via snacks), theme synced; key to open a selected file in the window it came from.
- 6.5 gitlinker: command to copy a GitHub URL for the current line or selection.
- 6.6 Git keys: `<leader>gg` lazygit, `<leader>gb` / `<leader>gB` blame line/file, `<leader>gs` / `<leader>gh` stage file/hunk, `<leader>go` old version, `<leader>gd` hunks picker, `<leader>gD` overlay, `<leader>gv` side-by-side diff, `<leader>gf` / `<leader>gl` file/repo history. (craftzdog's `<leader>d…` diff keys clash with 1.8.)

## 7. AI

- 7.1 No inline AI suggestions — I mostly use agents (Claude Code). (craftzdog: copilot.lua; NeoNirusu: neocodeium.) Can be added later.

## 8. Agentic coding

- 8.1 Copy paths: keys to copy the current file path, relative or absolute, with `#L<line>` (craftzdog: `<leader>yf` / `<leader>yp`). Also without line number: `<leader>yn` file name, `<leader>yr` relative path, `<leader>ya` absolute path.
- 8.2 Helpers: in visual mode, `<leader>yc` copies the selection as a Markdown code block for pasting into Claude Code: a `path#Lstart-Lend` line (relative to the project root), then a fenced block with the language. `<leader>j` opens the nearest `package.json` in a large float.

## Parked — NeoNirusu things not (yet) in NeoLab

Decide after using NeoLab for a while. Built-in / craftzdog alternatives in brackets.

- Explorer sidebar (oil float instead)
- Harpoon (built-in file marks `mA` / `'A`, or the buffer picker)
- trouble (quickfix list `:copen`, diagnostics picker `<leader>sd`)
- Smart find on `<leader><space>` (snacks `smart` picker, one-line change)

Decided against: session restore. Rex keeps Neovim running, and after a reboot I just start it fresh.

---

## Progress

| Step | Status |
|------|--------|
| 0 | done |
| 1.1 – 1.9 | done |
| 2.1 – 2.7 | done |
| 3.1 – 3.2 | done |
| 4.1 – 4.3 | done |
| 5.1 – 5.8 | done |
| 6.1 – 6.6 | done |
| 7.1 | done (none) |
| 8.1 – 8.2 | done |
