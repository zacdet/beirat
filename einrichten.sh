#!/usr/bin/env bash
# Verlinkt Skills und Agent-Typ nach ~/.claude und schaltet das automatische Aktualisieren ein.
# Mehrfach aufrufbar. Gilt ab der nächsten Session.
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

# Beim Start jeder Session still den neuesten Stand holen. Ohne Netz oder bei eigenen Änderungen, die
# kollidieren, passiert nichts (--ff-only). Andere Hooks und Einstellungen bleiben unberührt.
settings="$HOME/.claude/settings.json"
sync='git -C "$HOME/.claude/beirat" pull --ff-only -q >/dev/null 2>&1 || true'
if ! command -v jq >/dev/null; then
  echo "jq fehlt: Der Beirat aktualisiert sich nicht von selbst. jq installieren, dann erneut ausführen." >&2
  exit 1
fi
[ -s "$settings" ] || echo '{}' >"$settings"
neu=$(mktemp "$settings.XXXXXX")
trap 'rm -f "$neu"' EXIT
jq --arg sync "$sync" '
  if ([.hooks.SessionStart[]?.hooks[]?.command] | index($sync)) then .
  else .hooks.SessionStart += [{hooks: [{type: "command", command: $sync, timeout: 15}]}] end
' "$settings" >"$neu"
if ! cmp -s <(jq -S . "$settings") <(jq -S . "$neu"); then
  cp "$settings" "$settings.vor-beirat"
  cat "$neu" >"$settings"
  echo "eingeschaltet: automatisches Aktualisieren beim Start jeder Session"
fi
