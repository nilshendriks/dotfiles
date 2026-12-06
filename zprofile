# PATH setup lives here (runs once per login shell; child shells inherit it).
# Keep only one copy of each PATH entry.
typeset -U path PATH

if [[ "$(uname -m)" == "arm64" ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  eval "$(/usr/local/bin/brew shellenv)"
fi

# Setting PATH for Python 3.14
# The original version is saved in .zprofile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.14/bin:${PATH}"
export PATH
export PATH="/opt/homebrew/bin:$PATH"

# n for node
export N_PREFIX="$HOME/.n"
export PREFIX="$N_PREFIX"

# Add Homebrew to $PATH
# Check architecture and add the appropriate Homebrew path
if [[ $(uname -m) == "arm64" ]]; then
	# Apple Silicon (M1/M2)
	export PATH="/opt/homebrew/bin:$PATH"
else
	# Intel Mac
	export PATH="/usr/local/bin:$PATH"
fi

# ADD LOCATIONS TO $PATH VARIABLE
# Set default path to ensure user binaries are included first
export PATH="$HOME/bin:$PATH"

# Python 3.13
export PATH="/opt/homebrew/opt/python@3.13/libexec/bin:$PATH"

# Include global npm binaries
export PATH="$PATH:$HOME/.npm-global/bin"

# Add Visual Studio Code (code)
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# n for node
export PATH="$PATH:$N_PREFIX/bin"
# try this one when there are conflicting node paths
# export PATH="$N_PREFIX/bin:$PATH"

# export PATH="/nix/store/0bijgrbc3m0s7vg8fgp7wbq74jd5wc17-php-with-extensions-8.2.22/bin:$PATH"

eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="/usr/local/bin:$PATH"

# PHP 8.3
export PATH="/opt/homebrew/opt/php@8.3/bin:$PATH"
export PATH="/opt/homebrew/opt/php@8.3/sbin:$PATH"

# Homebrew Ruby
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"

# ruby gems?
export GEM_BIN_PATH="$(gem env gemdir)/bin"
export PATH="$GEM_BIN_PATH:$PATH"

# node modules
export PATH="./node_modules/.bin:$PATH"

# go
# export GOPATH=$HOME/go
# export PATH=$PATH:$GOPATH/bin

# neovim lazyvim mason
export PATH="$HOME/.local/share/NirusuVim/mason/bin:$PATH"

# blender
export PATH="$PATH:/Applications/Blender.app/Contents/MacOS"

# rex CLI (ships inside Rex.app; only on PATH when Rex is installed)
REX_CLI_DIR="/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS"
[[ -x "$REX_CLI_DIR/rex" ]] && export PATH="$PATH:$REX_CLI_DIR"
unset REX_CLI_DIR

# henk-render repo
export PATH="$HOME/Projects/henk-render/bin:$PATH"

# go apps
export PATH="$PATH:$HOME/go/bin"

# transcribe-cli
export PATH="$HOME/Projects/transcribe-cli/bin:$PATH"

# ghostty-projects layout tool
export PATH="$HOME/dev/sh/ghostty-projects:$PATH"

# Added by LM Studio CLI tool (lms)
export PATH="$HOME/.lmstudio/bin:$PATH"

# Blender export tool
export PATH="$HOME/Projects/cli-tools/blender-export-glb:$PATH"

if [[ -f "$HOME/.local/bin/env" ]]; then
	. "$HOME/.local/bin/env"
fi
export PATH="$HOME/.local/bin:$PATH"
