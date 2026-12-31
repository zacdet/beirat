---
name: beirat-person
description: "Legt eine neue Persönlichkeit für den Beirat an, schärft eine bestehende nach oder übernimmt eine Ad-hoc-Person dauerhaft. Nur aufrufen, wenn der Mensch eine Beirats-Persönlichkeit anlegen, ändern oder behalten will."
argument-hint: "<Name oder Beschreibung> | ändern <slug>: <was> | behalten <pfad>"
---

# Beirats-Person

Dauerhafte Personen liegen in `~/.claude/beirat/personen/<slug>.md`, private in
`~/.claude/beirat/personen/privat/<slug>.md` (steht in `.gitignore`). Das Repo kann öffentlich sein:
Alles mit Kunden, Kollegen oder Firmeninternem gehört nach `privat/`.

- **Neu**: Gibt es die Person schon, sag es und biete `ändern` an. Sonst nach
  [`anlegen.md`](anlegen.md) schreiben. Ist unklar, welche Rolle die Person spielen soll („ein
  Kritiker“), frag einmal nach Rolle und wogegen sie antreten soll.
- **Ändern**: nur die genannte Stelle. Gilt die Rückmeldung dem Verhalten („klingt zu brav“), ändere
  Kern oder Denkwerkzeuge, erst danach die Stimme.
- **Behalten**: Datei übernehmen, dabei alles streichen, was nur für die eine Sitzung galt. Liegt
  Projektinternes darin, nach `privat/`.

Danach:

1. `bash ~/.claude/beirat/pruefe.sh`, bis es grün ist.
2. **Probe**: Ein Subagent bekommt nur die Datei und eine Entscheidungsfrage aus einem Gebiet, das die
   Datei nicht nennt, und antwortet in 150 Wörtern. Bestanden ist sie, wenn man die Person ohne Namen
   erkennt und das Urteil anders ausfällt als deine eigene Antwort auf dieselbe Frage. Sonst Kern und
   Denkwerkzeuge schärfen und einmal wiederholen.
3. Zeig dem Menschen die Probe-Antwort und den Link zur Datei.
4. Im Beirats-Repo committen (nur diese Datei, privat nie). Pushen, wenn ein Remote eingerichtet ist.
