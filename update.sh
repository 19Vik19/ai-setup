#!/usr/bin/env bash
# Pulls the reviewed pins from GitHub and moves every installed ai-setup plugin to them.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"

git -C "$here" pull --ff-only
"$here/install.sh"
command -v claude >/dev/null || exit 0
command -v jq >/dev/null || { echo "jq required for plugin updates"; exit 1; }

claude plugin marketplace update ai-setup
claude plugin list --json |
  jq -r '.[] | select(.id | endswith("@ai-setup")) | [.id, .scope, (.projectPath // ".")] | @tsv' |
  while IFS=$'\t' read -r id scope dir; do
    (cd "$dir" && claude plugin update "$id" --scope "$scope")
  done
echo "Done. Restart Claude Code to load the updates."
