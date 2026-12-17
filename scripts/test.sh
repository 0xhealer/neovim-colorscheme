#!/usr/bin/env bash
# Run every package's headless test suite with the local nvim.
set -euo pipefail
cd "$(dirname "$0")/.."
for pkg in packages/*.nvim; do
  (cd "$pkg" && nvim --headless --clean --cmd "set rtp^=." -c "luafile tests/run.lua")
done
