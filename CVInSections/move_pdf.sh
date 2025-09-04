#!/bin/bash

# Full path to the .tex file
TEXFILE=$(realpath "$1")
# Directory and base name
TEXDIR=$(dirname "$TEXFILE")
BASENAME=$(basename "$TEXFILE" .tex)
if ! grep -q '\\documentclass' "$TEXFILE"; then
  echo "❌ This doesn't seem to be a standalone LaTeX document.">&2
  exit 1
fi

# Ensure build folder exists
mkdir -p "$TEXDIR/build"

# Run pdflatex with output into build/
pdflatex -interaction=nonstopmode -output-directory="$TEXDIR/build" "$TEXFILE">&2
if [ $? -ne 0 ]; then
  echo "❌ pdflatex failed on first pass.">&2
  exit 1
fi
bibtex build/$BASENAME>&2
if [ $? -ne 0 ]; then
  echo "❌ BibTeX failed.">&2
  exit 1
fi
pdflatex -interaction=nonstopmode -output-directory="$TEXDIR/build" "$TEXFILE">&2
if [ $? -ne 0 ]; then
  echo "❌ pdflatex failed on second pass.">&2
  exit 1
fi

# Move the resulting PDF to the same folder as the .tex file
if [ -f "$TEXDIR/build/${BASENAME}.pdf" ]; then
  mv "$TEXDIR/build/${BASENAME}.pdf" "$TEXDIR/"
  echo "✅ PDF moved to: $TEXDIR/${BASENAME}.pdf"
else
  echo "❌ PDF not found. Build may have failed.">&2
  exit 1
fi

