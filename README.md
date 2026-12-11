# LaTeX-Vorlage für wissenschaftliche Arbeiten an der DHBW

**English:** [English version below](#english)

Vorlage für Projektarbeiten, Studienarbeiten, Bachelor- und Masterarbeiten an der Dualen Hochschule Baden-Württemberg. Sie läuft auf Overleaf und lokal, mit LuaLaTeX (Standard) oder pdfLaTeX, auf Deutsch und Englisch, und erzeugt standardmäßig PDF/A-2b. Kapitel lassen sich ganz oder teilweise auch [in Markdown schreiben](#kapitel-in-markdown).

> **Die Vorlage ist ein Muster, keine offizielle Vorgabe der DHBW.** Maßgeblich sind die Richtlinien des jeweiligen Studiengangs und die Absprachen mit der Betreuung. Vor dem Einsatz ist der Abschnitt [Vor Verwendung prüfen](#vor-verwendung-prüfen) zu beachten.

An der DHBW gibt es einen eigenen Overleaf-Service mit Anmeldung über das DHBW-Konto; dort steht die Vorlage in der Vorlagengalerie bereit und kompiliert ohne weitere Einstellungen mit LuaLaTeX. Zugang und Anleitung: [dhbw.cloud](https://dhbw.cloud).

## Schnellstart

### Overleaf

1. Die Datei `dhbw-thesis-<version>.zip` aus dem [neuesten Release](https://github.com/pfisterer/DHBW_LaTeX_Template/releases/latest) herunterladen (oder die Vorlage in der Vorlagengalerie der eigenen Overleaf-Instanz wählen, sofern dort angeboten; die Galerie übernimmt jede Nacht das neueste Release).
2. In Overleaf: *Neues Projekt* → *Projekt hochladen* → Zip-Datei auswählen.
3. Im Menü (oben links) unter *Compiler* auf *LuaLaTeX* stellen. Ein hochgeladenes Zip startet auf Overleaf immer mit dem voreingestellten Compiler (meist pdfLaTeX); `latexmkrc` und Kommentare wie `% !TEX program` ändern daran nichts. Mit pdfLaTeX funktioniert die Vorlage auch.
4. Kompilieren. Overleaf erkennt `main.tex` als Hauptdatei und führt `biber` automatisch aus.

Projekte aus der Vorlagengalerie übernehmen den Compiler, der dort für die Vorlage hinterlegt ist (vorgesehen: LuaLaTeX); ein kurzer Blick ins Menü schadet trotzdem nicht.

### Lokal

Benötigt wird eine aktuelle TeX-Distribution mit `latexmk` und `biber`: [TeX Live](https://tug.org/texlive/) (Linux, Windows), [MacTeX](https://tug.org/mactex/) (macOS) oder [MiKTeX](https://miktex.org/) (Windows).

```sh
latexmk              # PDF mit LuaLaTeX (main.pdf)
latexmk -pdf         # PDF mit pdfLaTeX
latexmk -pvc         # bei jeder Änderung neu bauen
latexmk -c           # Hilfsdateien löschen
```

Die Einstellungen dafür stehen in `latexmkrc`.

**VS Code:** Die Erweiterung [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) installieren und den Ordner öffnen. Als Rezept *latexmk (lualatex)* wählen; das voreingestellte Rezept *latexmk* übergibt `-pdf` und baut deshalb mit pdfLaTeX (geht auch). **TeXstudio:** Unter *Optionen → TeXstudio konfigurieren → Erzeugen* als Standard-Bibliographieprogramm `biber` einstellen, nicht `bibtex`.

## Was wo geändert wird

| Datei / Ordner | Inhalt | Ändern? |
|---|---|---|
| `main.tex` | Klassenoptionen in der Zeile `\documentclass`, PDF/A, Reihenfolge der Kapitel | ja, wenige Zeilen |
| `metadata.tex` | Titel, Name, Matrikelnummer, Firma, Betreuung, Zeitraum | ja |
| `chapters/` | eigene Kapitel, eine Datei pro Kapitel; Beispielkapitel in `chapters/de/` und `chapters/en/` | ja |
| `bibliography.bib` | Literaturdatenbank | ja |
| `frontmatter/` | Kurzfassung, Danksagung, Abkürzungen (je Sprache in `de/` und `en/`) | ja |
| `appendix/` | Anhänge (je Sprache in `de/` und `en/`) | bei Bedarf |
| `images/` | Abbildungen, Firmen- und Hochschullogo | bei Bedarf |
| `lang/` | Texte der Titelseite, Ehrenwörtliche Erklärung, Sperrvermerk (de/en) | nur nach Vorgabe des Studiengangs |
| `dhbw-thesis.cls` | Gestaltung | normalerweise nicht |

Die Angaben in `metadata.tex` stehen als Schlüssel-Wert-Paare:

```latex
\dhbwset{
  titel          = {Analyse von Lieferketten mit Graphdatenbanken},
  autor          = {Erika Musterfrau},
  matrikelnummer = {1234567},
  kurs           = {WWI23A},
  standort       = {Mannheim},
  studiengang    = {Wirtschaftsinformatik},
  firma          = {Beispiel AG},
  betreuer       = {Prof.\ Dr.\ Max Mustermann},
  bearbeitungszeitraum = {01.06.2026 -- 31.08.2026},
}
```

Leere Angaben (`gutachter = {}`) erscheinen nicht auf der Titelseite. Verfügbare Schlüssel: `titel`, `untertitel`, `autor`, `matrikelnummer`, `kurs`, `standort`, `studiengang`, `studienrichtung`, `studiengangsleitung`, `firma`, `abteilung`, `betreuer` (wissenschaftliche Betreuung), `firmenbetreuer`, `gutachter`, `bearbeitungszeitraum`, `abgabedatum`, `firmenlogo`, `hochschullogo`, `art` (eigene Bezeichnung der Arbeit, z. B. „Projektarbeit 2“). Englische Aliasse: `title`, `subtitle`, `author`, `location`, `company`.

Ein neues Kapitel wird als `chapters/<name>.tex` angelegt (beginnend mit `\chapter{...}`) und in `main.tex` mit `\input{chapters/<name>}` eingebunden.

**Beispieltexte auf Deutsch und Englisch:** Die Beispielkapitel, Kurzfassung, Danksagung, Abkürzungen und der Anhang liegen je Sprache in einem Unterordner `de/` bzw. `en/`. `main.tex` bindet sie mit `\input{chapters/\dhbwlang/01-introduction}` usw. ein; `\dhbwlang` ist die Sprache aus der Klassenoption `lang`. Mit `lang=en` erscheinen also englische Beispiele. Der Ordner der anderen Sprache kann gelöscht werden.

## Optionen der Klasse

```latex
\documentclass[lang=de, type=bachelorarbeit, sperrvermerk=false]{dhbw-thesis}
```

| Option | Werte (Standard fett) | Wirkung |
|---|---|---|
| `lang` | **`de`**, `en` | Sprache von Titelseite, Erklärung, Verzeichnisnamen, Silbentrennung |
| `type` | `projektarbeit`, `studienarbeit`, **`bachelorarbeit`**, `masterarbeit` | Bezeichnung auf der Titelseite |
| `sperrvermerk` | `true`, **`false`** | Sperrvermerk ausgeben |
| `font` | **`sans`**, `serif` | Grundschrift ohne oder mit Serifen |
| `citestyle` | **`numeric`**, `ieee`, `alphabetic`, `authoryear`, `apa`, … | biblatex-Zitierstil |
| `autocite` | **`inline`**, `footnote` | wie `\autocite` zitiert |
| `markdown` | **`auto`**, `true`, `false` | Markdown-Dateien einbinden (siehe unten) |
| `index` | `true`, **`false`** | Stichwortverzeichnis |

Alle anderen Optionen gehen an KOMA-Script (`scrreprt`), z. B. `fontsize=11pt`, `twoside` oder `BCOR=8mm`.

**Sperrvermerk:** Nur bei berechtigtem Bedarf und nach Absprache mit der Firma setzen. Arbeiten mit Sperrvermerk dürfen nicht für weitere wissenschaftliche Zwecke außerhalb des Firmenkontexts oder zur Publikation verwendet werden. Wir empfehlen, wenn möglich, auf den Sperrvermerk zu verzichten.

**Abkürzungen** verwaltet das Paket `acronym` (`\ac{DHBW}`). Es braucht anders als `glossaries` kein zusätzliches Programm beim Kompilieren und funktioniert auf Overleaf ohne Einstellungen; ins Verzeichnis kommen nur verwendete Abkürzungen.

## Kapitel in Markdown

Kapitel können ganz oder teilweise in Markdown geschrieben werden; Titelseite, Erklärung, Verzeichnisse und Literaturverzeichnis kommen weiterhin aus der Klasse. Das Beispielkapitel `chapters/de/03-markdown.md` (englisch: `chapters/en/03-markdown.md`) zeigt, was geht, und wird in `main.tex` so eingebunden:

```latex
\dhbwmarkdown{chapters/\dhbwlang/03-markdown.md}
```

Dafür nutzt die Vorlage das LaTeX-Paket [markdown](https://ctan.org/pkg/markdown):

- **LuaLaTeX:** funktioniert ohne weitere Einstellungen (Standard der Vorlage).
- **pdfLaTeX:** braucht Shell-Escape (`latexmk -shell-escape`). Auf Overleaf ist Shell-Escape aktiv; lokal ohne Shell-Escape überspringt die Vorlage mit `markdown=auto` die Markdown-Dateien und schreibt eine Warnung ins Log.
- Wer eigene Kapitel in Markdown schreibt, setzt `markdown=true`: Dann bricht das Kompilieren mit einer klaren Meldung ab, statt das Kapitel stillschweigend wegzulassen.

**Teilweise in Markdown:** Einzelne Kapitel sind `.md`-Dateien, die übrigen bleiben `.tex`-Dateien. Ein neues Markdown-Kapitel wird als `chapters/<name>.md` angelegt, beginnt mit `# Überschrift` und wird in `main.tex` an der gewünschten Stelle mit `\dhbwmarkdown{chapters/<name>.md}` statt `\input{...}` eingebunden.

**Ganz in Markdown:** Alle Zeilen `\input{chapters/...}` in `main.tex` werden durch `\dhbwmarkdown{chapters/<name>.md}` ersetzt. Auch Kurzfassung, Danksagung und Anhänge können `.md`-Dateien sein, z. B. `\dhbwmarkdown{frontmatter/abstract.md}` statt `\input{frontmatter/\dhbwlang/abstract}`. Die Klassenoption `markdown=true` stellt sicher, dass kein Kapitel unbemerkt fehlt.

Unterstützt werden u. a. Überschriften (`#` = Kapitel), Hervorhebungen, Listen, Pandoc-Zitate (`[@ME12, S. 18]`), Fußnoten (`^[...]`), Tabellen mit Beschriftung (Pipe-Tabellen), Codeblöcke mit Sprachangabe (gesetzt mit `listings`), Bilder (mit Titel `![Text](bild.pdf "Beschriftung")` als Abbildung mit Beschriftung im Abbildungsverzeichnis) und Überschriften-Kennungen (`{#sec:id}`) als Verweisziele. Einzelne LaTeX-Befehle lassen sich als Rohtext einbetten: `` `\ac{DHBW}`{=latex} ``.

**Grenzen:** Abbildungen und Tabellen lassen sich aus Markdown nicht frei platzieren; Listen werden immer mit normalem Abstand gesetzt; nummerierte Formeln, Algorithmen und Abkürzungen gehen nur über eingebettetes LaTeX; Fehlermeldungen verweisen auf erzeugte Zwischendateien statt auf die `.md`-Datei. Für solche Inhalte ist ein Kapitel in LaTeX besser geeignet. Markdown- und LaTeX-Kapitel lassen sich beliebig mischen.

## PDF/A

PDF/A ist das Format für die Langzeitarchivierung. Die Vorlage erzeugt standardmäßig PDF/A-2b, mit LuaLaTeX und mit pdfLaTeX. Dafür steht in `main.tex` direkt über `\documentclass` diese Zeile:

```latex
\DocumentMetadata{pdfstandard=a-2b, pdfversion=1.7}
```

Ohne PDF/A wird die Zeile mit `%` auskommentiert. Das ist nötig, wenn ein zusätzlich geladenes Paket mit `\DocumentMetadata` nicht zurechtkommt und das Kompilieren nach dem Hinzufügen des Pakets mit einem Fehler abbricht. Die Vorlage nutzt dafür die PDF-Verwaltung von LaTeX selbst (`\DocumentMetadata`), kein Zusatzpaket wie `pdfx`. Eine Klassenoption geht dafür nicht, weil `\DocumentMetadata` vor `\documentclass` stehen muss. Die CI prüft die PDFs beider Engines und die PDFs beider Release-Zips mit dem Validator [veraPDF](https://verapdf.org/) und baut je Engine zusätzlich eine Variante ohne PDF/A.

- Andere Stufen: `pdfstandard=a-2u` (zusätzlich durchsuchbarer Unicode-Text) oder `pdfstandard=a-4` (dann ohne `pdfversion=1.7`, PDF/A-4 setzt PDF 2.0 voraus). `pdfversion=1.7` ist für PDF/A-2 nötig, weil LaTeX mit `\DocumentMetadata` sonst PDF 2.0 schreibt.
- Eigene Abbildungen müssen PDF/A-tauglich sein: JPG und PNG in RGB oder Graustufen gehen, Bilder in CMYK nicht (in RGB umwandeln). Eingebundene PDFs brauchen eingebettete Schriften. LaTeX bricht bei solchen Dateien nicht ab: Das PDF entsteht, verletzt aber PDF/A, was erst eine Prüfung mit veraPDF zeigt.
- Das Ergebnis lässt sich mit veraPDF prüfen, z. B. `docker run --rm -v "$PWD":/data verapdf/cli --format text /data/main.pdf`.

## Vor Verwendung prüfen

Die folgenden Punkte regeln die Richtlinien der DHBW bzw. des jeweiligen Studiengangs. Die Vorlage übernimmt hier unverändert die Inhalte der bisherigen Version; sie wurden **nicht** gegen aktuelle offizielle Vorgaben geprüft. Im Code sind die Stellen mit `TODO(DHBW-Richtlinien)` markiert.

- **Ehrenwörtliche Erklärung:** Wortlaut (`lang/de.tex`), insbesondere ob eine Erklärung zur Nutzung von KI-Werkzeugen verlangt wird; ob eine englische Fassung (`lang/en.tex`, inoffizielle Übersetzung) zulässig ist.
- **Sperrvermerk:** Wortlaut (`lang/de.tex`, `lang/en.tex`) und Position im Dokument.
- **Titelseite:** Pflichtangaben, Bezeichnungen (z. B. „Wissenschaftliche(r) Betreuer(in)“), Bezeichnung der Art der Arbeit, englische Bezeichnungen, Logos und deren Größe (`dhbw-thesis.cls`, `metadata.tex`).
- **Logo:** `images/dhbw-logo.pdf` ist das allgemeine DHBW-Logo als Vektorgrafik, ohne Standort. Verlangt der Studiengang das Logo des Standorts, ist es zu ersetzen (`hochschullogo` in `metadata.tex`).
- **Seitenränder und Satzspiegel:** Textblock 159 mm × 251 mm wie bisher (`dhbw-thesis.cls`).
- **Schrift und Schriftgröße:** serifenlose Latin Modern, 12 pt (`font=serif` für Serifenschrift).
- **Zeilenabstand:** 1,5-zeilig ab der Kurzfassung, Literaturverzeichnis einzeilig (`main.tex`).
- **Zitierstil:** numerisch, im Text (`citestyle`, `autocite`).
- **Reihenfolge der Teile:** Titelseite, Erklärung, Sperrvermerk, Danksagung, Verzeichnisse, Abkürzungen, Kurzfassung, Text, Anhang, Literaturverzeichnis (`main.tex`).

## Häufige Fragen und Probleme

**Das Literaturverzeichnis ist leer oder es erscheinen Schlüssel statt Zitaten.** Es wurde `bibtex` statt `biber` ausgeführt oder nur ein LaTeX-Lauf gemacht. Abhilfe: `latexmk` verwenden bzw. den Editor auf `biber` umstellen. Bei hartnäckigen Problemen die Hilfsdateien löschen (`latexmk -c`, auf Overleaf: *Logs* → *Clear cached files*).

**`Citation 'xyz' undefined`.** Der Schlüssel fehlt in `bibliography.bib` oder ist falsch geschrieben (Groß-/Kleinschreibung zählt).

**Fragezeichen statt Nummern bei Verweisen.** Noch einmal kompilieren; `latexmk` macht das automatisch. Bleiben sie, ist das `\label` falsch geschrieben.

**Das Markdown-Kapitel fehlt.** Mit pdfLaTeX ohne Shell-Escape wird es übersprungen. Abhilfe: mit LuaLaTeX (`latexmk`, auf Overleaf *Compiler: LuaLaTeX*) oder mit `-shell-escape` kompilieren.

**Fehler beim Kompilieren nach dem Hinzufügen eines Pakets.** Manche Pakete kommen mit der PDF/A-Erzeugung über `\DocumentMetadata` nicht zurecht. Abhilfe: die Zeile `\DocumentMetadata{...}` in `main.tex` mit `%` auskommentieren; das PDF ist dann kein PDF/A mehr (siehe [PDF/A](#pdfa)).

**Eingebundene PDFs oder Bilder verletzen PDF/A.** Abbildungen mit nicht eingebetteten Schriften oder in CMYK verletzen PDF/A, ohne dass LaTeX einen Fehler meldet. Abhilfe: Bilder in RGB umwandeln, PDFs mit eingebetteten Schriften erzeugen und das Ergebnis mit veraPDF prüfen (siehe [PDF/A](#pdfa)).

**Ein Verzeichnis (z. B. Algorithmen) ist leer.** Die entsprechende `\listof...`-Zeile in `main.tex` löschen.

**Umlaute in Quelltexten fehlen oder erzeugen Fehler.** Die Vorlage behandelt deutsche Umlaute in `listings`; für andere Sonderzeichen mit LuaLaTeX kompilieren.

**Die Arbeit wird auf Englisch geschrieben.** `lang=en` in `main.tex` setzen. Dann werden Titelseite, Erklärung, Überschriften der Verzeichnisse und die Beispieltexte (aus den Ordnern `en/`) englisch.

## Version, Lizenz, Mitwirkende

Änderungen stehen in [CHANGELOG.md](CHANGELOG.md). Die Vorlage steht unter der [Apache License 2.0](LICENSE); Autoren und Mitwirkende stehen in [NOTICE](NOTICE). Das DHBW-Logo ist davon ausgenommen. Die frühere LyX-Variante steht in Version 1.x bzw. in der Git-Historie.

Fehler und Verbesserungsvorschläge nehmen wir gern als Issue oder Pull Request entgegen. Jede Änderung wird per GitHub Actions in allen Varianten kompiliert (de/en, LuaLaTeX/pdfLaTeX, alle Arten der Arbeit, mit und ohne Sperrvermerk, Markdown, mit und ohne PDF/A, Prüfung durch veraPDF); dazu wird das Release-Zip frisch entpackt gebaut und das PDF mit veraPDF geprüft. Das Release-Zip lässt sich lokal mit `scripts/make-release-zip.sh dev && scripts/check-zip.sh dist/dhbw-thesis-dev.zip` bauen und prüfen. Lokal geht das mit Docker:

```sh
docker run --rm -v "$PWD":/repo -w /repo texlive/texlive:TL2025-historic scripts/build-matrix.sh lualatex de
```

### Releases

Ein Tag `v*` (z. B. `v2.0.0`) erzeugt per GitHub Actions ein veröffentlichtes Release (kein Entwurf) mit zwei Dateien. Die Namen bleiben in diesem Schema, damit automatische Abholer (z. B. die nächtliche Übernahme in die Overleaf-Vorlagengalerie über `/releases/latest`) sie finden; jedes Muster trifft genau eine Datei:

| Datei | Inhalt | Muster |
|---|---|---|
| `dhbw-thesis-<tag>.zip` | LaTeX-Vorlage, Overleaf-fertig | `^dhbw-thesis-.*\.zip$` |
| `dhbw-thesis-<tag>.pdf` | daraus erzeugtes Beispiel-PDF | `^dhbw-thesis-.*\.pdf$` |

## English

LaTeX template for project reports, student research projects, bachelor and master theses at the Baden-Wuerttemberg Cooperative State University (DHBW). It is a sample, not an official DHBW template: check the items listed under *Vor Verwendung prüfen* (declaration wording incl. AI tools, restriction notice, title page, logo, margins, font, line spacing, citation style, order of parts) against the rules of the respective degree programme.

- **DHBW Overleaf service:** the DHBW runs its own Overleaf with login via the DHBW account, where this template is in the template gallery; access and guide at [dhbw.cloud](https://dhbw.cloud).
- **Overleaf:** download `dhbw-thesis-<version>.zip` from the latest release, then *New Project → Upload Project*. `main.tex` is the main file. The Overleaf template gallery picks up the latest release every night.
- **Release assets:** `dhbw-thesis-<tag>.zip` (template) and `dhbw-thesis-<tag>.pdf` (example PDF).
- **Engine:** LuaLaTeX is the default (`latexmk`); pdfLaTeX works too (`latexmk -pdf`). On Overleaf, set *Menu → Compiler → LuaLaTeX* after uploading the zip; uploads always start with the instance's default compiler.
- **Local:** `latexmk`; requires `biber`.
- **Edit:** `metadata.tex` (title page data via `\dhbwset{...}`), `chapters/`, `bibliography.bib`, `frontmatter/`. With `lang=en` the example chapters, abstract, acknowledgements, abbreviations and appendix are taken from the `en/` subfolders (`\input{chapters/\dhbwlang/...}`). Class options in the `\documentclass` line of `main.tex`: `lang=de|en`, `type=projektarbeit|studienarbeit|bachelorarbeit|masterarbeit`, `sperrvermerk=true|false`, `font=sans|serif`, `citestyle=...`, `autocite=inline|footnote`, `markdown=auto|true|false`, `index=true|false`.
- **PDF/A:** PDF/A-2b is the default, via the line `\DocumentMetadata{pdfstandard=a-2b, pdfversion=1.7}` above `\documentclass` in `main.tex` (LuaLaTeX and pdfLaTeX, checked with veraPDF in CI). If an additional package fails to compile with it, comment out that line to get a regular PDF. Included PDFs without embedded fonts and CMYK images break PDF/A compliance without a LaTeX error; check the result with veraPDF.
- **Markdown chapters:** chapters can be written fully or partly in Markdown and are included with `\dhbwmarkdown{chapters/<name>.md}` instead of `\input{...}`; the example chapter `chapters/en/03-markdown.md` shows what works (citations, footnotes, tables and images with captions, code blocks, embedded LaTeX). This works with LuaLaTeX out of the box and with pdfLaTeX only with `-shell-escape` (enabled on Overleaf); set `markdown=true` so that a missing chapter stops compilation.
- **License:** Apache 2.0 (see `LICENSE` and `NOTICE`); the DHBW logo is excluded.
