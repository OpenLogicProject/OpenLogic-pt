# Conjuntos, Lógica, Computação

[![Capa do livro](https://slc.openlogicproject.org/pt/slc.png)](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/slc-screen-pt.pdf)

_Conjuntos, Lógica, Computação: Uma Introdução Aberta à Metalógica_ é a
**tradução e adaptação para o português (pt-BR), de Pedro Sá de Lima**, de
_Sets, Logic, Computation: An Open Introduction to Metalogic_, de Richard
Zach: um livro-texto introdutório de metalógica. Ele cobre a teoria
ingênua dos conjuntos, a lógica de primeira ordem, o cálculo de sequentes
e a dedução natural, os teoremas da completude, da compacidade e de
Löwenheim–Skolem, as máquinas de Turing e a indecidibilidade do problema
da parada e da lógica de primeira ordem. O público são estudantes de
graduação com alguma formação em lógica formal, por exemplo o que é
coberto por _[forall x](https://forallx.openlogicproject.org)_.

Esta pasta contém apenas os arquivos de driver LaTeX, a configuração, o
material introdutório traduzido e as ilustrações próprias do livro. O
**conteúdo traduzido** está na raiz deste mesmo repositório
(`locale/pt/content/`), e a compilação também requer o _[Open Logic
Text](https://github.com/OpenLogicProject/OpenLogic/)_ inglês, para as
macros comuns, os arquivos de classe, os recursos gráficos e o material
ainda não traduzido.

Os PDFs da edição mais recente estão anexados ao [release mais
recente](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest):

- [Versão para tela](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/slc-screen-pt.pdf)
- [Versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/slc-print-pt.pdf)
- [Capa da versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/slc-print-cover-pt.pdf)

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
            ├── incompleteness-computability/
            ├── intermediate-logic/
            ├── sequents-proofs-types/
            ├── set-theory/
            ├── sets-logic-computation/        # <-- este livro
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
cd textbooks/sets-logic-computation
make                     # ou: latexmk -r ../../latexmkrc slc-screen
```

`make` executa o `latexmk` com o glossário e a bibliografia. Também é
possível compilar à mão (`pdflatex -jobname=slc-screen-pt slc-screen`), mas então é preciso
executar também `makeglossaries slc-screen-pt` para o glossário e
`bibtex slc-screen-pt` para a bibliografia.

Os PDFs saem com a língua no nome (`slc-screen-pt.pdf`,
`slc-print-pt.pdf` e `slc-print-cover-pt.pdf`): quem a acrescenta é o
`latexmkrc` da raiz desta localização.

O arquivo `slc-screen.tex` produz uma versão em cores do texto, com
margens menores, para leitura na tela. `slc-print.tex` produz uma versão
em preto e branco pensada para impressão em formato Crown Quarto (sem
capa); `slc-print-cover.tex` produz a capa da versão impressa.

As duas versões carregam `slc.tex`, que contém o material propriamente
dito. Ele, por sua vez, inclui outros arquivos, a maioria deles do
diretório `content/`, por isso o livro só compila a partir desta pasta,
em um checkout completo de `OpenLogic` + `locale/pt`.

O original inglês (e os PDFs públicos) está em
<https://slc.openlogicproject.org/>. Há também versões arquivadas do
original: [segundo semestre de
2025](https://slc.openlogicproject.org/archives/f25/slc-screen.pdf),
[segundo semestre de
2021](https://slc.openlogicproject.org/archives/f21/slc-screen.pdf),
[segundo semestre de
2019](https://slc.openlogicproject.org/archives/f19/slc-screen.pdf) e
[segundo semestre de
2016](https://slc.openlogicproject.org/archives/f16/slc-screen.pdf). O
exemplar impresso do original pode ser encomendado na Amazon
[[EUA](https://www.amazon.com/dp/B099C47ND8)]
[[Canadá](https://www.amazon.ca/dp/B099C47ND8)]
[[Reino Unido](https://www.amazon.co.uk/dp/B099C47ND8)]
[[Alemanha](https://www.amazon.de/dp/B099C47ND8)]
[[Austrália](https://www.amazon.com.au/dp/B099C47ND8)]. A versão da
Amazon não é atualizada regularmente e, por isso, pode não corresponder
ao PDF mais recente.

## Licença

[![Licença Creative Commons](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/)

_[Sets, Logic, Computation](https://slc.openlogicproject.org/)_, de
[Richard Zach](https://richardzach.org/), traduzido e adaptado para o
português por Pedro Sá de Lima, está licenciado sob uma [Licença Creative
Commons Atribuição 4.0
Internacional](https://creativecommons.org/licenses/by/4.0/). Baseia-se
em _[The Open Logic Text](https://github.com/OpenLogicProject/OpenLogic)_,
do [Projeto Open Logic](https://openlogicproject.org/), usado sob uma
Licença Creative Commons Atribuição 4.0 Internacional.

---
title: 'Conjuntos, Lógica, Computação: Uma Introdução Aberta à Metalógica'
lang: pt-BR
author:
- Pedro Sá de Lima
- Richard Zach
- Open Logic Project
description: |
  Conjuntos, Lógica, Computação é um livro-texto aberto de metalógica, que cobre a teoria da prova e a teoria dos modelos da lógica de primeira ordem, o teorema da completude, a computabilidade por máquinas de Turing e a indecidibilidade da lógica de primeira ordem
---
