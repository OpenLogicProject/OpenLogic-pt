# Teoria dos Conjuntos

[![Capa do livro](https://st.openlogicproject.org/pt/settheory.png)](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/settheory-screen-pt.pdf)

_Teoria dos Conjuntos: Uma Introdução Aberta_ é a **tradução e
adaptação para o português (pt-BR), de Pedro Sá de Lima**, de _Set Theory:
An Open Introduction_, de Tim Button: uma breve introdução à filosofia
da teoria dos conjuntos. O livro foi escrito para estudantes com um pouco
de conhecimento de lógica e alguma matemática do ensino médio. Ao final
deste livro, os estudantes que o lerem poderão ter uma noção:

- de por que a teoria dos conjuntos surgiu;
- de como reduzir grandes partes da matemática à teoria dos conjuntos + aritmética;
- de como incorporar a aritmética na teoria dos conjuntos;
- do que vem a ser a concepção cumulativa iterativa de conjunto;
- de como se poderia tentar justificar os axiomas de ZFC.

A maior parte do material que compõe o texto vem de _Open Set Theory_,
de [Tim Button](http://www.nottub.com/).

Esta pasta contém apenas os arquivos de driver LaTeX, a configuração, o
material introdutório traduzido e as figuras próprias do livro
(`assets/diagrams/`). O **conteúdo traduzido** está na raiz deste mesmo
repositório (`locale/pt/content/`), e a compilação também requer o
_[Open Logic Text](https://github.com/OpenLogicProject/OpenLogic/)_
inglês, para as macros comuns, os arquivos de classe, os recursos
gráficos e o material ainda não traduzido.

Os PDFs da edição mais recente estão anexados ao [release mais
recente](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest):

- [Versão para tela](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/settheory-screen-pt.pdf)
- [Versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/settheory-print-pt.pdf)
- [Capa da versão para impressão](https://github.com/OpenLogicProject/OpenLogic-pt/releases/latest/download/settheory-print-cover-pt.pdf)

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
            ├── set-theory/                    # <-- este livro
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
cd textbooks/set-theory
make                     # ou: latexmk -r ../../latexmkrc settheory-screen
```

`make` executa o `latexmk` com a bibliografia. Também é possível compilar
à mão (`pdflatex -jobname=settheory-screen-pt settheory-screen`), mas então é preciso executar também
`bibtex settheory-screen-pt` para a bibliografia.

Os PDFs saem com a língua no nome (`settheory-screen-pt.pdf`,
`settheory-print-pt.pdf` e `settheory-print-cover-pt.pdf`): quem a acrescenta é o
`latexmkrc` da raiz desta localização.

O arquivo `settheory-screen.tex` produz uma versão em cores do texto,
com margens menores, para leitura na tela. `settheory-print.tex` produz
a versão para impressão; `settheory-print-cover.tex` produz a capa da
versão impressa.

As duas versões carregam `settheory.tex`, que contém o material
propriamente dito. Ele, por sua vez, inclui outros arquivos, a maioria
deles do diretório `content/`, por isso o livro só compila a partir
desta pasta, em um checkout completo de `OpenLogic` + `locale/pt`.

O original inglês (e os PDFs públicos) está em
<https://st.openlogicproject.org/>; o exemplar impresso da edição do
segundo semestre de 2021 do original pode ser encomendado na Amazon
[[EUA](https://www.amazon.com/dp/B09KN65FFQ)]
[[Canadá](https://www.amazon.ca/dp/B09KN65FFQ)]
[[Reino Unido](https://www.amazon.co.uk/dp/B09KN65FFQ)]
[[Alemanha](https://www.amazon.de/dp/B09KN65FFQ)]
[[Austrália](https://www.amazon.com.au/dp/B09KN65FFQ)].

## Licença

[![Licença Creative Commons](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/)

_[Set Theory](https://st.openlogicproject.org/)_, de [Tim
Button](http://nottub.com/), traduzido e adaptado para o português por
Pedro Sá de Lima, está licenciado sob uma [Licença Creative Commons
Atribuição 4.0 Internacional](https://creativecommons.org/licenses/by/4.0/).
Baseia-se em _[The Open Logic Text](https://github.com/OpenLogicProject/OpenLogic)_,
do [Projeto Open Logic](https://openlogicproject.org/), usado sob uma
Licença Creative Commons Atribuição 4.0 Internacional.

---
title:  'Teoria dos Conjuntos: Uma Introdução Aberta'
lang: pt-BR
author:
- Pedro Sá de Lima
- Tim Button
- Open Logic Project
description: |
  Teoria dos Conjuntos é um livro-texto aberto de teoria dos conjuntos e de sua filosofia
---
