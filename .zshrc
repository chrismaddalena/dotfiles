# Compatibility shim for tools that expect a repo-level .zshrc.
# The canonical shell config lives in zsh/zshrc and is what installers link.

DOTFILES="${DOTFILES:-${${(%):-%N}:A:h}}"

if [ -f "$DOTFILES/zsh/zshrc" ]; then
  source "$DOTFILES/zsh/zshrc"
fi
