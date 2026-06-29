# System paths first.
path=(
  /usr/local/sbin
  /usr/local/bin
  /usr/sbin
  /usr/bin
  /sbin
  /bin
  $path
)

# User-local paths.
[ -d "$HOME/bin" ] && path=("$HOME/bin" $path)
[ -d "$HOME/.local/bin" ] && path=("$HOME/.local/bin" $path)

# Go development.
export GOPATH="${GOPATH:-$HOME/go}"
[ -d "$GOPATH/bin" ] && path=("$GOPATH/bin" $path)

# Node package manager globals.
[ -d "$HOME/.npm-global/bin" ] && path=("$HOME/.npm-global/bin" $path)
[ -d "$HOME/.yarn/bin" ] && path=("$HOME/.yarn/bin" $path)
[ -d "$HOME/.config/yarn/global/node_modules/.bin" ] && path=("$HOME/.config/yarn/global/node_modules/.bin" $path)

# Zig for Ghostty source builds on Linux.
[ -d "$HOME/opt/zig-0.15.2" ] && path=("$HOME/opt/zig-0.15.2" $path)

# Homebrew on Apple Silicon.
if [ -d "/opt/homebrew/bin" ]; then
  path=(/opt/homebrew/bin /opt/homebrew/sbin $path)
fi

# Homebrew on Intel Mac.
if [ -d "/usr/local/Homebrew/bin" ]; then
  path=(/usr/local/Homebrew/bin /usr/local/Homebrew/sbin $path)
fi

# Keep PATH unique and exported.
typeset -U path PATH
export PATH
