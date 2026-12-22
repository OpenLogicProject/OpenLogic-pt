# Configuração do latexmk para toda a edição em português: o texto completo e os livros.
# Nesta pasta o latexmk lê este ficheiro sozinho. Num livro: latexmk -r ../../latexmkrc settheory-screen

# pdfLaTeX, sem DVI nem PostScript
$pdf_mode = 1;
$dvi_mode = 0;
$postscript_mode = 0;

# Acrescenta a língua ao nome do PDF: settheory-screen-pt.pdf
$jobname = '%A-pt';

# Passa sempre para a pasta do texto que se compila
$do_cd = 1;

# Glossário (sets-logic-computation): gera <nome>.gls a partir de <nome>.glo
add_cus_dep('glo', 'gls', 0, 'makeglossaries_from_glo');
sub makeglossaries_from_glo {
    my ($base) = fileparse( $_[0] );
    system("makeglossaries", $base);
}

# Com o biblatex, o texto completo precisa de mais passagens do que as 5 que
# o latexmk faz por omissão.
$max_repeat = 8;
