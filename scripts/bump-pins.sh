#!/usr/bin/env bash
# Moves every pinned plugin in marketplace.json to its upstream HEAD.
# Prints one markdown line with a compare link per changed plugin (empty output = nothing changed).
set -euo pipefail
f="$(cd "$(dirname "$0")/.." && pwd)/.claude-plugin/marketplace.json"

jq -r '.plugins[] | select(.source.sha) | [.name, .source.url, .source.sha] | @tsv' "$f" |
  while IFS=$'\t' read -r name url old; do
    new="$(git ls-remote "$url" HEAD | cut -f1)"
    [ -n "$new" ] || { echo "no HEAD for $url" >&2; exit 1; }
    [ "$new" = "$old" ] && continue
    jq --arg n "$name" --arg s "$new" '(.plugins[] | select(.name == $n) | .source.sha) = $s' "$f" > "$f.tmp"
    mv "$f.tmp" "$f"
    echo "- **$name**: ${url%.git}/compare/$old...$new"
  done
