#!/bin/bash

set -e

SCRIPTS_DEST="$HOME/fedsway-scripts"
LOG_FILE="$HOME/setup.log"

sudo dnf install git

mkdir -p "$SCRIPTS_DEST"

git clone https://github.com/tamasmeidlinger/fedsway-scripts.git "$SCRIPTS_DEST"

cd "$SCRIPTS_DEST"

# chmod 744 *

./00-essentials.sh
./01-dotfiles.sh
./02-keyd.sh
./03-background.sh
./04-neovim.sh
./05-nwg-look.sh
./06-ohmyp10k-1.sh
./07-ohmyp10k-2.sh
./08-sddm-theme.sh
