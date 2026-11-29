#!/bin/bash

set -e

SCRIPTS_DEST="$HOME/fedsway-scripts"

trap 'echo "--FAILED--: 02-dotfiles (line: $LINENO, exit: $?)" >> "$LOG_FILE"' ERR

mkdir -p "$SCRIPTS_DEST"

git clone https://github.com/tamasmeidlinger/fedsway-scripts.git "$SCRIPTS_DEST"

cd "$SCRIPTS_DEST"

echo "02-dotfiles setup success" >>"$LOG_FILE"
