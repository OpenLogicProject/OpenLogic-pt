.PHONY: FORCE_MAKE

all: settheory-screen-pt.pdf settheory-print-pt.pdf settheory-print-cover-pt.pdf index.html

# a capa lê o número de páginas do PDF de impressão
settheory-print-cover-pt.pdf: settheory-print-pt.pdf

print: settheory-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html settheory-screen-pt.pdf
	convert settheory-screen-pt.pdf[0] settheory.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md
