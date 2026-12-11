# Example Chapter in Markdown {#chap:markdown}

This chapter is written in **Markdown** (file `chapters/en/03-markdown.md`) and included in `main.tex` with `\dhbwmarkdown{...}`. The LaTeX package *markdown* does the work. It works with LuaLaTeX without further settings and with pdfLaTeX only if shell escape is enabled (which is the case on Overleaf).

## What Markdown can do {#sec:markdown-features}

- Headings, paragraphs, **bold**, *italics* and `inline code`
- Bulleted and numbered lists
- Citations from `bibliography.bib` as in Pandoc: [@ME12, p. 18] or several [@TD15; @Kohm2025]
- Footnotes^[A footnote, written directly in the text.]
- Tables with captions, code blocks and images
- Cross-references to headings with an identifier, e.g. to the chapter `{#chap:markdown}`

Individual LaTeX commands can be embedded as raw text, such as an abbreviation `\ac{DHBW}`{=latex} or a reference to `\autoref{sec:formeln}`{=latex}.

| Element    | Markdown        | LaTeX                 |
|------------|-----------------|-----------------------|
| bold       | `**Text**`      | `\textbf{Text}`       |
| citation   | `[@ME12]`       | `\autocite{ME12}`     |
| chapter    | `# Title`       | `\chapter{Title}`     |

: Markdown and LaTeX compared

```python
def hello(name: str) -> str:
    return f"Hello {name}!"
```

An image with a title in quotation marks becomes a figure with a caption and appears in the list of figures:

![Example image](example-image-a.pdf "Example figure from a Markdown chapter")

## Limitations

Markdown is well suited for running text. For floats with their own label, numbered equations, algorithms or precise placement, LaTeX remains the better tool; Markdown and LaTeX chapters can be mixed freely.
