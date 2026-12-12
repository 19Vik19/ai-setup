# ai-setup

Claude-Code-Marketplace mit festgepinnten Plugins. Wird pro Projekt als Local Install genutzt, ändert nichts global.

| Plugin | Quelle |
|---|---|
| `ponytail` | DietrichGebert/ponytail |
| `mattpocock-skills` | mattpocock/skills |
| `ecc` | affaan-m/ECC (sehr groß, nur bei Bedarf) |

## In einem Projekt nutzen

Im Projektordner:

```bash
claude plugin marketplace add 19Vik19/ai-setup --scope local
```

```bash
f=.claude/settings.local.json; jq '.extraKnownMarketplaces["ai-setup"].autoUpdate = true' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
```

Dann in Claude Code `/plugin` öffnen, Plugins auswählen, Scope **local** wählen. Alles landet in `.claude/settings.local.json` (nicht committen).

## Updates

1. Am 1. jedes Monats öffnet die Action `Bump plugin pins` einen PR pro Plugin, dessen Upstream sich geändert hat, mit Diff-Link.
2. Diff lesen. Gut: mergen. Nicht gut: PR schließen, nächsten Monat kommt der neue Stand.
3. Gemergte Pins zieht Claude Code automatisch (einige Minuten nach der ersten Nachricht einer Session), aktiv ab dem nächsten Start.
   Sofort: `claude plugin update <plugin>@ai-setup --scope local`

Begriffe: [CONTEXT.md](CONTEXT.md).
