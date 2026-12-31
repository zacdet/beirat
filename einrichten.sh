#!/usr/bin/env bash
# Verlinkt Skills und Agent-Typ nach ~/.claude. Mehrfach aufrufbar. Gilt ab der nächsten Session.
set -euo pipefail
ordner="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
ziel="$(cd "$HOME/.claude" && pwd -P)/beirat"
[ "$ordner" = "$ziel" ] || { echo "Ordner muss unter ~/.claude/beirat liegen (ist: $ordner)" >&2; exit 1; }
mkdir -p "$HOME/.claude/skills" "$HOME/.claude/agents" "$ordner/personen/privat"
for quelle in "$ordner"/skills/*/ "$ordner"/agents/*.md; do
  quelle="${quelle%/}"
  link="$HOME/.claude/$(basename "$(dirname "$quelle")")/$(basename "$quelle")"
  if [ -L "$link" ] || [ ! -e "$link" ]; then
    ln -sfn "$quelle" "$link"
    echo "verlinkt: $link"
  else
    echo "Übersprungen: $link gibt es schon und gehört nicht zum Beirat." >&2
  fi
done
