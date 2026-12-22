.PHONY: FORCE_MAKE

all: il-screen-pt.pdf il-print-pt.pdf il-print-cover-pt.pdf index.html

# a capa lê o número de páginas do PDF de impressão
il-print-cover-pt.pdf: il-print-pt.pdf

print: il-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html il-screen-pt.pdf
	convert il-screen-pt.pdf[0] il.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c il-screen.tex il-print.tex il-print-cover.tex


