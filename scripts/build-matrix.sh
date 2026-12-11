#!/usr/bin/env bash
# Baut alle Arten der Arbeit mit und ohne Sperrvermerk für eine Engine und eine Sprache (wird von der CI genutzt). Alle Varianten sind PDF/A wie in main.tex, außer <engine>-<lang>-ohne-pdfa (PDFA=0).
#
#   scripts/build-matrix.sh <pdflatex|lualatex> <de|en>
set -uo pipefail

engine=$1; lang=$2
here=$(dirname "$0")
failed=0
for type in projektarbeit studienarbeit bachelorarbeit masterarbeit; do
  for sperrvermerk in false true; do
    "$here/build-variant.sh" "$engine-$lang-$type-sperrvermerk-$sperrvermerk" "$engine" "lang=$lang, type=$type, sperrvermerk=$sperrvermerk" || failed=1
  done
done

# Weitere Optionen einmal pro Engine und Sprache
"$here/build-variant.sh" "$engine-$lang-serif-authoryear-index" "$engine" "lang=$lang, font=serif, citestyle=authoryear, autocite=footnote, index=true" || failed=1
if [ "$engine" = lualatex ]; then
  "$here/build-variant.sh" "$engine-$lang-markdown" "$engine" "lang=$lang, markdown=true" || failed=1
  PDFA=0 "$here/build-variant.sh" "$engine-$lang-ohne-pdfa" "$engine" "lang=$lang, markdown=true" || failed=1
else
  "$here/build-variant.sh" "$engine-$lang-markdown" "$engine" "lang=$lang, markdown=true" -shell-escape || failed=1
  PDFA=0 "$here/build-variant.sh" "$engine-$lang-ohne-pdfa" "$engine" "lang=$lang, markdown=true" -shell-escape || failed=1
fi
exit $failed
