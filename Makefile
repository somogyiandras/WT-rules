LAYOUTDIR := layout
FIGDIR := figures
TEXTDIR := text

layoutfiles := $(wildcard $(LAYOUTDIR)/*.tex)

svgfiles := $(wildcard $(FIGDIR)/*.svg)
pdfpages := $(svgfiles:.svg=.pdf)
textfiles := $(wildcard $(TEXTDIR)/*.txt)

szabalyok.pdf: main.tex $(layoutfiles) $(pdfpages) $(textfiles)
	texfot latexmk -lualatex -file-line-error -halt-on-error -jobname=szabalyok main.tex

$(pdfpages): $(FIGDIR)/%.pdf: $(FIGDIR)/%.svg
	inkscape --export-type=pdf --export-filename=$@ $<

.PHONY: warnings errors overfull underfull

warnings: pattern := Warning|Missing character|Overfull|Underfull
errors: pattern := ^!|Error|^.+:[0-9]+:
overfull: pattern := Overfull
underfull: pattern := Underfull
overfull underfull: context := -B1 -A3

# A grep 1-es kódja üres találati listát jelent, a többi hibát továbbadjuk.
warnings errors overfull underfull:
	@grep --color=auto -nE $(context) '$(pattern)' szabalyok.log || test $$? -eq 1
