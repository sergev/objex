PANDOC ?= pandoc
PYTHON ?= python3

# gfm_auto_identifiers: heading anchors as on GitHub.
PANDOCFLAGS = -f markdown+gfm_auto_identifiers --pdf-engine=typst \
	--pdf-engine-opt=--root=. --include-in-header=tables.typ \
	-V papersize=us-letter -V margin-x=2cm -V margin-y=2cm

PDFS = $(patsubst %.md,%.pdf,$(wildcard *.md))

# Each figures/NAME.py prints figures/NAME.svg; svg.py is the module they
# share. The SVGs are kept in git, for GitHub.
MODULES = figures/svg.py
FIGURES = $(patsubst %.py,%.svg,$(filter-out $(MODULES),$(wildcard figures/*.py)))

all: $(FIGURES) $(PDFS)

figures: $(FIGURES)

figures/%.svg: figures/%.py $(MODULES)
	cd figures && $(PYTHON) -B $*.py > $*.svg

%.pdf: %.md tables.typ $(FIGURES)
	$(PANDOC) $(PANDOCFLAGS) $< -o $@

clean:
	rm -f $(PDFS)

.PHONY: all figures clean
