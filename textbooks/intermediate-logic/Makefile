.PHONY: FORCE_MAKE

all: il-screen.pdf il-print.pdf il-print-cover.pdf index.html

# a capa lê o número de páginas do PDF de impressão
il-print-cover.pdf: il-print.pdf

print: il-print.pdf

%.pdf: %.tex FORCE_MAKE
	latexmk -dvi- -ps- -pdf $<

index.html: README.md ../../../../misc/index-template.html il-screen.pdf
	convert il-screen.pdf[0] il.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -c il-screen.tex il-print.tex il-print-cover.tex


