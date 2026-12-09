#!/bin/sh
# Assembles the book from its chapter sources in book/ into site/index.html.
# Chapter files are book/NN-*.html (sorted by name); _head.html and _tail.html wrap them.
set -eu

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/site"
cat "$ROOT/book/_head.html" "$ROOT"/book/[0-9][0-9]-*.html "$ROOT/book/_tail.html" > "$ROOT/site/index.html"
echo "Built site/index.html from $(ls "$ROOT"/book/[0-9][0-9]-*.html | wc -l) parts"
