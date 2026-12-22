.PHONY: FORCE_MAKE

all: wi-screen-pt.pdf wi-print-pt.pdf wi-print-cover-pt.pdf index.html

# a capa lê o número de páginas do PDF de impressão
wi-print-cover-pt.pdf: wi-print-pt.pdf

print: wi-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html wi-screen-pt.pdf
	convert wi-screen-pt.pdf[0] wi.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

