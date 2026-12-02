#!/usr/bin/env sh
set -eu

cd "$(dirname "$0")"
mkdir -p _includes

tmp_file="_includes/pubs.html.tmp"
trap 'rm -f "$tmp_file"' EXIT

bibble bib/pubs.bib bib/publications.tmpl > "$tmp_file"
mv "$tmp_file" _includes/pubs.html
