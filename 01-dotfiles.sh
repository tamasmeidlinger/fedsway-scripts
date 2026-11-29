#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: 02-dotfiles (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

git clone "https://github.com/tamasmeidlinger/linux-dotfiles.git" "$HOME/linux-dotfiles"

cp -r "$DOTFILES_DIR/waybar" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/foot" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/dunst" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/rofi" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/wofi" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/sway" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/satty" "$CONFIG_DIR"
cp -r "$DOTFILES_DIR/mpv" "$CONFIG_DIR"

mkdir -p "$HOME/.local/bin/"
cp "$DOTFILES_DIR/localbin"* "$HOME/.local/bin/"

pkill waybar
waybar &
disown

swaymsg reload

echo "02-dotfilllles setup success" >>"$LOG_FILE"
