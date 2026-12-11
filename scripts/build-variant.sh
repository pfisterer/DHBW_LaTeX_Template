#!/usr/bin/env bash
# Kompiliert die Vorlage mit bestimmten Klassenoptionen in einem frischen Verzeichnis und prüft das Ergebnis.
#
#   scripts/build-variant.sh <name> <pdflatex|lualatex> "<Klassenoptionen>" [weitere latexmk-Argumente]
#   Leere Klassenoptionen ("") übernehmen die Optionen aus main.tex.
#   z. B. scripts/build-variant.sh en-master lualatex "lang=en, type=masterarbeit, sperrvermerk=true"
#   PDFA=0 scripts/build-variant.sh ohne-pdfa lualatex ""   kommentiert die Zeile \DocumentMetadata in main.tex aus (ohne PDF/A); Standard ist PDF/A wie in main.tex
#
# Ergebnis: build/<name>/main.pdf. Der Exit-Code ist ungleich 0 bei LaTeX-Fehlern sowie bei undefinierten Verweisen oder Zitaten.
set -euo pipefail

name=$1; engine=$2; options=$3; shift 3
root=$(cd "$(dirname "$0")/.." && pwd)
dir="$root/build/$name"
rm -rf "$dir"; mkdir -p "$dir"

# Nur die Dateien der Vorlage kopieren (wie im Release-Zip), keine Build-Artefakte
(cd "$root" && git -c safe.directory="$root" ls-files -co --exclude-standard -- . ':!build' ':!.github' ':!scripts' | tar cf - -T -) | tar xf - -C "$dir"

# Standard (PDFA=1): PDF/A wie in main.tex, die Zeile \DocumentMetadata{pdfstandard=...} muss aktiv sein. PDFA=0: die Zeile auskommentieren.
grep -q '^\\DocumentMetadata{' "$dir/main.tex" || { echo "Aktive Zeile \\DocumentMetadata in main.tex nicht gefunden" >&2; exit 2; }
if [ "${PDFA:-1}" = 0 ]; then
  perl -pi -e 's/^(\\DocumentMetadata\{)/% $1/' "$dir/main.tex"
  ! grep -q '^\\DocumentMetadata{' "$dir/main.tex" || { echo "Zeile \\DocumentMetadata konnte nicht auskommentiert werden" >&2; exit 2; }
fi

# Leere Optionen ("") lassen main.tex unverändert
if [ -n "$options" ]; then
  perl -pi -e "s/^\\\\documentclass\\[[^\\]]*\\]\\{dhbw-thesis\\}/\\\\documentclass[$options]{dhbw-thesis}/" "$dir/main.tex"
  grep -qF "\\documentclass[$options]{dhbw-thesis}" "$dir/main.tex" || { echo "Klassenoptionen konnten nicht gesetzt werden" >&2; exit 2; }
fi

case $engine in
  pdflatex) flag=-pdf ;;
  lualatex) flag=-lualatex ;;
  *) echo "Unbekannte Engine: $engine" >&2; exit 2 ;;
esac

status=0
(cd "$dir" && latexmk "$flag" -interaction=nonstopmode -halt-on-error -file-line-error "$@" main.tex) > "$dir/latexmk.out" 2>&1 || status=$?

log="$dir/main.log"
errors=$(grep -cE '^(! |.*:[0-9]+: )' "$log" || true)
warnings=$(grep -c 'Warning' "$log" || true)
undefined=$(grep -cE '(Reference|Citation|reference) .* undefined|There were undefined' "$log" || true)
echo "$name ($engine; $options): latexmk=$status errors=$errors warnings=$warnings undefined=$undefined"

if [ "$status" -ne 0 ] || [ "$errors" -ne 0 ] || [ "$undefined" -ne 0 ]; then
  tail -n 40 "$dir/latexmk.out" >&2
  grep -E -A3 '^(! |.*:[0-9]+: )|undefined' "$log" >&2 || true
  exit 1
fi
