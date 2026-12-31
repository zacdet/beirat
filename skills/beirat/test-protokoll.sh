#!/usr/bin/env bash
# Test für protokoll.sh. Aufruf: bash test-protokoll.sh
set -euo pipefail
skript="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/protokoll.sh"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
rot() { echo "ROT: $*" >&2; exit 1; }

mkdir "$tmp/repo"; cd "$tmp/repo"; git init -q
o=$(bash "$skript" neu "Größere Änderung: jetzt?")
[[ $o == "$tmp/repo/beirat-protokolle/$(date +%F)-groessere-aenderung-jetzt" ]] || rot "Name: $o"
o2=$(bash "$skript" neu "Größere Änderung: jetzt?")
[[ $o2 == "$o-2" ]] || rot "zweite Sitzung überschreibt: $o2"
[ "$(grep -cxF 'beirat-protokolle/' .git/info/exclude)" = 1 ] || rot "exclude"

printf '# Frage\nWarum?\n' >"$o/frage.md"
printf 'a|Person A\nb|Person B' >"$o/teilnehmer"   # letzte Zeile ohne Umbruch
printf '## Runde 1\n' >"$o/beitraege/1-leitung.md"
echo 'Wort von A, 100 % $HOME `x` \n' >"$o/beitraege/1-a.md"
bash "$skript" bauen "$o" 2>"$tmp/err" && rot "fehlender Beitrag nicht erkannt"
grep -q '1-b.md' "$tmp/err" || rot "fehlender Beitrag nicht genannt"
[ ! -e "$o/protokoll.md" ] || rot "unvollständiges Protokoll geschrieben"

echo 'Wort von B' >"$o/beitraege/1-b.md"
bash "$skript" bauen "$o" >/dev/null
bash "$skript" bauen "$o" >"$tmp/aus"   # zweiter Lauf verdoppelt nichts
grep -q 'nachträglich' "$tmp/aus" && rot "Änderung gemeldet, wo keine war"
[ "$(grep -c '^### Person' "$o/protokoll.md")" = 2 ] || rot "Beiträge doppelt oder verloren"
grep -qxF 'Wort von A, 100 % $HOME `x` \n' "$o/protokoll.md" || rot "Beitrag nicht wörtlich"
[ -z "$(find "$o" -name '.protokoll.*')" ] || rot "Reste liegen geblieben"
echo 'anders' >"$o/beitraege/1-b.md"
bash "$skript" bauen "$o" >"$tmp/aus"
grep -qxF 'nachträglich geändert: beitraege/1-b.md' "$tmp/aus" || rot "Änderung nicht gemeldet"
mkdir "$tmp/ohne-git"; cd "$tmp/ohne-git"; bash "$skript" neu x >/dev/null || rot "ohne Git"
echo "grün: protokoll.sh"
