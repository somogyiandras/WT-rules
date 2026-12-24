FIGDIR := figures
TEXTDIR := text

svgfiles := $(wildcard $(FIGDIR)/*.svg)
pdfpages := $(svgfiles:.svg=.pdf)
textfiles := $(wildcard $(TEXTDIR)/*.txt)

szabalyok.pdf: main.tex $(pdfpages) $(textfiles)
	latexmk -lualatex -jobname=szabalyok main.tex

$(pdfpages): $(FIGDIR)/%.pdf: $(FIGDIR)/%.svg
	inkscape --export-type=pdf --export-filename=$@ $<
