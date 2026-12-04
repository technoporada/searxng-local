#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="${1:-$DIR/searxng}"
TARGET_DIR="$(realpath -m "$TARGET_DIR")"

if [ ! -x "$TARGET_DIR/start.sh" ]; then
  echo "Brak instalacji w: $TARGET_DIR"
  echo "Najpierw uruchom: $DIR/install_searxng.sh \"$TARGET_DIR\""
  exit 1
fi

exec "$TARGET_DIR/start.sh"
