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

# NO BIB IN CL
#bibtex build/$BASENAME
#pdflatex -output-directory="$TEXDIR/build" "$TEXFILE"

# Move the resulting PDF to the same folder as the .tex file
if [ -f "$TEXDIR/build/${BASENAME}.pdf" ]; then
  mv "$TEXDIR/build/${BASENAME}.pdf" "$TEXDIR/"
  echo "✅ PDF moved to: $TEXDIR/${BASENAME}.pdf">&2
else
  echo "❌ PDF not found. Build may have failed.">&2
  exit 1
fi
python convertToText.py "$TEXFILE"

