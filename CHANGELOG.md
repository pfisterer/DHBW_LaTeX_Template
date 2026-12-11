# Changelog

Alle nennenswerten Änderungen an dieser Vorlage. Format nach [Keep a Changelog](https://keepachangelog.com/de/1.1.0/), Versionierung nach [Semantic Versioning](https://semver.org/lang/de/).

## [Unreleased] – 2.0.0

### Hinzugefügt

- Klasse `dhbw-thesis.cls` auf Basis von KOMA-Script `scrreprt` mit den Optionen `lang` (de/en), `type` (Projekt-, Studien-, Bachelor-, Masterarbeit), `sperrvermerk`, `font`, `citestyle`, `autocite`, `markdown` und `index`.
- `metadata.tex` mit Schlüssel-Wert-Schnittstelle `\dhbwset{...}` für alle Angaben der Titelseite; leere Angaben werden ausgelassen.
- Englische Texte für Titelseite, Ehrenwörtliche Erklärung und Sperrvermerk (`lang/en.tex`, inoffizielle Übersetzung).
- Englische Beispieltexte: Beispielkapitel, Kurzfassung, Danksagung, Abkürzungen und Anhang liegen je Sprache in `de/` und `en/`; `main.tex` wählt sie über `\dhbwlang` passend zur Option `lang`.
- Kapitel ganz oder teilweise in Markdown (`\dhbwmarkdown`, Paket `markdown`), mit LuaLaTeX ohne Shell-Escape, mit Beispielkapitel; Bilder mit Titel werden Abbildungen mit Beschriftung. Eine eigene Markdown-Vorlage mit separatem Zip gibt es nicht; es bleibt bei einer Vorlage.
- PDF/A-2b als Standard über die Zeile `\DocumentMetadata{pdfstandard=a-2b, pdfversion=1.7}` in `main.tex`, mit LuaLaTeX und pdfLaTeX, geprüft mit veraPDF; abschaltbar durch Auskommentieren der Zeile, falls ein zusätzliches Paket damit nicht zurechtkommt.
- Beispielkapitel zu Querverweisen, Zitaten, Abbildungen, Tabellen, Quelltexten (auch aus Dateien), Formeln, Algorithmen und Abkürzungen.
- `latexmkrc` für latexmk und VS Code (LuaLaTeX als Standard, pdfLaTeX mit `latexmk -pdf`, biber).
- GitHub-Actions-Workflow: kompiliert alle Varianten in TeX Live 2025, prüft alle Standard-PDFs (PDF/A) und das PDF des Release-Zips mit veraPDF, baut je Engine und Sprache eine Variante ohne PDF/A und kompiliert das Release-Zip frisch entpackt; bei Tags `v*` erscheint sofort ein veröffentlichtes Release (kein Entwurf) mit `dhbw-thesis-<tag>.zip` und `dhbw-thesis-<tag>.pdf`.
- Lizenz Apache 2.0 (`LICENSE`) und `NOTICE` mit Autoren und Mitwirkenden.

### Geändert

- Hauptdatei heißt jetzt `main.tex` und liegt im Wurzelverzeichnis (Overleaf-kompatibel); Inhalte liegen in `chapters/`, `frontmatter/`, `appendix/`, `images/`.
- Deutsch ist Standardsprache (übernommen aus Pull Request #10 von Malte Richert).
- LuaLaTeX ist die Standard-Engine; pdfLaTeX bleibt unterstützt und wird in der CI mitgeprüft.
- DHBW-Logo als Vektorgrafik (`images/dhbw-logo.pdf`, allgemeines Logo ohne Standort) statt des Logos des Standorts Mannheim als CMYK-JPG.
- Angabenblock der Titelseite als Tabelle statt `tabbing` (funktioniert auch mit `\DocumentMetadata`).
- Hochschulstandort und Studiengang stehen nicht mehr fest im Code, sondern in `metadata.tex`; Studienrichtung ist optional (Anregung aus dem Fork trioxtron/dhbw_latex_cleaned).
- Das Abgabedatum wird auf der Titelseite ausgegeben, wenn es gesetzt ist.
- Satzspiegel über `typearea` statt hart gesetzter Längen (gleicher Textblock), Schrift Latin Modern statt Computer Modern, `inputenc` entfällt.
- Abkürzungsverzeichnis zeigt nur verwendete Abkürzungen.
- Der Hinweiskasten zum Sperrvermerk steht jetzt in der README statt im PDF.
- README neu geschrieben (Deutsch, mit englischer Kurzfassung).

### Behoben

- pdfLaTeX warnte vor einer ungültigen Sprachkennung in den PDF-Eigenschaften (`pdflang`), weil die Klasse dort ein nicht expandierbares Makro übergab.
- Statt des Logos aus `images/` band TeX Live ein gleichnamiges fremdes Bild ein (`dhbw-logo.png` aus dem Paket `iodhbwm`); Logos werden jetzt mit Dateiendung angegeben.
- 17 Fehler beim Kompilieren: doppelt geladene Pakete und doppelt definierte Makros, Sprachkonflikt bei babel/csquotes, undefiniertes `\position`, veraltetes `\rm` (Fixes übernommen aus dem Fork ducdhbw/DHBW_LaTeX_Template).
- Veraltete Optionen `pointlessnumbers` und `hidelinks=true`, Konflikt von `tocloft` mit KOMA-Script, doppelte Einträge der Verzeichnisse im Inhaltsverzeichnis, doppelte Seitenanker der Titelseite.

### Entfernt

- Versionierte PDFs (`master.pdf`, `LyX/thesis.pdf`), die verwaiste `anleitung.tex` und die nicht mehr gepflegte LyX-Variante; alles bleibt in der Git-Historie erhalten.
- Die Beispielabbildung CRISP-DM (Herkunft und Lizenz unklar), ersetzt durch ein Beispielbild aus dem Paket `mwe`.
- Ungenutzte Pakete und Makros (`fnpct`, `calc`, `tocloft`, `lipsum`, `makeidx`, `\abs`, `\nl`, `\mcl`, `\NN` u. a.).

## [1.x]

Bisherige Vorlage mit `LaTeX/master.tex`, `config.tex` und LyX-Variante (Stand vor der Modernisierung).
