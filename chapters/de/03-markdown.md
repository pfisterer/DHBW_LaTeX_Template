# Beispiel-Kapitel in Markdown {#chap:markdown}

Dieses Kapitel ist in **Markdown** geschrieben (Datei `chapters/de/03-markdown.md`) und wird in `main.tex` mit `\dhbwmarkdown{...}` eingebunden. Das erledigt das LaTeX-Paket *markdown*. Es funktioniert mit LuaLaTeX ohne weitere Einstellungen und mit pdfLaTeX nur, wenn Shell-Escape aktiv ist (auf Overleaf ist das der Fall).

## Was in Markdown geht {#sec:markdown-features}

- Überschriften, Absätze, **fett**, *kursiv* und `Code im Text`
- Aufzählungen und nummerierte Listen
- Zitate aus `bibliography.bib` wie in Pandoc: [@ME12, S. 18] oder mehrere [@TD15; @Kohm2025]
- Fußnoten^[Eine Fußnote, direkt im Text geschrieben.]
- Tabellen mit Beschriftung, Codeblöcke und Bilder
- Querverweise auf Überschriften mit Kennung, z. B. auf das Kapitel `{#chap:markdown}`

Einzelne LaTeX-Befehle lassen sich als Rohtext einbetten, etwa eine Abkürzung `\ac{DHBW}`{=latex} oder ein Verweis auf `\autoref{sec:formeln}`{=latex}.

| Element    | Markdown        | LaTeX                 |
|------------|-----------------|-----------------------|
| fett       | `**Text**`      | `\textbf{Text}`       |
| Zitat      | `[@ME12]`       | `\autocite{ME12}`     |
| Kapitel    | `# Titel`       | `\chapter{Titel}`     |

: Markdown und LaTeX im Vergleich

```python
def hallo(name: str) -> str:
    return f"Hallo {name}!"
```

Ein Bild mit Titel in Anführungszeichen wird zur Abbildung mit Beschriftung und erscheint im Abbildungsverzeichnis:

![Beispielbild](example-image-a.pdf "Beispielabbildung aus einem Markdown-Kapitel")

## Grenzen

Markdown eignet sich für Fließtext. Für Gleitobjekte mit eigenem Label, Formeln mit Nummer, Algorithmen oder genaue Platzierung bleibt LaTeX das bessere Werkzeug; Markdown- und LaTeX-Kapitel lassen sich beliebig mischen.
