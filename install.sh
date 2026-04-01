#!/bin/bash
# Symlink dotfiles to ~/.config
DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
for dir in hypr waybar rofi kitty nvim; do
  if [ -d "$DOTFILES_DIR/$dir" ]; then
    ln -sfn "$DOTFILES_DIR/$dir" "$HOME/.config/$dir"
    echo "Linked $dir"
  fi
done
