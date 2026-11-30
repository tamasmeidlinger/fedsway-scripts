#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"
SDDM_THEME_DIR="/usr/share/sddm/themes/catppuccin"
SDDM_CONFIG="/etc/sddm.conf"

trap 'echo "--FAILED--: 08-sddm-theme (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

sudo mkdir -p "$SDDM_THEME_DIR"
sudo cp "$SDDM_CONFIG" "$SDDM_CONFIG".bak

sudo cp "$DOTFILES_DIR/sddm-theme-catppuccin/"* "$SDDM_THEME_DIR"

sudo sed -i '/^\[Theme\]/a Current=catppuccin' /etc/sddm.conf
sudo sed -i '/^\[Theme\]/a ThemeDir=/usr/share/sddm/themes' /etc/sddm.conf

echo "08-sddm-theme setup success" >>"$LOG_FILE"
