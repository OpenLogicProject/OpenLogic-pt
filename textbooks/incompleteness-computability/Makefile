.PHONY: FORCE_MAKE

all: ic-screen-pt.pdf ic-print-pt.pdf ic-print-cover-pt.pdf index.html

# a capa lê o número de páginas do PDF de impressão
ic-print-cover-pt.pdf: ic-print-pt.pdf

print: ic-print-pt.pdf

%-pt.pdf: %.tex FORCE_MAKE
	latexmk -r ../../latexmkrc $<

index.html: README.md ../../../../misc/index-template.html ic-screen-pt.pdf
	convert ic-screen-pt.pdf[0] ic.png
	pandoc --template ../../../../misc/index-template.html -f markdown -t html -o index.html README.md

clean:
	latexmk -r ../../latexmkrc -c ic-screen.tex ic-print.tex ic-print-cover.tex

