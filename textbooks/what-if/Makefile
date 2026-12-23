# Localized Textbook Makefile
# Requires a localized latexmkrc in locale/pt
# Change as needed and place in locale/pt/textbooks/what-if/

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk -r ../../latexmkrc on whichever tex file you want to compile

.PHONY: FORCE_MAKE all print clean

all: wi-screen-pt.pdf wi-print-pt.pdf wi-print-cover-pt.pdf index.html

print: wi-print-pt.pdf wi-print-cover-pt.pdf

wi-print-cover-pt.pdf: wi-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html wi-screen-pt.pdf
	convert wi-screen-pt.pdf[0] wi.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c wi-screen.tex wi-print.tex wi-print-cover.tex
