#!/bin/bash

set -e

DEST_DIR="$HOME/keyd"
CONFIG_DIR="/etc/keyd"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: 01-keyd (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

mkdir -p "$DEST_DIR"

git clone https://github.com/rvaiya/keyd "$DEST_DIR"
cd "$DEST_DIR"
make && sudo make install
sudo systemctl enable --now keyd

cd "$HOME"

sudo cp "$DOTFILES_DIR/keyd/"* "$CONFIG_DIR"
sudo keyd reload

echo "01-keyd setup success" >>"$LOG_FILE"
