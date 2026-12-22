# Lógica Intermediária

[![Capa do livro](https://builds.openlogicproject.org/locale/pt/textbooks/intermediate-logic/il.png)](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/il-screen-pt.pdf)

_Lógica Intermediária: Uma Introdução Aberta_ é a **tradução e
adaptação para o português (pt-BR), de Pedro Sá de Lima**, de _Intermediate
Logic: An Open Introduction_, de Michael Hallett e Richard Zach: um
livro-texto de teoria básica dos conjuntos, lógica de primeira ordem e
teoremas da incompletude de Gödel, desenvolvido para o curso
Intermediate Logic da McGill e baseado no Open Logic Project.

Esta pasta contém apenas os arquivos de driver LaTeX, a configuração e o
material próprio do livro traduzido (`include/`, `il-derivations.tex`).
O **conteúdo traduzido** está na raiz deste mesmo repositório
(`locale/pt/content/`), e a compilação também requer o _Open Logic Text_
inglês, para as macros comuns, os arquivos de classe, os recursos
gráficos e o material ainda não traduzido.

Os PDFs da edição mais recente estão anexados ao [release mais
recente](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest):

- [Versão para tela](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/il-screen-pt.pdf)
- [Versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/il-print-pt.pdf)
- [Capa da versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/il-print-cover-pt.pdf)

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
            ├── intermediate-logic/            # <-- este livro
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
cd textbooks/intermediate-logic
make                     # ou: latexmk -r ../../latexmkrc il-screen
```

`make` executa o `latexmk` com a bibliografia. Também é possível compilar
à mão (`pdflatex -jobname=il-screen-pt il-screen`), mas então é preciso executar também
`bibtex il-screen-pt` para a bibliografia.

Os PDFs saem com a língua no nome (`il-screen-pt.pdf`,
`il-print-pt.pdf` e `il-print-cover-pt.pdf`): quem a acrescenta é o
`latexmkrc` da raiz desta localização.

O arquivo `il-screen.tex` produz uma versão em cores do texto, com
margens menores, para leitura na tela. `il-print.tex` produz uma versão
em preto e branco pensada para impressão em formato Crown Quarto (sem
capa); `il-print-cover.tex` produz a capa da versão impressa.

As duas versões carregam `il.tex`, que contém o material propriamente
dito. Ele, por sua vez, inclui outros arquivos, a maioria deles do
diretório `content/`, por isso o livro só compila a partir desta pasta,
em um checkout completo de `OpenLogic` + `locale/pt`.

O original inglês (e os PDFs públicos) está em
<https://builds.openlogicproject.org/textbooks/intermediate-logic/>.

## Licença

[![Licença Creative Commons](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/)

_[Intermediate
Logic](https://builds.openlogicproject.org/textbooks/intermediate-logic/)_,
de [Michael
Hallett](https://www.mcgill.ca/philosophy/michael-frank-hallett) e
[Richard Zach](https://richardzach.org/), traduzido e adaptado para o
português por Pedro Sá de Lima, está licenciado sob uma [Licença Creative
Commons Atribuição 4.0
Internacional](https://creativecommons.org/licenses/by/4.0/). Baseia-se
em _[The Open Logic Text](https://github.com/OpenLogicProject/OpenLogic)_,
do [Projeto Open Logic](https://openlogicproject.org/), usado sob uma
Licença Creative Commons Atribuição 4.0 Internacional.

---
title:  'Lógica Intermediária: Uma Introdução Aberta'
lang: pt-BR
author:
- Pedro Sá de Lima
- Michael Hallett
- Richard Zach
- Open Logic Project
description: |
  Lógica Intermediária é um livro-texto aberto de teoria básica dos
  conjuntos, lógica de primeira ordem e teoremas da incompletude de Gödel
---
