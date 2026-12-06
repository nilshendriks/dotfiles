# TODO

Live list (check off, reorder, add): https://claude.ai/artifact/4pWB7mGsYvtaMJgMQ5ZoVF

This file is a plain-text snapshot of that list. The artifact is the source of
truth; ask Claude to sync this file when you want it updated.

Last synced: 2026-12-06

## dotfiles

- [x] Remove herdr once fully on Rex
  - Brewfile, brew service in setup_finalize.sh, link in install.conf.yaml,
    herdr/ folder, herdr extension in pi-agent
- [ ] Claude to give me the 101 on zprofile, zshrc etc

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

- [x] Put the rex CLI on PATH outside Rex terminals
  - It lives inside the Rex app bundle; Rex only adds it to PATH in its own terminals

## work

- [ ] On the Mac mini: link the henk-render and blender-export-glb CLIs into
      ~/.local/bin, then drop their PATH lines from zprofile
  - blender-export-glb lives in ~/Projects/cli-tools/blender-export-glb
- [ ] Move work-only bits out of dotfiles when at a work Mac
  - studio-henk zsh helpers, henk-render/henk-web SSH hosts

## cleanup

- [ ] Decide whether to uninstall Homebrew Ruby (nothing uses it as of Dec 2026)
