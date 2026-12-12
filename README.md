# ai-setup

Mein AI-Setup: Claude-Code-Marketplace mit festgepinnten Plugins und globale `AGENTS.md`.

| Plugin | Quelle |
|---|---|
| `ponytail` | DietrichGebert/ponytail |
| `mattpocock-skills` | mattpocock/skills |
| `ecc` | affaan-m/ECC (sehr groß, nur bei Bedarf) |

## Neuer Rechner

```bash
git clone https://github.com/19Vik19/ai-setup ~/ai-setup && ~/ai-setup/install.sh
```

Danach in Claude Code `/plugin` öffnen und auswählen. Oder direkt: `~/ai-setup/install.sh ponytail mattpocock-skills`.

## Dev Container (VS Code)

In den VS-Code-User-Settings, einmalig:

```json
"dotfiles.repository": "19Vik19/ai-setup",
"dotfiles.installCommand": "install.sh"
```

Jeder neue Container klont das Repo und führt `install.sh` aus. Ohne `claude` im Container wird nur `AGENTS.md` verlinkt.

## Updates

1. Jeden Montag öffnet die Action `Bump plugin pins` einen PR mit Diff-Links der Upstream-Änderungen.
2. Diffs lesen, mergen.
3. Auf jedem Rechner: `~/ai-setup/update.sh`, dann Claude Code neu starten.
