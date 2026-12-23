# Localized Textbook Makefile
# Requires a localized latexmkrc in locale/pt
# Change as needed and place in locale/pt/textbooks/incompleteness-computability/

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk -r ../../latexmkrc on whichever tex file you want to compile

.PHONY: FORCE_MAKE all print clean

all: ic-screen-pt.pdf ic-print-pt.pdf ic-print-cover-pt.pdf index.html

print: ic-print-pt.pdf ic-print-cover-pt.pdf

ic-print-cover-pt.pdf: ic-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html ic-screen-pt.pdf
	convert ic-screen-pt.pdf[0] ic.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c ic-screen.tex ic-print.tex ic-print-cover.tex
