.PHONY: FORCE_MAKE

all: settheory-screen.pdf settheory-print.pdf settheory-print-cover.pdf index.html

# a capa lê o número de páginas do PDF de impressão
settheory-print-cover.pdf: settheory-print.pdf

print: settheory-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $<

index.html: README.md ../../../../misc/index-template.html settheory-screen.pdf
	convert settheory-screen.pdf[0] settheory.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md
