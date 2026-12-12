#!/usr/bin/env bash
# Idempotent. Usage: ./install.sh [plugin ...]   e.g. ./install.sh ponytail mattpocock-skills
# Without arguments: only links AGENTS.md and registers the marketplace; pick plugins in /plugin.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cfg="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

# Global instructions: tool-agnostic AGENTS.md, Claude Code reads it as CLAUDE.md.
mkdir -p "$cfg"
target="$cfg/CLAUDE.md"
if [ -e "$target" ] && [ ! -L "$target" ]; then
  mv "$target" "$target.bak.$(date +%s)"
  echo "Existing CLAUDE.md backed up next to it."
fi
ln -sfn "$here/AGENTS.md" "$target"

if ! command -v claude >/dev/null; then
  echo "claude CLI not found: linked AGENTS.md only."
  exit 0
fi

claude plugin marketplace list --json | grep -q '"ai-setup"' || claude plugin marketplace add "$here"
for p in "$@"; do claude plugin install "$p@ai-setup"; done
