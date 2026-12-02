#!/usr/bin/env bash
# antigravity-switch installer: puts the script in ~/.local/bin.
#   curl -fsSL https://raw.githubusercontent.com/SaschaHeyer/antigravity-switch/main/install.sh | bash
#   ... | bash -s uninstall
set -euo pipefail
REPO="SaschaHeyer/antigravity-switch"
DIR="$HOME/.local/bin"
BIN="antigravity-switch"
SRC="${ANTIGRAVITY_SWITCH_SRC:-https://raw.githubusercontent.com/$REPO/main/$BIN}"

if [ "${1:-}" = uninstall ]; then
  rm -f "$DIR/$BIN" && echo "Removed $DIR/$BIN. Profiles (~/.antigravity-switch) were left alone."
  exit 0
fi

mkdir -p "$DIR"
case "$SRC" in
  http*) curl -fsSL "$SRC" -o "$DIR/$BIN" ;;
  *) cp "$SRC" "$DIR/$BIN" ;;
esac
chmod +x "$DIR/$BIN"
echo "Installed $DIR/$BIN"
case ":$PATH:" in
  *":$DIR:"*) ;;
  *) echo "Add it to your PATH:  echo 'export PATH=\"$DIR:\$PATH\"' >> ~/.zshrc && source ~/.zshrc" ;;
esac
command -v agy >/dev/null 2>&1 || [ -x "$DIR/agy" ] || echo "The Antigravity CLI isn't installed yet: https://antigravity.google"
echo
echo "Get started:"
echo "  antigravity-switch create work     # a new profile with its own login"
echo "  antigravity-switch work            # open agy with that account (sign in once)"
echo "  antigravity-switch app work        # the Antigravity app on that account"
