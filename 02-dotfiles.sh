#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: keyd (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR 

cp -r "$DOTFILES_DIR/waybar" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/foot" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/dunst" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/rofi" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/wofi" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/sway" "$CONFIG_DIR"

