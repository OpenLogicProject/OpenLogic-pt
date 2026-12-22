.PHONY: FORCE_MAKE

all: bd-screen-pt.pdf bd-print-pt.pdf bd-print-cover-pt.pdf index.html

# a capa lê o número de páginas do PDF de impressão
bd-print-cover-pt.pdf: bd-print-pt.pdf

print: bd-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html bd-screen-pt.pdf
	convert bd-screen-pt.pdf[0] bd.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

