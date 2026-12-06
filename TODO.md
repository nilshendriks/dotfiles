# TODO

Live list (check off, reorder, add): https://claude.ai/artifact/4pWB7mGsYvtaMJgMQ5ZoVF

This file is a plain-text snapshot of that list. The artifact is the source of
truth; ask Claude to sync this file when you want it updated.

Last synced: 2026-12-06

## Open

- [ ] [work] On the Mac mini: link henk-render and blender-export-glb CLIs into
      ~/.local/bin, then drop their PATH lines from zprofile
  - blender-export-glb lives in ~/Projects/cli-tools/blender-export-glb
- [ ] [work] Move work-only bits out of dotfiles when at a work Mac
  - studio-henk zsh helpers, henk-render/henk-web SSH hosts
- [ ] [cleanup] Decide whether to uninstall Homebrew Ruby
  - Nothing uses it as of Dec 2026
- [ ] [workflow] Decide how to handle secrets and syncing across machines
      (e.g. .env.local)
- [ ] [workflow] Evaluate Syncthing for Documents, Notes and Blender, plus
      synctui/stui
- [ ] [work] On the work Mac: push the NeoNirusu Liquid stylesheet comment fix
  - Not on GitHub yet; do this before porting it to NeoLab
- [ ] [neolab] Port NeoNirusu's fix for commenting in Liquid files inside
      {% stylesheet %} blocks
  - After the work Mac push: pull, then port

## Done

- [x] [dotfiles] Remove herdr once fully on Rex
- [x] [rex] Put the rex CLI on PATH outside Rex terminals
- [x] [neovim] Try removing lazydev (closed: NeoLab already uses the official
      lua_ls + VIMRUNTIME setup; NeoNirusu stays as is)
- [x] [dotfiles] Claude to give me the 101 on zprofile, zshrc etc
