#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: 02-dotfiles (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

cp -r "$DOTFILES_DIR/nvim" "$CONFIG_DIR"

echo "02-dotfiles setup success" >>"$LOG_FILE"
