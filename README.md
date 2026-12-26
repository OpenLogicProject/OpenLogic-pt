# Open Logic Project (Portuguese)

This is the Portuguese (pt-BR) translation of the content files of the
[Open Logic Project](https://openlogicproject.org/) by Pedro Sá de Lima.

To compile you first have to install the [main
repository](https://github.com/OpenLogicProject/OpenLogic). Once that
is done, there is a subdirectory `locale`. Change into this
subdirectory and clone this repository:
```
$ cd locale
$ git clone git@github.com:OpenLogicProject/OpenLogic-pt.git pt
```
(Note the `pt` at the end is necessary to clone into the directory
`locale/pt/`.)

You can then compile the files in the resulting directory
`locale/pt/` with `latexmk`, e.g.,
```
$ cd pt
$ latexmk open-logic-complete
$ latexmk open-logic-debug
```
`latexmk` runs pdfLaTeX and `biber` as often as needed. The PDFs are
`open-logic-complete-pt.pdf` and `open-logic-debug-pt.pdf`: the
`latexmkrc` in this directory adds the language to the file names.

The requirements for localizing (translating) the Open Logic Project
are described in
[`locale/LOCALIZATION.md`](https://github.com/OpenLogicProject/OpenLogic/blob/master/locale/LOCALIZATION.md)

The Open Logic Project is an open source, open access collection of
materials on advanced logic, aimed mainly at philosophers, but also
suitable for computer scientists and mathematicians. The text can be
rearranged and remixed. You can produce custom textbooks from it, so
they take the aim of the course and the preferences of the instructor
into account. It is written in LaTeX.

For more information, see the <a
href="https://openlogicproject.org/">project website</a> and <a
href="https://github.com/OpenLogicProject/OpenLogic/wiki">Open Logic
wiki</a>.

The PDFs of this edition are attached to the release
[`26.12-pt.2`](https://github.com/OpenLogicProject/OpenLogic-pt/releases/tag/26.12-pt.2).

**State on 26 December 2026.** The text follows the English `master` at
`f7692cb` (25 December 2026): the corrections merged there on 23 and 25
December 2026 (pull requests 473, 474, 475, 480 and 481) have been
carried into the Portuguese text, which already had some of them. The
PDFs attached to release `26.12-pt.2` were compiled from this text;
those of release `26.12-pt` are those of 5 December 2026.

What was found in this round, in the English text at `b929c0f`, on the
pages that change and in the Portuguese text outside the corrected
passages, is in the report attached to release
[`reports-2026-12-26`](https://github.com/OpenLogicProject/OpenLogic-pt/releases/tag/reports-2026-12-26).

This repository contains the LaTeX sources of the edition, together with
its documentation and the page images in `verificação/`. For PDFs, use the
release above or the <a href="https://builds.openlogicproject.org/">builds
site</a>.

## Textbooks (`textbooks/`)

The Portuguese editions of seven Open Logic textbooks are in
`textbooks/`, one directory per book:

| Directory | Portuguese title | Original title |
|---|---|---|
| [`boxes-and-diamonds/`](textbooks/boxes-and-diamonds/) | _Caixas e Diamantes: Uma Introdução Aberta à Lógica Modal_ | _Boxes and Diamonds: An Open Introduction to Modal Logic_ |
| [`incompleteness-computability/`](textbooks/incompleteness-computability/) | _Incompletude e Computabilidade: Uma Introdução Aberta aos Teoremas de Gödel_ | _Incompleteness and Computability: An Open Introduction to Gödel's Theorems_ |
| [`intermediate-logic/`](textbooks/intermediate-logic/) | _Lógica Intermediária: Uma Introdução Aberta_ | _Intermediate Logic: An Open Introduction_ |
| [`sequents-proofs-types/`](textbooks/sequents-proofs-types/) | _Sequentes, Provas, Tipos: Uma Introdução Aberta à Teoria da Prova_ | _Sequents, Proofs, Types: An Open Introduction to Proof Theory_ |
| [`set-theory/`](textbooks/set-theory/) | _Teoria dos Conjuntos: Uma Introdução Aberta_ | _Set Theory: An Open Introduction_ |
| [`sets-logic-computation/`](textbooks/sets-logic-computation/) | _Conjuntos, Lógica, Computação: Uma Introdução Aberta à Metalógica_ | _Sets, Logic, Computation: An Open Introduction to Metalogic_ |
| [`what-if/`](textbooks/what-if/) | _E Se? Uma Introdução Aberta às Lógicas Não Clássicas_ | _What If? An Open Introduction to Non-Classical Logics_ |

Each textbook directory has its own `README.md` with build
instructions. In short:

1. Clone the English [`OpenLogic`](https://github.com/OpenLogicProject/OpenLogic)
   repository, and clone the
   [`photos`](https://github.com/OpenLogicProject/photos) and
   [`portraits`](https://github.com/OpenLogicProject/portraits)
   repositories into its `assets/` directory.
2. Clone this repository into `OpenLogic/locale/pt/`, as above.
3. Install the Git hooks from `githooks/` (see below).
4. Run `make` inside the textbook's directory, e.g.:
   ```
   $ cd textbooks/sets-logic-computation
   $ make
   ```
   `make` runs `latexmk` and produces the screen version, the print
   version and the print cover (here `slc-screen-pt.pdf`,
   `slc-print-pt.pdf` and `slc-print-cover-pt.pdf`: the `latexmkrc` at the
   root of this repository adds the language to the file names).

## Verification (`verificação/`)

`verificação/` shows pages side by side: places where the English text
of version 26.12 has an error that the Portuguese edition corrects, and
layout repairs made since the Portuguese edition of 30 November 2026.
Start at [`verificação/README.md`](verificação/README.md).

## Git hooks (credits page)

The credits page of each book shows the Git revision and date through the
`gitinfo2` package. Copy the hooks in `githooks/` into `.git/hooks/` so that
`.git/gitHeadInfo.gin` is generated automatically on commit/checkout —
otherwise the credits page shows `revisão (None)`. See
[`githooks/README.md`](githooks/README.md).

## Credits and provenance

**Translation and adaptation:** Pedro Sá de Lima.

Part of the text started from draft translations offered to the project
by Floris (KokunoYumeto): AI translations produced with OpenAI Codex —
mostly GPT-5.6 Sol (August 2026), reviewed by GPT-6 Astra, with 30 files
updated on 15 November by GPT-6.1 Sol (OpenAI API) — with the workflows
organized and directed by him. The details are in the description of
[PR #1](https://github.com/OpenLogicProject/OpenLogic-pt/pull/1) and in
his
[release](https://github.com/KokunoYumeto/OpenLogic-pt-BR/releases/tag/v2026-09-25-reader722-r2).
The drafts, first proposed in PR #1, came in through PRs #2–#20 and were
fully revised, reworked and unified in the current edition.

The edition follows version 26.12 of the Open Logic Text. Apart from the
translator's notes, the credits and the page layout, where the Portuguese
text differs from the original, the difference corresponds to a recorded
error or inconsistency in the English, in the great majority confirmed by
two independent checks or already corrected in the original.

## Reports from the July 2026 delivery

`relatórios/` contains the reports of the first delivery (_Sets, Logic,
Computation_, July 2026), kept as they were. Start at
[`relatórios/README.md`](relatórios/README.md).

---

Author(s): The Open Logic Project

<a rel="license" href="https://creativecommons.org/licenses/by/4.0/"><img alt="Creative Commons License" style="border-width:0" src="https://i.creativecommons.org/l/by/4.0/88x31.png" /></a><br /><span xmlns:dct="http://purl.org/dc/terms/" href="http://purl.org/dc/dcmitype/Text" property="dct:title" rel="dct:type">The Open Logic Text</span> by <a xmlns:cc="https://creativecommons.org/ns#" href="https://openlogicproject.org/people/" property="cc:attributionName" rel="cc:attributionURL">The Open Logic Project</a> is licensed under a <a rel="license" href="https://creativecommons.org/licenses/by/4.0/">Creative Commons Attribution 4.0 International License</a>.<br />Permissions beyond the scope of this license may be available at <a xmlns:cc="https://creativecommons.org/ns#" href="https://openlogicproject.org/" rel="cc:morePermissions">https://openlogicproject.org/</a>.
