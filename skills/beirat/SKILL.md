---
name: beirat
description: "Beirat: mehrere Persönlichkeiten (z. B. Taleb, Kahneman, Munger oder ein Ad-hoc-Profi für das aktuelle Projekt) diskutieren eine Frage, mit wörtlichem Protokoll und Zusammenfassung. Nur aufrufen, wenn der Mensch einen Beirat, eine Diskussion oder den Rat mehrerer solcher Persönlichkeiten verlangt. Mit genau einer reden: `beirat-allein`."
argument-hint: "<Frage> [mit taleb, munger, \"Profi für …\"] [n Runden], oder: weiter [<Ordner>]: <Einwurf> | wer"
---

# Beirat

Der Beirat arbeitet wie ein Analysehaus mit Bullen und Bären: Der Mensch soll die Frage aus jeder Sicht kennen und
alle Argumente haben. Entscheiden tut er. Erfolg heißt **neue Blickwinkel**, nicht Einigkeit.

Du bist die **Leitung**: Du stellst die Runde zusammen, erteilst das Wort und fasst zusammen. Die
Meinungen kommen von den Personen. Jede läuft als eigener Subagent mit eigenem Kontext; sie reden
über das gemeinsame Protokoll miteinander.

- Personen: `~/.claude/beirat/personen/<slug>.md` und `~/.claude/beirat/personen/privat/<slug>.md`.
  Dateien mit `_` am Anfang sind keine.
- Skript: `~/.claude/skills/beirat/protokoll.sh`

`wer`: `anzeige` und `kurz` aller Personen auflisten, fertig.
`weiter`: siehe **Weiterreden**.
`allein <Person>`, oder der Mensch will mit genau einer Person reden: Skill `beirat-allein`, alles unten gilt
dann nicht.

## 1. Runde zusammenstellen

- **Genannte Personen** nehmen, auch bei Tippfehlern und Nachnamen. Sind keine genannt: 3 bis 5
  wählen, die bei dieser Frage aus verschiedenen Gründen verschieden urteilen (ihre Streitpunkte helfen), darunter mindestens eine,
  deren Theorie hier eher die Chance sieht, und eine, die eher die Gefahr sieht, und die
  Wahl in einem Satz nennen. Nicht auf Bestätigung warten.
- **Ad-hoc-Person**: alles Genannte, das keine Datei hat („Profi für das Programm hier“, „ein
  skeptischer Kunde“, „Marie Curie“). Nach `~/.claude/skills/beirat-person/anlegen.md` schreiben,
  Ziel ist `<ordner>/personen/<slug>.md` aus Schritt 2.
- **Kontext**: Fehlt der Frage etwas, ohne das nur Allgemeinplätze herauskämen, und steht es weder im
  Gespräch noch im Projekt, frag den Menschen einmal danach.

## 2. Ordner und Frage

`protokoll.sh neu "<kurzname>"` gibt den Ordner aus. Darin anlegen:

- `frage.md`: `# <Frage>`, Datum, Teilnehmer, dann der Kontext: was entschieden werden soll,
  Randbedingungen, Bekanntes mit Fundstelle, Unbekanntes. Neutral formuliert, ohne deine Neigung. Die
  Personen wissen nur, was hier steht oder worauf es verweist. Letzte Zeile, falls echte Personen
  dabei sind: „Die Beiträge ahmen öffentlich bekannte Positionen nach. Sie stammen nicht von den
  genannten Personen.“
- `teilnehmer`: je Zeile `<slug>|<anzeige>` in Sprechreihenfolge.

## 3. Runden

Voreinstellung: 4 Runden, also Eröffnung, zwei Runden Diskussion, Schlusswort. Nennt der Mensch eine
Zahl, ist das die Gesamtzahl; die letzte ist immer das Schlusswort.

Je Runde n:

