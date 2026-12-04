#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET_DIR="${1:-$DIR/searxng}"
TARGET_DIR="$(realpath -m "$TARGET_DIR")"
TARGET="$TARGET_DIR/venv/bin/python $TARGET_DIR/searx/webapp.py"

PIDS="$(pgrep -f "$TARGET" || true)"
if [ -z "$PIDS" ]; then
  echo "SearXNG nie działa (sprawdzany katalog: $TARGET_DIR)."
  exit 0
fi

echo "Zatrzymuję SearXNG ($PIDS)..."
echo "$PIDS" | xargs -r kill -- 2>/dev/null || true
sleep 1

STILL="$(pgrep -f "$TARGET" || true)"
if [ -n "$STILL" ]; then
  echo "$STILL" | xargs -r kill -9 -- 2>/dev/null || true
fi

echo "Zatrzymane."
