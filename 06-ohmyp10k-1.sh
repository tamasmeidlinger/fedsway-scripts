#!/bin/bash

set -e

CONFIG_DIR="$HOME/.config"
DOTFILES_DIR="$HOME/linux-dotfiles/sway-fedora"
LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: 06-ohmyp10k-1 (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

# ohmyzsh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

echo "06-ohmyp10k-1 setup success" >>"$LOG_FILE"
