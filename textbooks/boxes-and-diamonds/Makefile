.PHONY: FORCE_MAKE

all: bd-screen.pdf bd-print.pdf bd-print-cover.pdf index.html

# a capa lê o número de páginas do PDF de impressão
bd-print-cover.pdf: bd-print.pdf

print: bd-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $<

index.html: README.md ../../../../misc/index-template.html bd-screen.pdf
	convert bd-screen.pdf[0] bd.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

