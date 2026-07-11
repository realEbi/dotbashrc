#!/usr/bin/env bash
# install.sh — symlink this repo's bashrc into place.
# Safe to re-run; backs up any existing ~/.bashrc once.

set -euo pipefail

DOTBASHRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.bashrc"
BACKUP="$HOME/.bashrc.pre-dotbashrc.bak"

echo "dotbashrc dir: $DOTBASHRC_DIR"

# Back up existing ~/.bashrc if it's a real file (not already our symlink)
if [ -e "$TARGET" ] && [ ! -L "$TARGET" ]; then
    echo "Backing up existing $TARGET -> $BACKUP"
    mv "$TARGET" "$BACKUP"
elif [ -L "$TARGET" ]; then
    echo "Removing existing symlink at $TARGET"
    rm "$TARGET"
fi

ln -s "$DOTBASHRC_DIR/bashrc" "$TARGET"
echo "Linked $TARGET -> $DOTBASHRC_DIR/bashrc"

# Create ~/.bashrc.local from the example template if it doesn't exist yet
if [ ! -f "$HOME/.bashrc.local" ]; then
    cp "$DOTBASHRC_DIR/bashrc.local.example" "$HOME/.bashrc.local"
    echo "Created $HOME/.bashrc.local from template (edit this per machine, it's gitignored)"
fi

echo "Done. Run: source ~/.bashrc"
