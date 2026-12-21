.PHONY: FORCE_MAKE

all: ic-screen.pdf ic-print.pdf ic-print-cover.pdf index.html

# a capa lê o número de páginas do PDF de impressão
ic-print-cover.pdf: ic-print.pdf

print: ic-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $<

index.html: README.md ../../../../misc/index-template.html ic-screen.pdf
	convert ic-screen.pdf[0] ic.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c ic-screen.tex ic-print.tex ic-print-cover.tex

