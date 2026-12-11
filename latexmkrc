# latexmk-Konfiguration (wird von latexmk, Overleaf und VS Code LaTeX Workshop gelesen)
#
#   latexmk                  PDF mit LuaLaTeX erzeugen (main.tex), Standard
#   latexmk -pdf             PDF mit pdfLaTeX erzeugen (Alternative; Markdown-Kapitel dann nur mit -shell-escape)
#   latexmk -c               Hilfsdateien löschen, PDF behalten
#
# Overleaf wählt die Engine über das Menü (Compiler) und übergibt sie latexmk auf der Kommandozeile; $pdf_mode hier gilt dort also nicht.

@default_files = ('main.tex');
$pdf_mode = 4;            # LuaLaTeX; auf der Kommandozeile mit -pdf (pdfLaTeX) überschreibbar
$bibtex_use = 2;          # Literaturverzeichnis mit biber (biblatex), .bbl beim Aufräumen löschen
$recorder = 1;
$clean_ext = 'bbl run.xml lol loa nav snm synctex.gz markdown.in markdown.lua markdown.out';
