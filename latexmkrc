# latexmk-Konfiguration (wird von latexmk, Overleaf und VS Code LaTeX Workshop gelesen)
#
#   latexmk                  PDF mit pdfLaTeX erzeugen (main.tex)
#   latexmk -lualatex        PDF mit LuaLaTeX erzeugen (nötig für Markdown-Kapitel ohne Shell-Escape)
#   latexmk -c               Hilfsdateien löschen, PDF behalten

@default_files = ('main.tex');
$pdf_mode = 1;            # pdfLaTeX; auf der Kommandozeile mit -lualatex überschreibbar
$bibtex_use = 2;          # Literaturverzeichnis mit biber (biblatex), .bbl beim Aufräumen löschen
$recorder = 1;
$clean_ext = 'bbl run.xml lol loa nav snm synctex.gz markdown.in markdown.lua markdown.out';
