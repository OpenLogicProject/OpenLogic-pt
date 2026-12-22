# Incompletude e Computabilidade

[![Capa do livro](https://builds.openlogicproject.org/locale/pt/textbooks/incompleteness-computability/ic.png)](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/ic-screen-pt.pdf)

_Incompletude e Computabilidade: Uma Introdução Aberta aos Teoremas de
Gödel_ é a **tradução e adaptação para o português (pt-BR), de Pedro
Sá de Lima**, de _Incompleteness and Computability: An Open Introduction to
Gödel's Theorems_, de Richard Zach: um livro-texto sobre os teoremas da
incompletude de Gödel e a teoria da computabilidade, desenvolvido para o
curso Logic III de Calgary e baseado no Open Logic Project. Ele cobre a
teoria das funções recursivas, a aritmetização da sintaxe, o primeiro e o
segundo teoremas da incompletude, os modelos da aritmética, a lógica de
segunda ordem e o cálculo lambda.

Esta pasta contém apenas os arquivos de driver LaTeX, a configuração e o
material próprio do livro traduzido (`include/`). O **conteúdo
traduzido** está na raiz deste mesmo repositório
(`locale/pt/content/`), e a compilação também requer o _Open Logic Text_
inglês, para as macros comuns, os arquivos de classe, os recursos
gráficos e o material ainda não traduzido.

Os PDFs da edição mais recente estão anexados ao [release mais
recente](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest):

- [Versão para tela](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/ic-screen-pt.pdf)
- [Versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/ic-print-pt.pdf)
- [Capa da versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/ic-print-cover-pt.pdf)

## Como isto está organizado

Os livros ingleses são gerados a partir de arquivos de driver em
`OpenLogic/textbooks/`. As edições **portuguesas** ficam no repositório de
localização `OpenLogic-pt`, clonado em `locale/pt/`:

```
OpenLogic/                                     # original inglês: sty/, assets/, misc/, content/
└── locale/
    └── pt/                                    # OpenLogic-pt (esta localização)
        ├── content/                           # conteúdo traduzido
        └── textbooks/
            ├── boxes-and-diamonds/
            ├── incompleteness-computability/  # <-- este livro
            ├── intermediate-logic/
            ├── sequents-proofs-types/
            ├── set-theory/
            ├── sets-logic-computation/
            └── what-if/
```

## Como compilar o livro

```
# 1. Original inglês + recursos comuns da capa e das fotografias
git clone https://github.com/OpenLogicProject/OpenLogic.git
cd OpenLogic/assets
git clone https://github.com/OpenLogicProject/photos.git
git clone https://github.com/OpenLogicProject/portraits.git
cd ..

# 2. Esta localização, em locale/pt
cd locale
git clone https://github.com/OpenLogicProject/OpenLogic-pt.git pt
cd pt

# 3. Hooks do gitinfo2, para a página de créditos mostrar a revisão e a
#    data reais do Git (veja githooks/README.md)
cp githooks/post-commit githooks/post-checkout githooks/post-merge .git/hooks/
git checkout HEAD        # gera .git/gitHeadInfo.gin

# 4. Compilar
cd textbooks/incompleteness-computability
make                     # ou: latexmk -r ../../latexmkrc ic-screen
```

`make` executa o `latexmk` com a bibliografia. Também é possível compilar
à mão (`pdflatex -jobname=ic-screen-pt ic-screen`), mas então é preciso executar também
`bibtex ic-screen-pt` para a bibliografia.

Os PDFs saem com a língua no nome (`ic-screen-pt.pdf`,
`ic-print-pt.pdf` e `ic-print-cover-pt.pdf`): quem a acrescenta é o
`latexmkrc` da raiz desta localização.

O arquivo `ic-screen.tex` produz uma versão em cores do texto, com
margens menores, para leitura na tela. `ic-print.tex` produz uma versão
em preto e branco pensada para impressão em formato Crown Quarto (sem
capa); `ic-print-cover.tex` produz a capa da versão impressa.

As duas versões carregam `ic.tex`, que contém o material propriamente
dito. Ele, por sua vez, inclui outros arquivos, a maioria deles do
diretório `content/`, por isso o livro só compila a partir desta pasta,
em um checkout completo de `OpenLogic` + `locale/pt`.

O original inglês (e os PDFs públicos) está em
<https://ic.openlogicproject.org/>; o exemplar impresso do original pode
ser encomendado na Amazon
[[EUA](https://www.amazon.com/dp/1077323395)]
[[Canadá](https://www.amazon.ca/dp/1077323395)]
[[Reino Unido](https://www.amazon.co.uk/dp/1077323395)]
[[Alemanha](https://www.amazon.de/dp/1077323395)].

## Licença

[![Licença Creative Commons](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/)

_[Incompleteness and Computability](https://ic.openlogicproject.org/)_,
de [Richard Zach](https://richardzach.org/), traduzido e adaptado para o
português por Pedro Sá de Lima, está licenciado sob uma [Licença Creative
Commons Atribuição 4.0
Internacional](https://creativecommons.org/licenses/by/4.0/). Baseia-se
em _[The Open Logic Text](https://github.com/OpenLogicProject/OpenLogic)_,
do [Projeto Open Logic](https://openlogicproject.org/), usado sob uma
Licença Creative Commons Atribuição 4.0 Internacional.

---
title: "Incompletude e Computabilidade: Uma Introdução Aberta aos Teoremas de Gödel"
lang: pt-BR
author:
- Pedro Sá de Lima
- Richard Zach
- Open Logic Project
description: |
  Incompletude e Computabilidade é um livro-texto aberto sobre a teoria
  das funções recursivas, o teorema da incompletude de Gödel, os modelos
  da aritmética, a lógica de segunda ordem e o cálculo lambda
---
