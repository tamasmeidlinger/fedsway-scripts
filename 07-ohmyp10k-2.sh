#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: 07-ohmyp10k-2 (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

# p10k
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"

# fzf-tab
git clone https://github.com/Aloxaf/fzf-tab ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/fzf-tab

# .zshrc
cp "$DOTFILES_DIR/zsh/.zshrc" "$HOME"

# p10k config
cp "$DOTFILES_DIR/p10k/.p10k.zsh" "$HOME"

echo "07-ohmyp10k-2 setup success" >>"$LOG_FILE"
