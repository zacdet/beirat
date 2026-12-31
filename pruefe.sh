#!/usr/bin/env bash
# Prüft Personen, Skills und Skripte. Aufruf: bash pruefe.sh
# Private Begriffe: pruefe-privat.txt (nicht im Repo), je Zeile ein Muster.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
fehl=0
rot() { echo "FEHL $*"; fehl=1; }
feld() { awk -v f="$2" 'NR==1&&$0!="---"{exit} NR>1&&$0=="---"{exit} index($0,f": ")==1{print substr($0,length(f)+3);exit}' "$1"; }

anzahl=0
[ -s haltung.md ] || rot "haltung.md fehlt"
for d in $(ls personen/*.md personen/privat/*.md 2>/dev/null | xargs -n1 basename | sort | uniq -d); do
  rot "$d: gibt es öffentlich und privat"
done
for d in personen/*.md personen/privat/*.md; do
  [ -e "$d" ] || continue
  slug=$(basename "$d" .md)
  mapfile -t soll < <(grep '^## ' personen/_vorlage.md)
  for a in "${soll[@]}"; do grep -qxF "$a" "$d" || rot "$d: Abschnitt fehlt: $a"; done
  [ "$slug" = _vorlage ] && continue
  anzahl=$((anzahl + 1))
  [ "$(feld "$d" slug)" = "$slug" ] || rot "$d: slug passt nicht zum Dateinamen"
  [[ $slug =~ ^[a-z0-9-]+$ ]] || rot "$d: slug nur a-z, 0-9, Bindestrich"
  for f in anzeige kurz stand; do [ -n "$(feld "$d" $f)" ] || rot "$d: Feld fehlt: $f"; done
  art=$(feld "$d" art)
  case "$art" in echt|profi|fiktiv) ;; *) rot "$d: art muss echt, profi oder fiktiv sein" ;; esac
  if [ "$art" = echt ]; then
    [[ $(feld "$d" anzeige) == *"(im Stil von)" ]] || rot "$d: anzeige braucht „(im Stil von)“"
    sed -n '/^## Quellen/,$p' "$d" | grep -q 'https\?://' || rot "$d: echte Person ohne Link in den Quellen"
  fi
  [[ $d == personen/privat/* ]] || grep -qF "](personen/$slug.md)" README.md || rot "$d: Zeile in der Tabelle im README fehlt"
  z=$(wc -l <"$d"); [ "$z" -le 130 ] || rot "$d: $z Zeilen, höchstens 130"
done

for s in skills/*/SKILL.md; do
  [ "$(feld "$s" name)" = "$(basename "$(dirname "$s")")" ] || rot "$s: name passt nicht zum Ordner"
  [ -n "$(feld "$s" description)" ] || rot "$s: description fehlt"
done
while read -r s; do bash -n "$s" || rot "$s: Syntax"; done < <(find . -name '*.sh' -not -path './.git/*')
for t in test-*.sh skills/*/test-*.sh; do bash "$t" || rot "$t"; done

if [ -f pruefe-privat.txt ]; then
  muster=$(grep -vE '^\s*(#|$)' pruefe-privat.txt | paste -sd'|' -)
  # Nur Datei und Zeile nennen, nie den Treffer.
  while IFS=: read -r datei zeile _; do rot "$datei:$zeile privater Begriff"; done \
    < <(git grep --untracked -I -n -i -E -e "$muster" -- .)
else
  echo "privat: übersprungen (keine pruefe-privat.txt)"
fi
[ $fehl = 0 ] && echo "Summe: grün, $anzahl Personen"
exit $fehl
