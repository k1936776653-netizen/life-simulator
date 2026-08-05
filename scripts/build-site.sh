#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_DIR="${1:-$ROOT_DIR/_site}"
EXPECTED_SHA256="026bb94e774aa4c6a8f0140efbaed1364d01349524f2bcd360c6f19fb4b3b96d"

rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

cat "$ROOT_DIR"/src/site.html.gz.b64.part* \
  | tr -d '\r\n[:space:]' \
  | base64 --decode \
  | gzip --decompress \
  > "$OUTPUT_DIR/index.html"

printf '%s  %s\n' "$EXPECTED_SHA256" "$OUTPUT_DIR/index.html" | sha256sum --check --status
cp "$OUTPUT_DIR/index.html" "$OUTPUT_DIR/standalone.html"
touch "$OUTPUT_DIR/.nojekyll"

printf 'Built %s\n' "$OUTPUT_DIR/index.html"
printf 'SHA-256: %s\n' "$EXPECTED_SHA256"
