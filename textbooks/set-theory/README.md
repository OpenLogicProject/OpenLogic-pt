# Teoria dos Conjuntos

[![Book Cover](https://st.openlogicproject.org/pt/settheory.png)](https://github.com/OpenLogicProject/OpenLogic-pt/releases/download/26.12-pt/settheory-screen-pt.pdf)

_Teoria dos Conjuntos_ is the Portuguese (pt-BR) **translation and
adaptation, by Pedro Sá de Lima**, of _Set Theory: An Open Introduction_ by Tim
Button — a brief introduction to the philosophy of set theory, built on the
_[Open Logic Text](https://github.com/OpenLogicProject/OpenLogic/)_.

This directory contains only the LaTeX driver files, configuration,
translated front matter, and book-specific figures (`assets/diagrams/`).
The **translated content** lives at the root of this same repository
(`locale/pt/content/`), and the build also requires the English _Open
Logic Text_ for shared macros, class files, assets, and any not-yet
translated material.

The PDFs of this edition are attached to the release
[`26.12-pt`](https://github.com/OpenLogicProject/OpenLogic-pt/releases/tag/26.12-pt):

- [Screen version](https://github.com/OpenLogicProject/OpenLogic-pt/releases/download/26.12-pt/settheory-screen-pt.pdf)
- [Print version](https://github.com/OpenLogicProject/OpenLogic-pt/releases/download/26.12-pt/settheory-print-pt.pdf)

## How this is organized (consolidated layout)

The English books are generated from driver files in
`OpenLogic/textbooks/`. The **Portuguese** editions live inside the
localization repository `OpenLogic-pt`, which is cloned into `locale/pt/`:

```
OpenLogic/                                     # English upstream: sty/, assets/, misc/, content/
└── locale/
    └── pt/                                    # OpenLogic-pt (this localization)
        ├── content/                           # translated content
        └── textbooks/
            ├── boxes-and-diamonds/
            ├── incompleteness-computability/
            ├── intermediate-logic/
            ├── sequents-proofs-types/
            ├── set-theory/                    # <-- this book
            ├── sets-logic-computation/
            └── what-if/
```

## Building the book

```
# 1. English upstream + shared cover/photo assets
git clone https://github.com/OpenLogicProject/OpenLogic.git
cd OpenLogic/assets
git clone https://github.com/OpenLogicProject/photos.git
git clone https://github.com/OpenLogicProject/portraits.git
cd ..

# 2. This localization, into locale/pt
cd locale
git clone https://github.com/OpenLogicProject/OpenLogic-pt.git pt
cd pt

# 3. gitinfo2 hooks, so the credits page shows the real Git revision/date
#    (see githooks/README.md for details)
cp githooks/post-commit githooks/post-checkout githooks/post-merge .git/hooks/
git checkout HEAD        # generates .git/gitHeadInfo.gin

# 4. Build
cd textbooks/set-theory
make                     # or: latexmk -pdf settheory-screen
```

`make` runs `latexmk` with the bibliography. Building by hand also
works, but then also run `bibtex settheory-screen` for the
bibliography.

`settheory-screen.tex` produces the color on-screen version;
`settheory-print.tex` the print version. Both load `settheory.tex`, which
pulls most of its material from the `OpenLogic` repository, so the book only
compiles from within this directory of a full `OpenLogic` + `locale/pt`
checkout.

The English original (and public PDFs) are at
<https://builds.openlogicproject.org/>.

## License

[![Creative Commons License](https://mirrors.creativecommons.org/presskit/buttons/88x31/png/by.png)](https://creativecommons.org/licenses/by/4.0/)

_Set Theory_ by [Tim Button](http://nottub.com/), translated and adapted
into Portuguese by Pedro Sá de Lima, is licensed under a [Creative Commons
Attribution 4.0 International
License](https://creativecommons.org/licenses/by/4.0/). It is based on
_[The Open Logic Text](https://github.com/OpenLogicProject/OpenLogic)_ by
the [Open Logic Project](https://openlogicproject.org/), used under a
Creative Commons Attribution 4.0 International License.

---
title:  'Teoria dos Conjuntos'
lang: en-US
author:
- Pedro Sá de Lima
- Tim Button
- Open Logic Project
description: |
  Teoria dos Conjuntos is an open textbook on set theory and its philosophy
---