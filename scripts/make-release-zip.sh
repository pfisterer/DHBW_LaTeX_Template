#!/usr/bin/env bash
# Erzeugt die beiden Overleaf-fertigen Zips (main.tex jeweils im Wurzelverzeichnis, ohne Build-Artefakte):
#   dist/dhbw-thesis-<version>.zip     LaTeX-Vorlage (Inhalt des Repositorys; was fehlt, steht in .gitattributes unter export-ignore)
#   dist/dhbw-markdown-<version>.zip   Markdown-Variante: starter-markdown/ plus Klasse, Sprachdateien, Bilder, metadata.tex, bibliography.bib, latexmkrc, LICENSE, NOTICE
#
#   scripts/make-release-zip.sh v2.0.0 [git-ref]
set -euo pipefail

version=${1:?Version angeben, z. B. v2.0.0}
ref=${2:-HEAD}
root=$(cd "$(dirname "$0")/.." && pwd)
git() { command git -c safe.directory="$root" -C "$root" "$@"; }
mkdir -p "$root/dist"

thesis="$root/dist/dhbw-thesis-$version.zip"
git archive --format=zip -o "$thesis" "$ref"
echo "$thesis"

markdown="$root/dist/dhbw-markdown-$version.zip"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git archive --format=tar "$ref" dhbw-thesis.cls lang images metadata.tex bibliography.bib latexmkrc LICENSE NOTICE | tar xf - -C "$tmp"
git archive --format=tar "$ref:starter-markdown" | tar xf - -C "$tmp"
rm -f "$markdown"
(cd "$tmp" && zip -qrX "$markdown" .)
echo "$markdown"
