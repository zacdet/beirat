#!/usr/bin/env bash
# Test für einrichten.sh in einem leeren Zuhause. Aufruf: bash test-einrichten.sh
set -euo pipefail
quelle="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
rot() { echo "ROT: $*" >&2; exit 1; }
export HOME="$tmp/h" GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
g() { git -c user.name=t -c user.email=t@example.invalid "$@"; }

# Eine Fassung „auf GitHub“ und ein Klon davon unter ~/.claude/beirat.
mkdir -p "$tmp/fern" "$HOME/.claude"
(cd "$quelle" && tar cf - --exclude=.git --exclude=privat --exclude=pruefe-privat.txt .) | tar xf - -C "$tmp/fern"
g -C "$tmp/fern" init -q -b main; g -C "$tmp/fern" add -A; g -C "$tmp/fern" commit -qm a
g clone -q "$tmp/fern" "$HOME/.claude/beirat"
b="$HOME/.claude/beirat"; s="$HOME/.claude/settings.json"
echo '{"model":"x","hooks":{"SessionStart":[{"hooks":[{"type":"command","command":"echo fremd"}]}]}}' >"$s"

bash "$b/einrichten.sh" >/dev/null
bash "$b/einrichten.sh" >/dev/null
[ "$(jq '[.hooks.SessionStart[].hooks[].command|select(contains("/beirat"))]|length' "$s")" = 1 ] || rot "Hook nicht genau einmal"
[ "$(jq -r '.model + .hooks.SessionStart[0].hooks[0].command' "$s")" = "xecho fremd" ] || rot "fremde Einstellungen verändert"
[ -e "$HOME/.claude/skills/beirat/SKILL.md" ] || rot "Skill nicht verlinkt"
[ -e "$HOME/.claude/agents/beirat-stimme.md" ] || rot "Agent-Typ nicht verlinkt"

hook=$(jq -r '.hooks.SessionStart[].hooks[].command|select(contains("/beirat"))' "$s")
echo neu >"$tmp/fern/personen/neue-person.md"; g -C "$tmp/fern" add -A; g -C "$tmp/fern" commit -qm b
(cd / && sh -c "$hook") || rot "Hook meldet Fehler"
[ -e "$b/personen/neue-person.md" ] || rot "neue Person nicht gezogen"

# Eigene, kollidierende Änderung bleibt erhalten, und der Start der Session scheitert nicht.
echo eigen >>"$b/personen/neue-person.md"
echo anders >"$tmp/fern/personen/neue-person.md"; g -C "$tmp/fern" commit -qam c
(cd / && sh -c "$hook") || rot "Hook meldet Fehler bei Kollision"
grep -q eigen "$b/personen/neue-person.md" || rot "eigene Änderung überschrieben"
rm -rf "$tmp/fern"; (cd / && sh -c "$hook") || rot "Hook meldet Fehler ohne Gegenstelle"
echo "grün: einrichten.sh"
