#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="${WD_BIN_DIR:-$HOME/.local/bin}"
TARGET="$BIN_DIR/wd"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$BIN_DIR"
install -m 0755 "$SRC_DIR/wd" "$TARGET"

echo "Installed: $TARGET"
case ":$PATH:" in
  *":$BIN_DIR:"*)
    echo "PATH already contains $BIN_DIR"
    ;;
  *)
    echo "Add this to your shell config:"
    echo "  export PATH=\"$BIN_DIR:\$PATH\""
    ;;
esac
