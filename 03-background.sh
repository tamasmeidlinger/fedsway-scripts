#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"
BACKGROUNDS_DIR="/usr/share/backgrounds"

trap 'echo "--FAILED--: 03-background (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

sudo cp "$DOTFILES_DIR/wallpapers/muci-ocsi-tamasm.png" "$BACKGROUNDS_DIR"

echo "03-background setup success" >>"$LOG_FILE"
