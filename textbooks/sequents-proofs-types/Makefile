# Localized Textbook Makefile
# Requires a localized latexmkrc in locale/pt
# Change as needed and place in locale/pt/textbooks/sequents-proofs-types/

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk -r ../../latexmkrc on whichever tex file you want to compile

.PHONY: FORCE_MAKE all print clean

all: spt-screen-pt.pdf spt-print-pt.pdf spt-print-cover-pt.pdf index.html

print: spt-print-pt.pdf spt-print-cover-pt.pdf

spt-print-cover-pt.pdf: spt-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html spt-screen-pt.pdf
	convert spt-screen-pt.pdf[0] spt.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c spt-screen.tex spt-print.tex spt-print-cover.tex
