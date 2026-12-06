# TODO

Live list (check off, reorder, add): https://claude.ai/artifact/4pWB7mGsYvtaMJgMQ5ZoVF

This file is a plain-text snapshot of that list. The artifact is the source of
truth; ask Claude to sync this file when you want it updated.

Last synced: 2026-12-06

## dotfiles

- [x] Remove herdr once fully on Rex
  - Brewfile, brew service in setup_finalize.sh, link in install.conf.yaml,
    herdr/ folder, herdr extension in pi-agent

## neovim (NeoNirusu)

- [ ] Formatting for Astro, Vue, TSX and HTMX (try dprint for Astro)
- [ ] Lint Astro and HTMX with markuplint + plugin
- [ ] Set up json-lsp (format, lint, completion, hover, color presentations)
- [ ] CSS linting (maybe stylelint?)
- [ ] Pick oxlint or biome for most linting
- [ ] Liquid linting: try curlylint
- [ ] Astro: linting, browserslist, try vim-astro
- [ ] MDX formatting
- [ ] Formatter for SVG, like HTML
- [ ] Try removing lazydev (new vim global way?)
- [ ] Check opencode: does it work with ollama?
- [ ] Find and replace in a modal
- [ ] Check typescript.nvim (archived, probably skip)
- [ ] Plugin ideas: HTML preview, close-buffers.nvim, pomodoro, toggle word
- [ ] Learn: swap "" to '' on a line, jump to end of { / block

## rex

- [ ] Put the rex CLI on PATH outside Rex terminals
  - It lives inside the Rex app bundle; Rex only adds it to PATH in its own terminals
