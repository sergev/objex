// Included by pandoc into each document (see Makefile): table cells are
// set ragged right and without hyphenation, as narrow columns need.
#show table: set par(justify: false)
#show table: set text(hyphenate: false)
// Code: 9 pt in blocks, 9.5 pt inline, against 11 pt text.
#show raw.where(block: true): set text(size: 9pt)
#show raw.where(block: false): set text(size: 9.5pt)
// Long tables, which pandoc puts in figures, may break across pages.
#show figure: set block(breakable: true)
// Figures are printed at the text width; their fonts are sized for it
// (figures/svg.py).
#set image(width: 100%)
