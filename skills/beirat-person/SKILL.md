---
name: beirat-person
description: "Legt eine neue Persönlichkeit für den Beirat an, schärft eine bestehende nach oder übernimmt eine Ad-hoc-Person dauerhaft. Nur aufrufen, wenn der Mensch eine Beirats-Persönlichkeit anlegen, ändern oder behalten will."
argument-hint: "<Name oder Beschreibung> | ändern <slug>: <was> | behalten <pfad>"
---

# Beirats-Person

Dauerhafte Personen liegen in `~/.claude/beirat/personen/<slug>.md`, private in
`~/.claude/beirat/personen/privat/<slug>.md` (steht in `.gitignore`). Das Repo kann öffentlich sein:
Alles mit Kunden, Kollegen oder Firmeninternem gehört nach `privat/`.

- **Neu**: Gibt es die Person schon (auch in `privat/`), sag es und biete `ändern` an. Sonst nach
  [`anlegen.md`](anlegen.md) schreiben. Ist unklar, welche Rolle die Person spielen soll („ein
  Kritiker“), frag einmal nach Rolle und wogegen sie antreten soll.
- **Ändern**: nur die genannte Stelle. Gilt die Rückmeldung dem Verhalten („klingt zu brav“), ändere
  Kern oder Denkwerkzeuge, erst danach die Stimme.
- **Behalten**: Datei übernehmen, dabei alles streichen, was nur für die eine Sitzung galt. Liegt
  Projektinternes darin, nach `privat/`.

Danach:

1. Öffentliche Person: Zeile in der Tabelle „Personalities“ im `README.md` (englisch) ergänzen oder anpassen.
2. `bash ~/.claude/beirat/pruefe.sh`, bis es grün ist.
3. **Probe**: Wähl eine Entscheidungsfrage aus einem Gebiet, das die Datei nicht nennt, und halte zuerst
   deine eigene Antwort in einem Satz fest. Dann beantwortet ein Subagent (Typ `beirat-stimme`) sie in
   höchstens 150 Wörtern und liest dafür nur die Datei. Bestanden ist sie, wenn mindestens zwei
   Denkwerkzeuge das Urteil sichtbar tragen und es anders ausfällt oder anders begründet ist als deins.
   Sonst Kern und Denkwerkzeuge schärfen, `pruefe.sh` und Probe einmal wiederholen. Fällt auch die
   zweite durch, zeig dem Menschen beide Antworten und frag, was fehlt. Ohne Subagents antwortest du
   selbst und sagst das dazu.
4. Zeig dem Menschen die Probe-Antwort und den Link zur Datei.
5. Private Person: fertig, nichts committen. Sonst im Beirats-Repo nur diese Datei und das README committen. Pushen, wenn ein Remote eingerichtet ist.
