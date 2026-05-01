#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ -f /workspace/.shipduck/runtime.env ]; then
  # shellcheck disable=SC1091
  source /workspace/.shipduck/runtime.env
fi

HOST="${HOST:-0.0.0.0}"
PORT="${PORT:-${PREVIEW_PORT:-7567}}"

if command -v python3 >/dev/null 2>&1; then
  exec python3 -m http.server "$PORT" --bind "$HOST"
fi

exec python -m SimpleHTTPServer "$PORT"
