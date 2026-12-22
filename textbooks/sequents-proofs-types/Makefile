.PHONY: FORCE_MAKE

all: spt-screen-pt.pdf spt-print-pt.pdf spt-print-cover-pt.pdf index.html

# a capa lê o número de páginas do PDF de impressão
spt-print-cover-pt.pdf: spt-print-pt.pdf

print: spt-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html spt-screen-pt.pdf
	convert spt-screen-pt.pdf[0] spt.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md
