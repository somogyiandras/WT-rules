OUTPUT ?= szabalyok

LAYOUTDIR := layout
FIGDIR := figures
COMPONENTDIR := $(FIGDIR)/components
TEXTDIR := text

layoutfiles := $(wildcard $(LAYOUTDIR)/*.tex)

svgfiles := $(wildcard $(FIGDIR)/*.svg)
components := $(wildcard $(COMPONENTDIR)/*.svg)
pdfpages := $(svgfiles:.svg=.pdf)
textfiles := $(wildcard $(TEXTDIR)/*.txt)

$(OUTPUT).pdf: main.tex $(layoutfiles) $(pdfpages) $(textfiles)
	texfot latexmk -lualatex -file-line-error -halt-on-error -jobname=$(OUTPUT) main.tex

# A versenyterület ábráira vonatkozik. Példa másik fontkönyvtárra:
# make FONTFAMILY="Source Sans 3" FONTDIR=fonts/SourceSans3
FONTFAMILY ?= Inter
FONTDIR ?= fonts/$(FONTFAMILY)
# A shell a szóközt tartalmazó neveket is egyben kapja meg.
export FONTFAMILY FONTDIR

courts := $(filter $(FIGDIR)/octogon_%.pdf $(FIGDIR)/square_%.pdf,$(pdfpages))
fontconfig := $(OUTPUT)-figures.conf

# A sans-serif helyére az export idejére a kiválasztott család kerül.
define figure_config_xml
<fontconfig>
  <dir prefix="cwd">$(FONTDIR)</dir>
  <cachedir prefix="xdg">fontconfig</cachedir>
  <match target="pattern">
    <test name="family"><string>sans-serif</string></test>
    <edit name="family" mode="assign" binding="strong">
      <string>$(FONTFAMILY)</string>
    </edit>
  </match>
</fontconfig>
endef
$(fontconfig): export figure_config = $(figure_config_xml)

# A make a parancssori változók módosítását magától nem érzékeli.
# Mindig összehasonlítjuk a konfigurációt, de csak változáskor írjuk felül.
.PHONY: FORCE
FORCE:

# Az fc-match mintájában a kötőjelet védeni kell, különben méretet jelöl.
$(fontconfig): FORCE
	@set -e; tmp=$$(mktemp "$(CURDIR)/$@.XXXXXX"); trap 'rm -f "$$tmp"' EXIT; \
	printf '%s\n' "$$figure_config" > "$$tmp"; \
	family=$$(FONTCONFIG_FILE="$$tmp" fc-match -f '%{family[0]}' 'sans\-serif'); \
	if [ -z "$$family" ] || [ "$$family" != "$$FONTFAMILY" ]; then \
		echo "A kért betűcsalád nem található: $$FONTFAMILY ($$FONTDIR)" >&2; exit 1; \
	fi; \
	if ! cmp -s "$$tmp" "$@" || [ "$$(find "$$FONTDIR" -type f -newer "$@" -print -quit)" ]; then \
		mv "$$tmp" "$@"; \
	fi

$(courts): $(components)

$(courts): $(FIGDIR)/%.pdf: $(FIGDIR)/%.svg $(fontconfig) Makefile
	FONTCONFIG_FILE="$(CURDIR)/$(fontconfig)" inkscape --export-type=pdf --export-filename=$@ $<

$(FIGDIR)/%.pdf: $(FIGDIR)/%.svg
	inkscape --export-type=pdf --export-filename=$@ $<

.PHONY: warnings errors overfull underfull

warnings: pattern := Warning|Missing character|Overfull|Underfull
errors: pattern := ^!|Error|^.+:[0-9]+:
overfull: pattern := Overfull
underfull: pattern := Underfull
overfull underfull: context := -B1 -A3

# A grep 1-es kódja üres találati listát jelent, a többi hibát továbbadjuk.
warnings errors overfull underfull:
	@grep --color=auto -nE $(context) '$(pattern)' $(OUTPUT).log || test $$? -eq 1
