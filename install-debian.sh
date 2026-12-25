#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -z "${DOTFILES:-}" ] || [ ! -f "$DOTFILES/zsh/zshrc" ]; then
  DOTFILES="$SCRIPT_DIR"
fi

mkdir -p "$HOME/.config"
mkdir -p "$HOME/.config/ghostty"

backup_if_exists() {
  local target="$1"

  if [ -e "$target" ] && [ ! -L "$target" ]; then
    mv "$target" "$target.backup.$(date +%Y%m%d%H%M%S)"
  fi
}

backup_if_exists "$HOME/.zshrc"
backup_if_exists "$HOME/.gitconfig"
backup_if_exists "$HOME/.gitignore_global"
backup_if_exists "$HOME/.config/starship.toml"
backup_if_exists "$HOME/.config/ghostty/config.ghostty"

ln -sf "$DOTFILES/zsh/zshrc" "$HOME/.zshrc"
ln -sf "$DOTFILES/git/gitconfig" "$HOME/.gitconfig"
ln -sf "$DOTFILES/git/gitignore_global" "$HOME/.gitignore_global"
ln -sf "$DOTFILES/starship/starship.toml" "$HOME/.config/starship.toml"
ln -sf "$DOTFILES/ghostty/config.linux.ghostty" "$HOME/.config/ghostty/config.ghostty"

echo "Dotfiles installed."
echo "Restart your terminal or run: source ~/.zshrc"
