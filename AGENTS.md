# AGENTS.md

## Overview
Personal macOS dotfiles, managed by Dotbot. The root `install` script links
everything with Dotbot (`install.conf.yaml`), then runs the setup scripts.

## Essential commands
- Install / bootstrap everything: `./install`
- Homebrew + `brew bundle --upgrade` from `Brewfile`: `./setup_homebrew.sh`
- Node via `n` plus global npm packages: `./setup_node.sh`
- SSH key (creates `~/.ssh/id_ed25519` if missing): `./setup_ssh.sh`
- Finalize (Rex check, window App Shortcuts, Karabiner): `./setup_finalize.sh`

## What `./install` does, in order
1. Dotbot: create dirs, link configs (see `install.conf.yaml`).
2. `setup_homebrew.sh`, `setup_node.sh`, `setup_ssh.sh`, `setup_finalize.sh`.
3. Starts Karabiner if it isn't running.
4. LM Studio: installs the `lms` CLI if missing, loads the Qwen model, starts
   the local server on port 1234.

## Repository layout
- Shell: `zprofile` (all PATH setup), `zshrc` (interactive shell), `zshenv`
  (`exists()` helper), `zsh/plugins/`.
- Terminal: Rex (`rex/init.lua`, linked to `~/.config/rex`); Ghostty
  (`ghostty/config`) as a backup.
- Neovim:
  - `NeoLab/` — new config for Neovim 0.12+ (`vim.pack`), alias `nl`.
  - `NeoNirusu/` — lazy.nvim config, alias `nn`.
- Keyboard: `karabiner/` (caps lock → hyper, hyper+t Rex, hyper+, Rex quick
  terminal). Window tiling on hyper+F/H/L is set as App Shortcuts in
  `setup_finalize.sh`.
- Other app configs: `popclip/`, `crush/`, `pi-agent/`, `ssh_config`,
  `gitconfig`, `.editorconfig`, `screensavers/`, `images/wallpapers/`.
- Python: Homebrew `python@3.14`; projects use `uv` venvs.
- `dotbot/`: Dotbot submodule.

## Conventions
- Shell scripts are mostly zsh and use `exists()` from `zshenv`.
- Commits go on a branch (e.g. `chore/cleanup`); don't push unless asked.

## Dotbot submodule (development)
From `dotbot/DEVELOPMENT.md`: `hatch test`, `hatch run types:check`, `hatch fmt`.
