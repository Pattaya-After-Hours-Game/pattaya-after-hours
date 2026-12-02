#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
repo="$PWD"
scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT
export XDG_DATA_HOME="$scratch/data"
export XDG_CONFIG_HOME="$scratch/config"
export PATTAYA_BRAND_FIXTURE="$scratch"
godot_bin="${GODOT_BIN:-godot}"
mkdir -p "$scratch/legacy"
cat > "$scratch/legacy/project.godot" <<'CONFIG'
config_version=5
[application]
config/name="Pattaya After Hours"
CONFIG
ln -s "$repo/scripts" "$scratch/legacy/scripts"
ln -s "$repo/tests" "$scratch/legacy/tests"
"$godot_bin" --headless --path "$scratch/legacy" --script tests/branding_upgrade_check.gd -- --seed
"$godot_bin" --headless --path "$repo" --script tests/branding_upgrade_check.gd
