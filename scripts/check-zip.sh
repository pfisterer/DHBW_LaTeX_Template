#!/usr/bin/env bash
# Entpackt ein Release-Zip in ein frisches Verzeichnis (wie beim Hochladen auf Overleaf), kompiliert main.tex und prüft auf Fehler und undefinierte Verweise.
#
#   scripts/check-zip.sh <zip> [pdf-ziel] [weitere latexmk-Argumente]
#   z. B. scripts/check-zip.sh dist/dhbw-markdown-v2.0.0.zip dist/dhbw-markdown-v2.0.0.pdf
#         scripts/check-zip.sh dist/dhbw-markdown-v2.0.0.zip "" -pdf -shell-escape   (wie Overleaf mit pdfLaTeX)
# Ohne weitere Argumente gilt die latexmkrc aus dem Zip (LuaLaTeX).
set -euo pipefail

zip=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
pdf=${2:-}
shift $(( $# >= 2 ? 2 : 1 ))
if [ -n "$pdf" ]; then pdf=$(cd "$(dirname "$pdf")" && pwd)/$(basename "$pdf"); fi
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
unzip -q "$zip"
test -f main.tex
status=0
latexmk -interaction=nonstopmode -halt-on-error -file-line-error "$@" main.tex > latexmk.out 2>&1 || status=$?
undefined=$(grep -cE '(Reference|Citation|reference) .* undefined|There were undefined' main.log || true)
echo "$(basename "$zip") ($*): latexmk=$status undefined=$undefined $(head -1 main.log | cut -c1-40)"
if [ "$status" -ne 0 ] || [ "$undefined" -ne 0 ]; then
  tail -n 40 latexmk.out >&2
  grep -E -A3 '^(! |.*:[0-9]+: )|undefined' main.log >&2 || true
  exit 1
fi
if [ -n "$pdf" ]; then cp main.pdf "$pdf"; fi
