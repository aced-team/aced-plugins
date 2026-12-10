#!/usr/bin/env bash
# Build the ZIP to upload at https://platform.openai.com/plugins: plugin/ plus the listing icon.
# The icon lives outside plugin/ because Claude's directory refuses images in a plugin that isn't
# live yet. Writes dist/aced-openai.zip and prints its path.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

cp -R "$root/plugin/." "$stage/"
rm -rf "$stage/.claude-plugin"
cp -R "$root/assets" "$stage/assets"
find "$stage" -name .DS_Store -delete

mkdir -p "$root/dist"
out="$root/dist/aced-openai.zip"
rm -f "$out"
(cd "$stage" && zip -qr -X "$out" .)
echo "$out"
