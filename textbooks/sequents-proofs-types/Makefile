.PHONY: FORCE_MAKE

all: spt-screen.pdf spt-print.pdf spt-print-cover.pdf index.html

# a capa lê o número de páginas do PDF de impressão
spt-print-cover.pdf: spt-print.pdf

print: spt-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $<

index.html: README.md ../../../../misc/index-template.html spt-screen.pdf
	convert spt-screen.pdf[0] sp.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md
