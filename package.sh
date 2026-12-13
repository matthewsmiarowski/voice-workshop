#!/usr/bin/env bash
# Builds one ZIP per skill in dist/, ready to upload to Claude.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p dist
for skill in skills/*/; do
  name="$(basename "$skill")"
  rm -f "dist/$name.zip"
  (cd skills && zip -rq "../dist/$name.zip" "$name" -x "*.DS_Store")
  echo "Built dist/$name.zip"
done