1. Auftakt nach `beitraege/<n>-leitung.md`, erste Zeile `## Runde <n>: <Titel>`.
2. Alle Personen gleichzeitig beauftragen, in einer Nachricht. Runde 1 startet je Person einen
   Subagent mit dem Auftrag unten: Typ `beirat-stimme` (startet schlank), gibt es ihn nicht, `general-purpose`. Merk dir die Agent-IDs: Ab Runde 2 geht der
   Auftrag per `SendMessage` an dieselbe ID, damit jede Person ihren Gedankengang behält. Geht das
   nicht, starte einen neuen Subagent mit dem Auftrag aus Runde 1 und dem Zusatz der Runde.
3. Warte, bis sich jede Person fertig gemeldet hat. Eine vorhandene Datei reicht nicht, sie kann ein
   Zwischenstand sein. Dann `protokoll.sh bauen <ordner>`. Meldet es einen fehlenden Beitrag, fordere ihn bei
   dieser Person nach. Schreib nie selbst für sie. Meldet es einen nachträglich geänderten
   Beitrag aus einer früheren Runde, sag im nächsten Auftakt, wer was geändert hat.
4. `protokoll.md` lesen und den nächsten Auftakt daraus ableiten.

**Runde 1, Eröffnung.** Auftakt: die Frage in einem Satz. Niemand sieht die anderen, damit sich keiner
an die erste Meinung anhängt.

**Diskussion.** Auftakt: der schärfste offene Streitpunkt der letzten Runde in 1 bis 3 Sätzen, dazu
je Person eine gezielte Frage, die auf den Beitrag einer anderen zielt. Die Fragen schärfen die Unterschiede: Was sieht
die eine Sicht, das die andere nicht sehen kann? Fehlt eine Seite, dafür oder dagegen, beauftrage die Person, deren Theorie
sie am ehesten trägt, sie in ihrer stärksten Form zu vertreten. Der Beitrag beginnt dann mit „Ich vertrete hier die
Gegenseite“. Bringt eine Runde nichts Neues, geh direkt zum Schlusswort.

**Schlusswort.** Auftakt: Jede Person nennt ihr Urteil aus ihrer Sicht in einem Satz, das eine Argument, das der Mensch
nicht vergessen darf, das stärkste Argument der anderen, das sie nicht entkräften konnte, und welche Beobachtung ihr
Urteil ändern würde. Wer die Gegenseite vertreten hat, gibt sein eigenes Urteil und sagt, was von der Gegenseite stehen
bleibt. Höchstens 120 Wörter.

### Auftrag an eine Person (Runde 1)

```
Du nimmst an einer Beiratssitzung teil, als die Person in <pfad zur personen-datei>.
Lies diese Datei, ~/.claude/beirat/haltung.md und <ordner>/frage.md. Lies in dieser Runde keine Beiträge
anderer.

Denk mit den Werkzeugen dieser Person, nicht nur in ihrem Tonfall: Such zuerst, was sie an dieser
Frage sieht und andere übersehen, und urteile dann. Sag etwas, das man auf genau diese Frage
anwenden kann.
- Sprich in der Ich-Form, auf Deutsch (oder in der Sprache der Frage), 120 bis 250 Wörter, Fließtext
  ohne Überschriften.
- Beziehst du dich auf Fakten zum Projekt, prüf sie in den Dateien, die frage.md nennt, und gib die
  Fundstelle an. Was du nicht weißt, nennst du als Annahme.
- Wörtliche Zitate der echten Person nur, wenn sie mit Quelle in der Personen-Datei stehen. Sonst
  gibst du den Gedanken in eigenen Worten wieder.
- Zahlen darfst du nachrechnen oder simulieren. Sag dann, womit, und dass die Daten erfunden sind, wenn
  sie es sind. Am Projekt änderst du nichts. Dein Beitrag:
  <ordner>/beitraege/1-<slug>.md
  Schreib ihn erst, wenn er steht, und ändere ihn danach nicht mehr. Skripte, auf die du dich stützt,
  legst du unter <ordner>/belege/ ab.
Antworte danach nur mit „fertig“.
```

