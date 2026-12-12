#!/usr/bin/env bash
# Run inside a project: bash <(curl -fsSL https://raw.githubusercontent.com/19Vik19/ai-setup/main/install.sh) [plugin ...]
# Registers the ai-setup marketplace for this project only (local scope, auto-update on)
# and installs the given plugins locally. Without plugins: pick them in /plugin afterwards.
# Safe to run again.
set -euo pipefail
command -v claude >/dev/null || { echo "claude CLI not found" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq not found" >&2; exit 1; }
cd "$(git rev-parse --show-toplevel 2>/dev/null || pwd)" # Claude Code writes local settings at the repo root

f=.claude/settings.local.json
jq -e '.extraKnownMarketplaces["ai-setup"]' "$f" >/dev/null 2>&1 \
  || claude plugin marketplace add 19Vik19/ai-setup --scope local
jq '.extraKnownMarketplaces["ai-setup"].autoUpdate = true' "$f" > "$f.tmp" && mv "$f.tmp" "$f"

for p in "$@"; do claude plugin install "$p@ai-setup" --scope local; done

if git rev-parse --git-dir >/dev/null 2>&1 && ! git check-ignore -q "$f"; then
  echo "WARNING: $f is not gitignored here. Add it to .gitignore before committing." >&2
fi
