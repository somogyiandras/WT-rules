LAYOUTDIR := layout
FIGDIR := figures
TEXTDIR := text

layoutfiles := $(wildcard $(LAYOUTDIR)/*.tex)

svgfiles := $(wildcard $(FIGDIR)/*.svg)
pdfpages := $(svgfiles:.svg=.pdf)
textfiles := $(wildcard $(TEXTDIR)/*.txt)

szabalyok.pdf: main.tex $(layoutfiles) $(pdfpages) $(textfiles)
	latexmk -lualatex -jobname=szabalyok main.tex

$(pdfpages): $(FIGDIR)/%.pdf: $(FIGDIR)/%.svg
	inkscape --export-type=pdf --export-filename=$@ $<
