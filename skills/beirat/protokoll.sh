#!/usr/bin/env bash
# Legt den Ordner einer Beiratssitzung an und baut aus den Beiträgen das wörtliche Protokoll.
#   protokoll.sh neu <kurzname>        legt beirat-protokolle/<datum>-<kurzname>/ an, gibt den Pfad aus
#   protokoll.sh bauen <ordner>        baut protokoll.md neu; Fehler, wenn ein Beitrag fehlt;
#                                      meldet Beiträge, die sich seit dem letzten Bauen geändert haben
#
# Im Ordner:  frage.md                    Frage und Kontext
#             teilnehmer                  je Zeile: <slug>|<Anzeigename>
#             beitraege/<n>-leitung.md    Auftakt der Runde n, erste Zeile ist ihre Überschrift
#             beitraege/<n>-<slug>.md     Beitrag einer Person in Runde n
set -euo pipefail

fehler() { echo "$*" >&2; exit 1; }

neu() {
  local kurz ordner basis i=2 exclude
  kurz=$(printf '%s' "$1" | sed -e 's/[äÄ]/ae/g; s/[öÖ]/oe/g; s/[üÜ]/ue/g; s/ß/ss/g' |
    tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9' '-' | sed 's/^-*//; s/-*$//' | cut -c1-50)
  [ -n "$kurz" ] || fehler "Kurzname fehlt"
  basis="$PWD/beirat-protokolle/$(date +%F)-$kurz"
  ordner=$basis
  while [ -e "$ordner" ]; do ordner="$basis-$i"; i=$((i + 1)); done
  mkdir -p "$ordner/beitraege" "$ordner/personen"
  # In einem Git-Repo nur lokal ausblenden, die .gitignore des Projekts bleibt unberührt.
  if exclude=$(git rev-parse --git-path info/exclude 2>/dev/null); then
    mkdir -p "$(dirname "$exclude")"
    grep -qxF 'beirat-protokolle/' "$exclude" 2>/dev/null || echo 'beirat-protokolle/' >>"$exclude"
  fi
  echo "$ordner"
}

bauen() {
  local ordner=${1%/} n=1 slug name datei ziel fehlt=0
  [ -s "$ordner/frage.md" ] || fehler "fehlt: $ordner/frage.md"
  [ -s "$ordner/teilnehmer" ] || fehler "fehlt: $ordner/teilnehmer"
  [ -s "$ordner/beitraege/1-leitung.md" ] || fehler "fehlt: $ordner/beitraege/1-leitung.md"
  ziel=$(mktemp "$ordner/.protokoll.XXXXXX")
  trap "rm -f '$ziel'" EXIT
  cat "$ordner/frage.md" >"$ziel"
  while [ -s "$ordner/beitraege/$n-leitung.md" ]; do
    printf '\n\n---\n\n' >>"$ziel"
    cat "$ordner/beitraege/$n-leitung.md" >>"$ziel"
    while IFS='|' read -r slug name || [ -n "$slug" ]; do
      [ -n "$slug" ] || continue
      datei="$ordner/beitraege/$n-$slug.md"
      if [ ! -s "$datei" ]; then
        echo "fehlt: $datei" >&2
        fehlt=1
        continue
      fi
      printf '\n\n### %s\n\n' "${name:-$slug}" >>"$ziel"
      cat "$datei" >>"$ziel"
    done <"$ordner/teilnehmer"
    n=$((n + 1))
  done
  [ "$fehlt" = 0 ] || exit 1
  printf '\n' >>"$ziel"
  chmod 644 "$ziel"
  mv "$ziel" "$ordner/protokoll.md"
  # Wer einen schon gelesenen Beitrag nachträglich ändert, soll auffallen: Die anderen kennen den alten Stand.
  if [ -f "$ordner/.stand" ]; then
    (cd "$ordner" && cksum beitraege/*.md) | while read -r summe groesse datei; do
      if grep -qF " $datei" "$ordner/.stand" && ! grep -qxF "$summe $groesse $datei" "$ordner/.stand"; then
        echo "nachträglich geändert: $datei"
      fi
    done
  fi
  (cd "$ordner" && cksum beitraege/*.md) >"$ordner/.stand"
  echo "$ordner/protokoll.md ($((n - 1)) Runden)"
}

case "${1:-}" in
  neu) [ $# = 2 ] || fehler "Aufruf: protokoll.sh neu <kurzname>"; neu "$2" ;;
  bauen) [ $# = 2 ] || fehler "Aufruf: protokoll.sh bauen <ordner>"; bauen "$2" ;;
  *) fehler "Aufruf: protokoll.sh neu <kurzname> | bauen <ordner>" ;;
esac
