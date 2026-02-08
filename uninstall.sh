#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="${WD_BIN_DIR:-$HOME/.local/bin}"
TARGET="$BIN_DIR/wd"

if [[ -f "$TARGET" ]]; then
  rm "$TARGET"
  echo "Removed: $TARGET"
else
  echo "Not found: $TARGET"
fi
