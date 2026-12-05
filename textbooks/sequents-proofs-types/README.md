# Sequentes, Provas, Tipos
# Sequents, Proofs, Types (Portuguese / pt-BR)

[![Capa do livro](https://builds.openlogicproject.org/textbooks/sequents-proofs-types/pt/sp.png)](https://builds.openlogicproject.org/textbooks/sequents-proofs-types/pt/spt-screen.pdf)

_Sequentes, Provas, Tipos: Uma Introdução Aberta à Teoria da Prova_ é a
**tradução e adaptação para o português (pt-BR), de Pedro Sá de Lima**, de
_Sequents, Proofs, Types: An Open Introduction to Proof Theory_, de
Richard Zach: um livro-texto de teoria da prova baseado no _[Open Logic
Text](https://github.com/OpenLogicProject/OpenLogic/)_. Ainda é, em
grande medida, um trabalho em andamento!

Esta pasta contém apenas os arquivos de driver LaTeX, a configuração e o
material introdutório traduzido. O **conteúdo traduzido** está um nível
acima, neste mesmo repositório (`locale/pt/content/`), e a compilação
também requer o _Open Logic Text_ inglês, para as macros comuns, os
arquivos de classe, os recursos gráficos e o material ainda não
traduzido.

Você pode baixar o PDF da versão mais recente no [site de builds do
Open Logic](https://builds.openlogicproject.org/):

- [Versão para tela](https://builds.openlogicproject.org/textbooks/sequents-proofs-types/pt/spt-screen.pdf)
- [Versão para impressão](https://builds.openlogicproject.org/textbooks/sequents-proofs-types/pt/spt-print.pdf)

## Como isto está organizado

Os livros ingleses são gerados a partir de arquivos de driver em
`OpenLogic/textbooks/`. As edições **portuguesas** ficam no repositório de
localização `OpenLogic-pt`, clonado em `locale/pt/`:

```
OpenLogic/                                   # original inglês: sty/, assets/, misc/, content/
└── locale/
    └── pt/                                  # OpenLogic-pt (esta localização)
        ├── content/                         # conteúdo traduzido
        └── textbooks/
            ├── sequents-proofs-types/       # <-- este livro
            ├── set-theory/
            └── sets-logic-computation/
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
cd textbooks/sequents-proofs-types
make                     # ou: latexmk -pdf spt-screen
```

O arquivo `spt-screen.tex` produz uma versão em cores do texto, com
margens menores, para leitura na tela. `spt-print.tex` produz uma versão
em preto e branco pensada para impressão em formato Crown Quarto (sem
capa); `spt-print-cover.tex` produz a capa da versão impressa.

As duas versões carregam `spt.tex`, que contém o material propriamente
dito. Ele, por sua vez, inclui outros arquivos, a maioria deles do
diretório `content/`, por isso o livro só compila a partir desta pasta,
num checkout completo de `OpenLogic` + `locale/pt`.

O original inglês (e os PDFs públicos) está em
<https://builds.openlogicproject.org/textbooks/sequents-proofs-types/>.

## Licença

[![Licença Creative Commons](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/)

_[Sequents, Proofs, Types](https://builds.openlogicproject.org/textbooks/sequents-proofs-types/)_,
de [Richard Zach](https://richardzach.org/), traduzido e adaptado para o
português por Pedro Sá de Lima, está licenciado sob uma [Licença Creative
Commons Atribuição 4.0 Internacional](https://creativecommons.org/licenses/by/4.0/).
Baseia-se em _[The Open Logic Text](https://github.com/OpenLogicProject/OpenLogic)_,
do [Projeto Open Logic](https://openlogicproject.org/), usado sob uma
Licença Creative Commons Atribuição 4.0 Internacional.
