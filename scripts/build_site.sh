#!/usr/bin/env bash
# Assemble the static site for the Cloudflare Worker into dist/.
# Usage: scripts/build_site.sh [version]   (version defaults to the current commit)
set -euo pipefail
cd "$(dirname "$0")/.."

version="${1:-$(git rev-parse --short HEAD)}"
out=dist/kiezerskaart

rm -rf dist
mkdir -p "$out/data/processed"
# Version the data URLs so browsers never combine a new page with cached old data.
sed -E "s#(src=\"data/processed/[a-z_]+\.js)\"#\1?v=${version}\"#g" kaart.html > "$out/index.html"
grep -q "?v=${version}" "$out/index.html"
# Only the public data files: party data (partij_*) may exist locally but is never published.
cp data/processed/data.js data/processed/afdelingen.js "$out/data/processed/"
echo "built dist/ (version ${version})"
