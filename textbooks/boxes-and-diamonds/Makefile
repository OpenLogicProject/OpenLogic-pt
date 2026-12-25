# Localized Textbook Makefile
# Requires a localized latexmkrc in locale/pt
# Change as needed and place in locale/pt/textbooks/boxes-and-diamonds/

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk -r ../../latexmkrc on whichever tex file you want to compile

.PHONY: FORCE_MAKE all print clean

all: bd-screen-pt.pdf bd-print-pt.pdf bd-print-cover-pt.pdf index.html

print: bd-print-pt.pdf bd-print-cover-pt.pdf

bd-print-cover-pt.pdf: bd-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html bd-screen-pt.pdf
	convert bd-screen-pt.pdf[0] bd.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c bd-screen.tex bd-print.tex bd-print-cover.tex
