# DHBW-Vorlage, Markdown-Variante

Minimale Vorlage für wissenschaftliche Arbeiten an der DHBW, bei der die Kapitel in Markdown geschrieben werden. Die Gestaltung (Titelseite, Ehrenwörtliche Erklärung, Verzeichnisse, Literaturverzeichnis) kommt aus derselben Klasse `dhbw-thesis.cls` wie die LaTeX-Vorlage. Die vollständige Anleitung mit allen Klassenoptionen steht im Repository [pfisterer/DHBW_LaTeX_Template](https://github.com/pfisterer/DHBW_LaTeX_Template).

> Die Vorlage ist ein Muster, keine offizielle Vorgabe der DHBW. Maßgeblich sind die Richtlinien des jeweiligen Studiengangs (Wortlaut der Erklärung, Titelseite, Zitierstil usw.).

## Loslegen

- **Overleaf:** *Neues Projekt → Projekt hochladen* → diese Zip-Datei; dann im Menü unter *Compiler* *LuaLaTeX* wählen und kompilieren.
- **Lokal:** `latexmk` (LuaLaTeX und biber, eingestellt in `latexmkrc`). Shell-Escape ist nicht nötig.

## Was wo geändert wird

| Datei | Inhalt |
|---|---|
| `metadata.tex` | Titel, Name, Matrikelnummer, Firma, Betreuung, Zeitraum |
| `chapters/*.md` | eigene Kapitel in Markdown, eine Datei pro Kapitel |
| `abstract.md` | Kurzfassung |
| `bibliography.bib` | Literaturdatenbank (z. B. aus Zotero, Citavi oder JabRef exportiert) |
| `main.tex` | Klassenoptionen in der Zeile `\documentclass`, Reihenfolge der Kapitel |
| `images/` | Abbildungen, Logos |

Ein neues Kapitel wird als `chapters/<name>.md` angelegt, beginnend mit `# Überschrift`, und in `main.tex` mit `\dhbwmarkdown{chapters/<name>.md}` eingebunden. Was in Markdown geht, zeigt `chapters/02-hauptteil.md`: Hervorhebungen, Listen, Zitate `[@schluessel, S. 12]`, Fußnoten `^[...]`, Tabellen mit Beschriftung, Bilder, Codeblöcke und eingebettetes LaTeX `` `\ref{sec:id}`{=latex} ``.

Mit `lang=en` werden Titelseite, Erklärung und Verzeichnisse englisch. Für PDF/A wird in `main.tex` das `%` vor `\DocumentMetadata` entfernt.

## English

Minimal DHBW thesis template with chapters written in Markdown, using the same class `dhbw-thesis.cls` as the LaTeX template. On Overleaf: upload this zip, set *Menu → Compiler → LuaLaTeX*, compile. Locally: `latexmk`. Edit `metadata.tex`, `chapters/*.md`, `abstract.md` and `bibliography.bib`; set `lang=en` in `main.tex` for English title page and headings. License: Apache 2.0 (see `LICENSE` and `NOTICE`); the DHBW logo is excluded.
