#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

export VITE_PREVIEW=true
npm --prefix frontend ci --no-audit --no-fund
npm --prefix frontend run build
exec python3 -m http.server 5173 --bind 127.0.0.1 --directory frontend/dist
