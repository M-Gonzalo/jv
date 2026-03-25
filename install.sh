#!/usr/bin/env bash
# Install jv to ~/.local/bin

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_DIR="$HOME/.local/bin"

mkdir -p "$INSTALL_DIR"

# Symlink the script
ln -sf "$SCRIPT_DIR/bin/jv" "$INSTALL_DIR/jv"
chmod +x "$SCRIPT_DIR/bin/jv"

echo "✓ Installed jv → $INSTALL_DIR/jv"

# Check if ~/.local/bin is on PATH
if ! echo "$PATH" | tr ':' '\n' | grep -q "$HOME/.local/bin"; then
  # Detect shell config file
  SHELL_NAME="$(basename "$SHELL")"
  case "$SHELL_NAME" in
    zsh)  RC_FILE="$HOME/.zprofile" ;;
    bash) RC_FILE="$HOME/.bashrc" ;;
    *)    RC_FILE="$HOME/.profile" ;;
  esac

  if ! grep -q '.local/bin' "$RC_FILE" 2>/dev/null; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$RC_FILE"
    echo "✓ Added ~/.local/bin to PATH in $RC_FILE"
    echo "  Run: source $RC_FILE"
  else
    echo "⚠ ~/.local/bin found in $RC_FILE but not in current PATH"
    echo "  Run: source $RC_FILE"
  fi
else
  echo "✓ ~/.local/bin is already on PATH"
fi

# Check dependencies
if ! command -v jira &>/dev/null; then
  echo ""
  echo "⚠ jira-cli not found. Install it:"
  echo "  brew install ankitpokhrel/jira-cli/jira-cli"
fi

if ! command -v jq &>/dev/null; then
  echo ""
  echo "⚠ jq not found. Install it:"
  echo "  brew install jq"
fi

echo ""
echo "Done! Run: jv ISSUE-KEY"
