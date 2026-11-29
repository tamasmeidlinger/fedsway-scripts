#!/bin/bash

set -e

LOG_FILE="$HOME/setup.log"

trap 'echo "--FAILED--: 00-essentials (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

sudo dnf install neovim git wofi

git config --global init.defaultBranch main
