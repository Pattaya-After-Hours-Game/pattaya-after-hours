#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
godot_bin="${GODOT_BIN:-godot}"
expected="$(cat .godot-version)"
[[ "$($godot_bin --version)" == "$expected."* ]] || { echo "Godot $expected is required" >&2; exit 1; }
rm -rf dist/web
mkdir -p dist/web
"$godot_bin" --headless --editor --import --path . --quit
"$godot_bin" --headless --path . --export-release Web "$PWD/dist/web/index.html"
python3 tools/package-web.py
(cd dist/site && zip -q -FS -r ../PattayaAfterHours-web.zip .)
