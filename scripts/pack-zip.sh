#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$root/dist"
rm -f "$root/dist/piloterr-skills.zip"
(cd "$root" && zip -r "dist/piloterr-skills.zip" skills)
echo "Wrote $root/dist/piloterr-skills.zip"