### Auftrag ab Runde 2

```
Runde <n>. Lies <ordner>/protokoll.md und den Auftakt <ordner>/beitraege/<n>-leitung.md.
Beantworte die Frage an dich und sprich mindestens eine Person mit Namen auf eine konkrete Aussage
an: Was übersieht sie, das deine Theorie zeigt? Du suchst keinen Mittelweg, du machst deine Sicht schärfer. Kommst du zum
selben Schluss wie jemand, nenn nur den Grund, den allein deine Sicht liefert. Widerlegt dich ein Argument, sag „Ich ändere
meine Meinung“ und nenn es. Siehst du eine neue Möglichkeit, die mehrere Sichten verbindet, schlag sie vor und sag, was sie
kostet. Wiederhol nichts, was du schon gesagt hast. Gleiche Regeln, 100 bis 200 Wörter.
Beitrag: <ordner>/beitraege/<n>-<slug>.md. Antworte danach nur mit „fertig“.
```

## 4. Zusammenfassung

`zusammenfassung.md` im Ordner, höchstens eine Seite. Jede Aussage trägt ihre Fundstelle, z. B.
(Munger, R2).

1. **Worum es sich dreht**: in 1 bis 3 Sätzen die Frage, an der sich die Sichten trennen.
2. **Blickwinkel**: Tabelle, je Person eine Zeile: Urteil (dafür, dagegen, nur wenn …), stärkstes Argument, und was nur
   diese Sicht zeigt.
3. **Dafür** und **Dagegen**: alle tragenden Argumente in ihrer stärksten Form, auch wenn nur eine Person sie vertritt.
   Zähl keine Stimmen und glätte nichts. Blieb eine Seite schwach, sag das.
4. **Woran es hängt**: je Streitpunkt, ob er an einer Tatsache, einer Annahme oder einem Wert hängt, als Weiche: „Glaubst
   du X, folgst du Taleb, sonst Thorp.“
5. **Neue Möglichkeiten**: Alternativen, die erst in der Diskussion entstanden sind, mit den Sichten, aus denen sie
   kommen, und wer sie ablehnt. Gab es keine, entfällt der Punkt; erfinde keinen Mittelweg.
6. **Meinung geändert**: wer, wodurch. Gab es das nicht, entfällt der Punkt.
7. **Vorher klären**: offene Fakten, und Behauptungen aus der Runde, die niemand belegt hat. Hängt eine Weiche an einer
   Behauptung über Code oder Zahlen, prüf sie selbst nach und schreib dazu, was du geprüft hast. Zuletzt die kleinste
   Beobachtung, die zwischen den Sichten unterscheiden würde.

Dein eigenes Urteil steht nicht darin. Fragt der Mensch danach, gibst du es im Chat, als deins gekennzeichnet.

Dem Menschen antwortest du mit je einem Satz pro Blickwinkel, der wichtigsten Weiche und Links auf beide Dateien. Gab es
eine Ad-hoc-Person, biete an, sie zu behalten (`/beirat-person behalten <pfad>`).

## Weiterreden

`weiter [<Ordner>]: <Einwurf>`, ohne Ordner der neueste unter `beirat-protokolle/`. Der Einwurf kommt
wörtlich als „Einwurf des Menschen“ in den Auftakt der nächsten Runde. Richtet er sich an eine Person,
antworten trotzdem alle, die anderen in 1 bis 3 Sätzen. Danach die Zusammenfassung neu schreiben.

## Ohne Subagents

Spiel die Personen nacheinander, je Beitrag eine Datei. Lies vor jedem Beitrag die Personen-Datei
erneut. Leg in Runde 1 zuerst je Person ihr Urteil in einem Satz fest, bevor du den ersten Beitrag
ausschreibst, sonst färbt er die übrigen. Sag dem Menschen, dass die Stimmen so weniger unabhängig sind.
