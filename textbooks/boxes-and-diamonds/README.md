# Caixas e Diamantes

[![Capa do livro](https://builds.openlogicproject.org/locale/pt/textbooks/boxes-and-diamonds/bd.png)](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/bd-screen-pt.pdf)

_Caixas e Diamantes: Uma Introdução Aberta à Lógica Modal_ é a
**tradução e adaptação para o português (pt-BR), de Pedro Sá de Lima**, de
_Boxes and Diamonds: An Open Introduction to Modal Logic_, de Richard
Zach: um livro-texto de lógica modal e de outras lógicas intensionais
baseado no Open Logic Project. Ele cobre as lógicas modais normais, a
semântica relacional, os sistemas de prova axiomáticos e de tableaux, a
lógica intuicionista e os condicionais contrafactuais.

Esta pasta contém apenas os arquivos de driver LaTeX, a configuração e o
material introdutório traduzido. O **conteúdo traduzido** está na raiz
deste mesmo repositório (`locale/pt/content/`), e a compilação
também requer o _Open Logic Text_ inglês, para as macros comuns, os
arquivos de classe, os recursos gráficos e o material ainda não
traduzido.

Os PDFs da edição mais recente estão anexados ao [release mais
recente](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest):

- [Versão para tela](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/bd-screen-pt.pdf)
- [Versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/bd-print-pt.pdf)
- [Capa da versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/bd-print-cover-pt.pdf)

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
            ├── boxes-and-diamonds/            # <-- este livro
            ├── incompleteness-computability/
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
cd textbooks/boxes-and-diamonds
make                     # ou: latexmk -r ../../latexmkrc bd-screen
```

Os PDFs saem com a língua no nome (`bd-screen-pt.pdf`,
`bd-print-pt.pdf` e `bd-print-cover-pt.pdf`): quem a acrescenta é o
`latexmkrc` da raiz desta localização.

O arquivo `bd-screen.tex` produz uma versão em cores do texto, com
margens menores, para leitura na tela. `bd-print.tex` produz uma versão
em preto e branco pensada para impressão em formato Crown Quarto (sem
capa); `bd-print-cover.tex` produz a capa da versão impressa.

As duas versões carregam `bd.tex`, que contém o material propriamente
dito. Ele, por sua vez, inclui outros arquivos, a maioria deles do
diretório `content/`, por isso o livro só compila a partir desta pasta,
em um checkout completo de `OpenLogic` + `locale/pt`.

O original inglês (e os PDFs públicos) está em
<https://bd.openlogicproject.org/>; o exemplar impresso do original pode
ser encomendado na Amazon
[[EUA](https://www.amazon.com/dp/1077321384)]
[[Canadá](https://www.amazon.ca/dp/1077321384)]
[[Reino Unido](https://www.amazon.co.uk/dp/1077321384)]
[[Alemanha](https://www.amazon.de/dp/1077321384)]. A versão da Amazon
costuma ser menos atual que o PDF.

## Licença

[![Licença Creative Commons](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/)

_[Boxes and Diamonds](https://bd.openlogicproject.org/)_, de [Richard
Zach](https://richardzach.org/), traduzido e adaptado para o português
por Pedro Sá de Lima, está licenciado sob uma [Licença Creative Commons
Atribuição 4.0 Internacional](https://creativecommons.org/licenses/by/4.0/).
Baseia-se em _[The Open Logic Text](https://github.com/OpenLogicProject/OpenLogic)_,
do [Projeto Open Logic](https://openlogicproject.org/), usado sob uma
Licença Creative Commons Atribuição 4.0 Internacional.

---
title: 'Caixas e Diamantes: Uma Introdução Aberta à Lógica Modal'
lang: pt-BR
author:
- Richard Zach
- Pedro Sá de Lima
- Open Logic Project
description: |
  Caixas e Diamantes é um livro-texto aberto de lógica modal e de outras lógicas intensionais
---
