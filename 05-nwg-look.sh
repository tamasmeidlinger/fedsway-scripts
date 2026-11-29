#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"
NWG_DIR="$HOME/nwg-look"

trap 'echo "--FAILED--: 05-nwg-look (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

mkdir -p "$NWG_DIR"

git clone https://github.com/nwg-piotr/nwg-look.git "$NWG_DIR"

cd "$NWG_DIR"

make build && sudo make install

echo "05-nwg-look setup success" >>"$LOG_FILE"
