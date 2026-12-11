# Was in Markdown geht {#chap:hauptteil}

## Text und Listen

Text lässt sich **fett**, *kursiv* und als `Code im Text` setzen. Aufzählungen beginnen mit einem Strich:

- erster Punkt
- zweiter Punkt

Nummerierte Listen beginnen mit einer Zahl:

1. erster Schritt
2. zweiter Schritt

## Zitieren {#sec:zitieren}

Quellen stehen in `bibliography.bib` und werden wie in Pandoc zitiert: [@ME12] oder mit Seitenangabe [@ME12, S. 18], mehrere Quellen mit Semikolon [@TD15; @Kohm2025]. Das Literaturverzeichnis entsteht automatisch. Fußnoten stehen direkt im Text.^[Eine Fußnote.]

## Tabellen

| Element    | Markdown        |
|------------|-----------------|
| fett       | `**Text**`      |
| Zitat      | `[@ME12]`       |
| Kapitel    | `# Titel`       |

: Markdown-Schreibweisen (die Zeile mit Doppelpunkt ist die Beschriftung)

## Abbildungen

Ein Bild mit Titel in Anführungszeichen wird zur Abbildung mit Beschriftung und erscheint im Abbildungsverzeichnis. Eigene Bilder gehören in den Ordner `images/`.

![Beispielbild](example-image-a.pdf "Ein Beispielbild")

## Quelltext

```python
def hallo(name: str) -> str:
    return f"Hallo {name}!"
```

## Querverweise und LaTeX

Überschriften bekommen mit `{#sec:name}` eine Kennung. Verweise darauf und auf alles andere erfolgen mit einem LaTeX-Befehl als Rohtext: siehe Abschnitt `\ref{sec:zitieren}`{=latex}. Genauso lassen sich einzelne LaTeX-Befehle einbetten, etwa eine Formel `$\bar{x} = \frac{1}{n} \sum_{i=1}^{n} x_i$`{=latex}.

Für nummerierte Formeln, Algorithmen oder Abbildungen mit eigenem Label ist LaTeX besser geeignet. Dafür lässt sich jederzeit ein Kapitel als `.tex`-Datei schreiben und in `main.tex` mit `\input{...}` einbinden.
