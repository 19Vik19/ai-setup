# ai-setup

Claude-Code-Marketplace mit festgepinnten Plugins. Wird pro Projekt als Local Install genutzt, ändert nichts global.

| Plugin | Quelle |
|---|---|
| `ponytail` | DietrichGebert/ponytail |
| `mattpocock-skills` | mattpocock/skills |
| `impeccable` | pbakaus/impeccable (Hooks laden einmalig ein Binary nach `~/.impeccable`) |
| `unslop` | heydamir/unslop |
| `ecc` | affaan-m/ECC (sehr groß, nur bei Bedarf) |

## In einem Projekt nutzen

Im Projektordner, Plugins als Argumente:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/19Vik19/ai-setup/main/install.sh) ponytail mattpocock-skills
```

Ohne Argumente wird nur der Marketplace angemeldet; Plugins dann in `/plugin` auswählen, Scope **local**.
Alles landet in `.claude/settings.local.json` (nicht committen). Mehrfach ausführen ist ungefährlich.

## Updates

1. Am 1. jedes Monats öffnet die Action `Bump plugin pins` einen PR pro Plugin, dessen Upstream sich geändert hat, mit Diff-Link.
2. Diff lesen. Gut: mergen. Nicht gut: PR schließen, nächsten Monat kommt der neue Stand.
3. Gemergte Pins zieht Claude Code automatisch (einige Minuten nach der ersten Nachricht einer Session), aktiv ab dem nächsten Start.
   Sofort: `claude plugin update <plugin>@ai-setup --scope local`

Begriffe: [CONTEXT.md](CONTEXT.md).
