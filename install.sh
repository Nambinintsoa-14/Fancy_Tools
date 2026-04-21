#!/bin/bash
set -e

REPO_URL="https://github.com/Nambinintsoa-14/Fancy_Tools.git"
SRC_DIR=~/src/fancy_tools
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

add_if_missing() {
    grep -qF "$1" ~/.bashrc || echo "$1" >> ~/.bashrc
    echo "Configuré : $1"
}

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
cp ~/.bashrc ~/.bashrc.bak_$TIMESTAMP
echo "Sauvegarde : ~/.bashrc.bak_$TIMESTAMP"

add_if_missing "source $SCRIPT_DIR/.aliases"
add_if_missing "source $SCRIPT_DIR/fancy_functions.sh"
add_if_missing 'export PATH="$HOME/bin:$PATH"'

mkdir -p ~/bin

if [ ! -d "$SRC_DIR" ]; then
    mkdir -p ~/src
    git clone "$REPO_URL" "$SRC_DIR"
    echo "Dépôt cloné dans $SRC_DIR"
else
    echo "Dépôt déjà présent, clonage ignoré."
fi

if [ -f "$SCRIPT_DIR/bin/updateFancyTools" ]; then
    cp "$SCRIPT_DIR/bin/updateFancyTools" ~/bin/updateFancyTools
    chmod +x ~/bin/updateFancyTools
    echo "updateFancyTools copié dans ~/bin"
fi

echo "Installation terminée ! Tapez : source ~/.bashrc"
