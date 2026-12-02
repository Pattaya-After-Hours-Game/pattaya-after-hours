#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
# dist/site must be the tested portable web release, not an arbitrary game export.
[[ -f dist/site/build.json ]] || { echo 'Build or unpack the tested web release first.' >&2; exit 1; }
export CLOUDFLARE_ACCOUNT_ID=d4d0853fa7c000fb4081b97fe40aea36
branch="${1:-preview}"
if [[ "$branch" != main && "$branch" != preview ]]; then echo 'Use preview or main.' >&2; exit 1; fi
npx --yes wrangler@4.86.0 whoami > /dev/null
python3 tools/cloudflare-history.py
python3 tools/package-cloudflare.py --history dist/deployment-history.json
commit="$(python3 -c 'import json; print(json.load(open("dist/site/build.json"))["commit"])')"
npx --yes wrangler@4.86.0 pages deploy dist/cloudflare \
  --project-name farm-brb-pattaya-kings --branch "$branch" \
  --commit-hash "$commit" --commit-message 'Pattaya Kings landing page and browser game'
