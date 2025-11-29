#!/bin/bash
pandoc -s math.md -o math.pdf \
  --pdf-engine=xelatex \
  --lua-filter=handoffs-filter.lua \
  -V mainfont="DejaVu Serif" \
  -V monofont="Menlo" \
  -V mathfont="STIX Two Math" \
  -V papersize=a4 \
  -V geometry:"top=3cm, bottom=3cm, left=3cm, right=3cm" \
  -H header.tex
