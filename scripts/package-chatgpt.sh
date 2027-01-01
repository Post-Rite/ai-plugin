#!/usr/bin/env bash
# Checks that both plugins carry the same skills and version, then builds the ChatGPT ZIP.
set -euo pipefail
cd "$(dirname "$0")/.."

diff -r claude/skills chatgpt/skills || { echo "The skills differ. Copy the change to both folders." >&2; exit 1; }

version() { sed -n 's/^ *"version": "\(.*\)",*$/\1/p' "$1" | head -n 1; }
v="$(version chatgpt/plugin.json)"
[ -n "$v" ] && [ "$v" = "$(version claude/.claude-plugin/plugin.json)" ] || { echo "The versions differ." >&2; exit 1; }

mkdir -p dist
out="$PWD/dist/postrite-chatgpt-$v.zip"
rm -f "$out"
(cd chatgpt && zip -qrX "$out" plugin.json mcp.json assets skills)
echo "$out"
