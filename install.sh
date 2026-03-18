#!/usr/bin/env bash
set -e

SCRIPT_SRC="$(cd "$(dirname "$0")" && pwd)/cheatsheet"
BIN_DIR="$HOME/bin"
SHEETS_DIR="$HOME/Developer/cheatsheets"

# ── PyYAML check ──────────────────────────────────────────────────────────────
if ! python3 -c "import yaml" 2>/dev/null; then
  echo "Installing PyYAML..."
  pip install pyyaml
fi

# ── ~/bin ─────────────────────────────────────────────────────────────────────
mkdir -p "$BIN_DIR"
cp "$SCRIPT_SRC" "$BIN_DIR/cheatsheet"
chmod +x "$BIN_DIR/cheatsheet"
echo "Installed: $BIN_DIR/cheatsheet"

# ── Sheets dir ────────────────────────────────────────────────────────────────
mkdir -p "$SHEETS_DIR"
echo "Sheets dir: $SHEETS_DIR"

# ── PATH reminder ─────────────────────────────────────────────────────────────
if ! echo "$PATH" | grep -q "$BIN_DIR"; then
  echo ""
  echo "Note: $BIN_DIR is not in your PATH."
  echo "Add this to your ~/.zprofile or ~/.bashrc:"
  echo ""
  echo '  export PATH="$HOME/bin:$PATH"'
  echo ""
fi

echo "Done. Run: cheatsheet --help"
