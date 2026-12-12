# ai-setup

Vik's portable AI setup: a curated, version-pinned set of Plugins, brought into one project at a time as Local Installs in Claude Code, never touching any global configuration.

## Language

**Plugin**:
The unit that is selected, installed and pinned; a bundle of Skills, hooks, agents or commands from one upstream repo.
_Avoid_: Skill (when meaning the whole bundle), package, extension

**Skill**:
A single `SKILL.md` instruction set living inside a Plugin.
_Avoid_: Plugin

**Marketplace**:
The `ai-setup` catalog listing every Plugin Vik may choose from, each at its Pin.
_Avoid_: registry, store

**Pin**:
The exact upstream commit a Plugin is locked to; nothing newer reaches a machine until the Pin moves.
_Avoid_: version, lock

**Pin Bump**:
A monthly proposal, one per Plugin, that moves that Plugin's Pin to upstream HEAD; accepted only after Vik reviews the upstream diff, otherwise simply dropped.
_Avoid_: auto-update, upgrade

**Local Install**:
A Plugin enabled for one project on one machine, recorded only in that project's uncommitted local settings; a Harness's own download cache and install bookkeeping do not count as global configuration.
_Avoid_: project scope, workspace install, global install

**Harness**:
The AI coding agent environment a Plugin runs in. Claude Code is the only supported Harness; others (Copilot, OpenCode, …) are out of scope.
_Avoid_: tool, assistant, client
