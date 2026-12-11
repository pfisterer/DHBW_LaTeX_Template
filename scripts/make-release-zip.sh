#!/usr/bin/env bash
# Erzeugt das Overleaf-fertige Zip (main.tex im Wurzelverzeichnis, ohne Build-Artefakte):
#   dist/dhbw-thesis-<version>.zip     Inhalt des Repositorys; was fehlt, steht in .gitattributes unter export-ignore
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
