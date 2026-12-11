#!/usr/bin/env bash
# Erzeugt dist/dhbw-thesis-<version>.zip: Overleaf-fertig, main.tex im Wurzelverzeichnis, ohne Build-Artefakte.
# Welche Dateien fehlen (CI, Skripte), steht in .gitattributes (export-ignore).
#
#   scripts/make-release-zip.sh v2.0.0 [git-ref]
set -euo pipefail

version=${1:?Version angeben, z. B. v2.0.0}
ref=${2:-HEAD}
root=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$root/dist"
out="$root/dist/dhbw-thesis-$version.zip"
git -c safe.directory="$root" -C "$root" archive --format=zip -o "$out" "$ref"
echo "$out"
