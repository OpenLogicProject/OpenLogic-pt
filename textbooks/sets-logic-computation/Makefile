# Localized Textbook Makefile
# Requires a localized latexmkrc in locale/pt
# Change as needed and place in locale/pt/textbooks/sets-logic-computation/

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk -r ../../latexmkrc on whichever tex file you want to compile

.PHONY: FORCE_MAKE all print clean

all: slc-screen-pt.pdf slc-print-pt.pdf slc-print-cover-pt.pdf index.html

print: slc-print-pt.pdf slc-print-cover-pt.pdf

slc-print-cover-pt.pdf: slc-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html slc-screen-pt.pdf
	convert slc-screen-pt.pdf[0] slc.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c slc-screen.tex slc-print.tex slc-print-cover.tex
