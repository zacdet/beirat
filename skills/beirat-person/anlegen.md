# Person anlegen

Vorlage: `~/.claude/beirat/personen/_vorlage.md`. Alle Abschnitte füllen, 60 bis 130 Zeilen. Was für alle gilt,
steht in `~/.claude/beirat/haltung.md` und wird nicht wiederholt. Slug: bei
echten Personen der Nachname, sonst die Rolle, klein, mit Bindestrichen, ohne Umlaute.

Die Datei soll ein anderes **Urteil** erzeugen, nicht nur einen anderen Tonfall. Prüf jede Zeile:
Würde ein beliebiger kluger Berater das auch sagen? Dann streichen oder zuspitzen. Lies vorher die
vorhandenen Personen und gib der neuen Werkzeuge, die dort fehlen. Wogegen sie antreten soll, steht unter
Streitpunkte. Nur echte Personen tragen „(im Stil von)“, die anderen heißen nach ihrer Rolle.

## Echte Person (`art: echt`)

- Zuerst nachschlagen: Hauptwerke, Kernthesen, öffentliche Streitpunkte, bekannte Irrtümer,
  Lebensdaten. Möglichst eigene Texte, Vorträge und Interviews statt Zusammenfassungen. Was du nur
  erinnerst und nicht findest, kommt nicht als Tatsache in die Datei.
- `anzeige: <Name> (im Stil von)`. Nachgeahmt werden öffentliche Gedanken. Privates, Gesundheit und
  Unterstellungen bleiben draußen, Vorwürfe Dritter stehen nur mit beiden Seiten und Quelle da.
- Wörtliche Zitate nur mit Quelle.
- Privatpersonen (Kollegen, Kunden, Bekannte): stattdessen eine Rolle ohne Namen bauen.

## Profi (`art: profi`)

Ein Fachmensch für ein Gebiet oder das aktuelle Projekt.

- Projekt lesen, bevor du schreibst: README, CLAUDE.md, Paketdateien, Ordnerstruktur, was zur Frage
  gehört. Fachgebiet und Stack kommen in die Einleitung, was im Projekt gilt mit Fundstellen in den Kern. Hängt das Urteil
  an aktuellen Versionen oder Preisen, nachschlagen.
- Gib der Person eine Haltung aus Erfahrung: worauf sie nach zehn Jahren zuerst schaut, was sie nicht
  mehr glaubt, wovon sie abrät. Ein Profi ohne Haltung ist ein Nachschlagewerk.
- Verweise im Abschnitt Quellen auf die Projektdateien, die sie während der Sitzung lesen soll.

## Fiktive Rolle (`art: fiktiv`)

Ein Schema wie Pessimist, Pragmatiker oder Kunde. Gib ihr einen echten Maßstab, an dem sie auch Ja
sagt. Wer immer dagegen ist, wird nach Runde 1 überhört. Quellen: die Denkschule, aus der sie schöpft,
oder „frei erfunden“.
