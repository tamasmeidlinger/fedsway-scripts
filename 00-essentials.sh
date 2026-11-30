#!/bin/bash

set -e

LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: 00-essentials (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

sudo dnf upgrade --refresh

# git went to setup.sh

sudo dnf install \
  neovim wofi papirus-icon-theme \
  cascadia-fonts-all fontawesome-7-free-fonts \
  golang zsh fzf adw-gtk3-theme \
  gtk3-devel fd-find ripgrep lazygit

git config --global init.defaultBranch main

echo "00-essentials setup success" >>"$LOG_FILE"
