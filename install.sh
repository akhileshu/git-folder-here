#!/usr/bin/env bash
set -euo pipefail

INSTALL_DIR="${HOME}/.local/bin"
RAW_URL="${GIT_FOLDER_HERE_RAW_URL:-https://raw.githubusercontent.com/akhileshu/git-folder-here/main/git-folder-here}"

mkdir -p "$INSTALL_DIR"
curl -fsSL "$RAW_URL" -o "$INSTALL_DIR/git-folder-here"
chmod +x "$INSTALL_DIR/git-folder-here"

printf 'Installed to %s/git-folder-here\n' "$INSTALL_DIR"

case ":$PATH:" in
    *":$INSTALL_DIR:"*) ;;
    *) printf 'Add this to your shell config: export PATH="$HOME/.local/bin:$PATH"\n' ;;
esac
