# Open Logic Project, Portuguese localization
# Makefile

# YOU DO NOT HAVE TO USE THIS MAKEFILE
# Just run latexmk on whichever tex file you want to compile
# The job of this makefile is to compile *everything*

# Requires latexmk https://www.ctan.org/pkg/latexmk/ and pdfLaTeX.
# The file latexmkrc adds -pt to the names of the PDFs.
# The index pages also require pandoc http://pandoc.org/ and ImageMagick.

.PHONY : FORCE_MAKE all everything textbooks clean clean-all

ALLTEXFILES = open-logic-debug.tex open-logic-complete.tex \
	$(shell grep 'INPUT content/.*/.*\.tex' open-logic-debug-pt.fls | uniq | sed 's/INPUT //g' )

ALLPDFFILES = $(ALLTEXFILES:.tex=-pt.pdf)

# List all the textbooks you have translated
TEXTBOOKS = sets-logic-computation incompleteness-computability \
	boxes-and-diamonds set-theory intermediate-logic \
	what-if sequents-proofs-types

all: open-logic-debug-pt.pdf open-logic-complete-pt.pdf index.html

everything: $(ALLPDFFILES) index.html

textbooks: FORCE_MAKE
	for text in $(TEXTBOOKS) ; do \
		$(MAKE) -C textbooks/$$text all ;\
	done

%-pt.pdf : %.tex FORCE_MAKE
	latexmk -r latexmkrc -cd $<

clean:
	latexmk -r latexmkrc -cd -c $(ALLTEXFILES)

clean-all:
	latexmk -r latexmkrc -cd -C $(ALLTEXFILES)

index.html: FORCE_MAKE
	cp INDEX.md index-pt.md
	echo "<h2>Partes, cap&iacute;tulos, se&ccedil;&otilde;es</h2>" >> index-pt.md
	../../misc/htmltoc content content | sed -e "1d" -e 's/\.pdf>/-pt.pdf>/g' >> index-pt.md
	echo "<p>Revis&atilde;o Git <code>" >> index-pt.md
	grep shash .git/gitHeadInfo.gin |sed 's/[^{]*{\([^}]*\)},/\1/' >>index-pt.md
	grep authsdate .git/gitHeadInfo.gin |sed 's/[^{]*{\([^}]*\)},/(\1)/' >> index-pt.md
	echo "</code></p>" >> index-pt.md
	pandoc index-pt.md --template ../../misc/index-template.html -o index.html
