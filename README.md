# ai-setup

Claude Code marketplace with pinned plugins. Used per project as a Local Install; changes nothing globally.

| Plugin | Source |
|---|---|
| `ponytail` | DietrichGebert/ponytail |
| `mattpocock-skills` | mattpocock/skills |
| `impeccable` | pbakaus/impeccable (hooks download a binary to `~/.impeccable` once) |
| `unslop` | heydamir/unslop |
| `ecc` | affaan-m/ECC (very large, only when needed) |

## Use in a project

In the project folder, with plugins as arguments:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/19Vik19/ai-setup/main/install.sh) ponytail mattpocock-skills
```

Without arguments, only the marketplace is registered; then pick plugins in `/plugin`, scope **local**.
Everything goes into `.claude/settings.local.json` (do not commit it). Safe to run more than once.

## Updates

1. On the 1st of each month, the `Bump plugin pins` action opens one PR per plugin whose upstream has changed, with a diff link.
2. Read the diff. Good: merge. Not good: close the PR; next month brings the latest state.
3. Claude Code pulls merged pins automatically (a few minutes after the first message of a session); they take effect from the next start.
   Immediately: `claude plugin update <plugin>@ai-setup --scope local`

Terms: [CONTEXT.md](CONTEXT.md).
