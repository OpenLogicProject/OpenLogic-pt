# Verification sample

This folder shows pages of the Portuguese edition 26.12-pt side by side with the corresponding pages of another
PDF. There are two kinds of pair:

- **`en-pt`**: the English text at tag `26.12` of the Open Logic Project (left) next to the Portuguese edition
  26.12-pt (right), at places where the English prints an error and the Portuguese prints the corrected text.
- **`layout`**: the Portuguese edition of 30 November 2026 (left) next to the Portuguese edition 26.12-pt
  (right), at places where the page layout was repaired.

## How to read a pair

Each image has two panels at the same scale. The strip above each panel names the edition, the PDF file and the
page. A red rectangle marks the passage in question, in both panels. The caption below the image gives, for
`en-pt` pairs, the source file and line in the English text at tag `26.12`, what each side prints, and the
reason, which can be checked in the surrounding text; for `layout` pairs, what each page shows. In the two pairs
about PDF bookmarks, each panel lists the bookmarks as stored in the file.

Page numbers are those of the PDF file (1 = first page of the file), not the numbers printed on the page.

## Where the pages come from

- English: PDFs compiled from the `26.12` tag (`b540f03`) of
  [OpenLogic](https://github.com/OpenLogicProject/OpenLogic). `complete-en.pdf` is the complete text
  (`open-logic-complete`); `slc-screen-en.pdf` is the screen version of _Sets, Logic, Computation_.
- Portuguese 26.12-pt: the PDFs attached to the
  [`26.12-pt` release](https://github.com/OpenLogicProject/OpenLogic-pt/releases/tag/26.12-pt) of this
  repository, under the same file names.
- Portuguese, 30 November 2026: PDFs compiled from the sources of
  [pull request #21](https://github.com/OpenLogicProject/OpenLogic-pt/pull/21) (`0acd8ca`), under the same
  file names.

## Pairs

| No. | File | Left panel | Right panel | What it shows |
|---|---|---|---|---|
| [en-pt-01](#en-pt-01) | `content/sets-functions-relations/infinite/card-sb.tex`, line 52 | complete-en.pdf, p. 107 | complete-pt.pdf, p. 109 | Proposition 6.9: missing first argument of ≈ |
| [en-pt-02](#en-pt-02) | `content/sets-functions-relations/size-of-sets/non-enumerability-alt.tex`, line 82 | complete-en.pdf, p. 79 | complete-pt.pdf, p. 80 | Diagonal argument: both clauses turn 1 into 0 |
| [en-pt-03](#en-pt-03) | `content/computability/recursive-functions/composition.tex`, line 27 | complete-en.pdf, p. 428 | complete-pt.pdf, p. 441 | Composition: h given k arguments instead of n |
| [en-pt-04](#en-pt-04) | `content/first-order-logic/proof-systems/tableaux.tex`, lines 57–58 | complete-en.pdf, p. 126 | complete-pt.pdf, p. 127 | Tableau: rule label →T for a conjunction |
| [en-pt-05](#en-pt-05) | `content/first-order-logic/sequent-calculus/proving-things.tex`, line 86 | complete-en.pdf, p. 133 | complete-pt.pdf, p. 135 | Sequent derivation: exchange in the antecedent labelled XR |
| [en-pt-06](#en-pt-06) | `content/first-order-logic/syntax-and-semantics/formation-sequences.tex`, line 46 | complete-en.pdf, p. 222 | complete-pt.pdf, p. 229 | Definition 15.23: k + 1 arguments for a k-ary function symbol |
| [en-pt-07](#en-pt-07) | `content/model-theory/models-of-arithmetic/computable-models.tex`, line 70 | complete-en.pdf, p. 407 | complete-pt.pdf, p. 420 | Model of Q: the map g is not onto |
| [en-pt-08](#en-pt-08) | `content/model-theory/models-of-arithmetic/models-of-q.tex`, line 166 | complete-en.pdf, p. 403 | complete-pt.pdf, p. 415 | Four cases: (b ⊕ y)* instead of (b ⊕ a)* |
| [en-pt-09](#en-pt-09) | `content/computability/computability-theory/reducibility.tex`, line 42 | complete-en.pdf, p. 466 | complete-pt.pdf, p. 482 | K₀: pair written in the reverse order |
| [en-pt-10](#en-pt-10) | `content/computability/recursive-functions/bounded-minimization.tex`, line 48 | complete-en.pdf, p. 439 | complete-pt.pdf, p. 452 | Bounded minimization: z⃗ instead of x⃗ in case 3 |
| [en-pt-11](#en-pt-11) | `content/turing-machines/undecidability/trakhtenbrot.tex`, lines 70 and 72 | slc-screen-en.pdf, p. 357 | slc-screen-pt.pdf, p. 377 | Problem 15.10: state q for q0, and M′ for M″ |
| [en-pt-12](#en-pt-12) | `content/incompleteness/representability-in-q/sigma1-completeness.tex`, line 116 | complete-en.pdf, p. 575 | complete-pt.pdf, p. 594 | Proof: value of t2 written n instead of m |
| [en-pt-13](#en-pt-13) | `content/incompleteness/representability-in-q/prim-rec.tex`, lines 14–15 | complete-en.pdf, p. 563 | complete-pt.pdf, p. 582 | Primitive recursion: h(x, z⃗) instead of h(x⃗, y) |
| [en-pt-14](#en-pt-14) | `content/second-order-logic/metatheory/second-order-arithmetic.tex`, lines 121–122 | complete-en.pdf, p. 614 | complete-pt.pdf, p. 637 | Condition under ∀w written with x instead of the bound variable w |
| [en-pt-15](#en-pt-15) | `content/lambda-calculus/church-rosser/parallel-beta-reduction.tex`, line 20 | complete-en.pdf, p. 654 | complete-pt.pdf, p. 678 | One-step β-reduction in place of parallel reduction in the inductive definition |
| [en-pt-16](#en-pt-16) | `content/lambda-calculus/syntax/substitution.tex`, line 105 | complete-en.pdf, p. 641 | complete-pt.pdf, p. 665 | Substitution for the wrong variable in case 2 of the proof |
| [en-pt-17](#en-pt-17) | `content/set-theory/choice/countablechoice.tex`, line 64 | complete-en.pdf, p. 939 | complete-pt.pdf, p. 974 | Index of the union does not match its bound variable |
| [en-pt-18](#en-pt-18) | `content/set-theory/replacement/refproofs.tex`, line 42 | complete-en.pdf, p. 904 | complete-pt.pdf, p. 938 | Bound index m with terms indexed by n |
| [en-pt-19](#en-pt-19) | `content/set-theory/spine/foundation.tex`, line 82 | complete-en.pdf, p. 894 | complete-pt.pdf, p. 926 | Lower-case b for the set B in the definition of β |
| [en-pt-20](#en-pt-20) | `content/normal-modal-logic/sequent-calculus/proofs-in-K.tex`, lines 85 and 102 | complete-en.pdf, p. 790 | complete-pt.pdf, p. 818 | Rule name ¬R on two left-negation inferences in the derivation of DUAL |
| [en-pt-21](#en-pt-21) | `content/normal-modal-logic/filtrations/introduction.tex`, lines 88–89 | complete-en.pdf, p. 760 | complete-pt.pdf, p. 788 | Truth condition of □ given with “some” and with □ψ on both sides |
| [en-pt-22](#en-pt-22) | `content/methods/proofs/inference-patterns.tex`, lines 310–311 | complete-en.pdf, p. 1064 | complete-pt.pdf, p. 1106 | x ≠ ∅ in place of A ≠ ∅ in the unpacking of the hypothesis |
| [en-pt-23](#en-pt-23) | `content/intuitionistic-logic/introduction/natural-deduction.tex`, line 59 | complete-en.pdf, p. 819 | complete-pt.pdf, p. 847 | Conjunction with the same conjunct twice |
| [en-pt-24](#en-pt-24) | `content/many-valued-logic/three-valued-logics/lukasiewicz.tex`, lines 54–55 | complete-en.pdf, p. 683 | complete-pt.pdf, p. 707 | Same term on both sides of the equation instead of the two orders of the arguments |
| [en-pt-25](#en-pt-25) | `content/counterfactuals/introduction/strict-conditional.tex`, line 33 | complete-en.pdf, p. 847 | complete-pt.pdf, p. 876 | Material conditional in a non-entailment about the strict conditional |
| [layout-01](#layout-01) | _Lógica Intermediária_ (`il-screen-pt.pdf`) | il-screen-pt.pdf, p. 561 | il-screen-pt.pdf, p. 560 | Photograph printed over the text (fixed) |
| [layout-02](#layout-02) | _Sequentes, Provas, Tipos_ (`spt-screen-pt.pdf`) | spt-screen-pt.pdf, p. 8 | spt-screen-pt.pdf, p. 8 | Table of contents: page number run into an entry (fixed) |
| [layout-03](#layout-03) | _The Open Logic Text_, complete edition (`complete-pt.pdf`) | complete-pt.pdf, p. 23 | complete-pt.pdf, p. 23 | Table of contents: part number run into the part title (fixed) |
| [layout-04](#layout-04) | _The Open Logic Text_, complete edition (`complete-pt.pdf`) | complete-pt.pdf, p. 602 | complete-pt.pdf, p. 602 | Running head on two lines (fixed) |
| [layout-05](#layout-05) | _The Open Logic Text_, complete edition (`complete-pt.pdf`) | complete-pt.pdf, p. 641 | complete-pt.pdf, p. 641 | Running head on two lines (fixed) |
| [layout-06](#layout-06) | _E Se?_ (`wi-screen-pt.pdf`) | wi-screen-pt.pdf, p. 108 | wi-screen-pt.pdf, p. 109 | Section heading alone at the foot of a page (fixed) |
| [layout-07](#layout-07) | _Sequentes, Provas, Tipos_ (`spt-screen-pt.pdf`) | spt-screen-pt.pdf, p. 281 | spt-screen-pt.pdf, p. 282 | Section heading alone at the foot of a page (fixed) |
| [layout-08](#layout-08) | _Caixas e Diamantes_ (`bd-screen-pt.pdf`) | bd-screen-pt.pdf, p. 310 | bd-screen-pt.pdf, p. 310 | Tableau running off the page (fixed) |
| [layout-09](#layout-09) | _Incompletude e Computabilidade_ (`ic-screen-pt.pdf`) | ic-screen-pt.pdf, p. 311 | ic-screen-pt.pdf, p. 310 | Derivation running off the page (fixed) |
| [layout-10](#layout-10) | _Conjuntos, Lógica, Computação_ (`slc-screen-pt.pdf`) | slc-screen-pt.pdf, p. 80 | slc-screen-pt.pdf, p. 80 | Display running past the margin (fixed) |
| [layout-11](#layout-11) | _The Open Logic Text_, complete edition (`complete-pt.pdf`) | complete-pt.pdf, bookmarks (pp. 646–659) | complete-pt.pdf, bookmarks (pp. 646–659) | PDF bookmarks: missing λ (fixed) |
| [layout-12](#layout-12) | _Teoria dos Conjuntos_ (`settheory-screen-pt.pdf`) | settheory-screen-pt.pdf, bookmarks (pp. 112–121) | settheory-screen-pt.pdf, bookmarks (pp. 112–121) | PDF bookmarks: TeX quotation marks (fixed) |

### en-pt-01

![en-pt-01: Proposition 6.9: missing first argument of ≈](en-pt-01.png)

`content/sets-functions-relations/infinite/card-sb.tex`, line 52. The English prints `A ≈ B and ≈ C`, with nothing before the second `≈`; the Portuguese prints `A ≈ B e B ≈ C`. The proof states what it shows: “g is a bijection from C → B (i.e., B ≈ C)”.

### en-pt-02

![en-pt-02: Diagonal argument: both clauses turn 1 into 0](en-pt-02.png)

`content/sets-functions-relations/size-of-sets/non-enumerability-alt.tex`, line 82. The English prints “changing every 1 to a 0 and every 1 to a 0”; the Portuguese prints “cada 1 por 0 e cada 0 por 1” (“every 1 to a 0 and every 0 to a 1”). The definition of `d(n)` just below gives 1 when `sₙ(n) = 0` and 0 when `sₙ(n) = 1`.

### en-pt-03

![en-pt-03: Composition: h given k arguments instead of n](en-pt-03.png)

`content/computability/recursive-functions/composition.tex`, line 27. The English prints `h(x₀, …, x_{k−1}) = f(y₀, …, y_{k−1})`; the Portuguese prints `h(x₀, …, x_{n−1})`. The function `h` is n-place, as in its definition displayed just above, `h(x₀, …, x_{n−1}) = f(g₀(x₀, …, x_{n−1}), …)`; k is the number of places of `f`.

### en-pt-04

![en-pt-04: Tableau: rule label →T for a conjunction](en-pt-04.png)

`content/first-order-logic/proof-systems/tableaux.tex`, lines 57–58. The English labels lines 4 and 5 of the tableau `→T 2`; the Portuguese labels them `∧T 2`. Line 2 is `T φ ∧ ψ`, a conjunction, and lines 4 and 5 are its two conjuncts.

### en-pt-05

![en-pt-05: Sequent derivation: exchange in the antecedent labelled XR](en-pt-05.png)

`content/first-order-logic/sequent-calculus/proving-things.tex`, line 86. The English labels the exchange `XR`; the Portuguese labels it `XL`. The inference goes from `¬φ ∨ ψ, φ ⇒ ψ` to `φ, ¬φ ∨ ψ ⇒ ψ`: the formulas swapped are on the left of `⇒`, and the right side is unchanged.

### en-pt-06

![en-pt-06: Definition 15.23: k + 1 arguments for a k-ary function symbol](en-pt-06.png)

`content/first-order-logic/syntax-and-semantics/formation-sequences.tex`, line 46. For a k-ary function symbol `f`, the English prints `m₀, …, mₖ < i` and `f(t_{m₀}, …, t_{mₖ})`, that is, k + 1 arguments; the Portuguese prints `m₁, …, mₖ` and `f(t_{m₁}, …, t_{mₖ})`. A k-ary function symbol takes k arguments.

### en-pt-07

![en-pt-07: Model of Q: the map g is not onto](en-pt-07.png)

`content/model-theory/models-of-arithmetic/computable-models.tex`, line 70. The English prints `g(0) = a and g(n) = n + 1 for n > 0`; the Portuguese prints `g(n) = n − 1`. The domain is `|𝔎| = ℕ ∪ {a}`; with `n + 1` no argument is sent to 0 or to 1, so `g` is not the bijection the sentence claims; with `n − 1` it is.

### en-pt-08

![en-pt-08: Four cases: (b ⊕ y)* instead of (b ⊕ a)*](en-pt-08.png)

`content/model-theory/models-of-arithmetic/models-of-q.tex`, line 166. In the third of the four cases the English prints `b ⊕ a* = b = b* = (b ⊕ y)*`; the Portuguese prints `(b ⊕ a)*`. Each line checks `x ⊕ y* = (x ⊕ y)*` for one pair of non-standard elements; in this line `x = b` and `y = a`, as the left side shows.

### en-pt-09

![en-pt-09: K₀: pair written in the reverse order](en-pt-09.png)

`content/computability/computability-theory/reducibility.tex`, line 42. The English prints `K₀ = {⟨x, e⟩ : x ∈ W_e}`; the Portuguese prints `{⟨e, x⟩ : x ∈ W_e}`. The definition displayed just above is `K₀ = {⟨e, x⟩ : φ_e(x)↓}`, with the index first.

### en-pt-10

![en-pt-10: Bounded minimization: z⃗ instead of x⃗ in case 3](en-pt-10.png)

`content/computability/recursive-functions/bounded-minimization.tex`, line 48. In case 3 the English prints `m_R(z⃗, y + 1) = y + 1`; the Portuguese prints `m_R(x⃗, y + 1)`. In cases 1 and 2 the first argument of `m_R` is `x⃗`, and the condition in the same item is `R(x⃗, z)`.

### en-pt-11

![en-pt-11: Problem 15.10: state q for q0, and M′ for M″](en-pt-11.png)

`content/turing-machines/undecidability/trakhtenbrot.tex`, lines 70 and 72. The English prints the instruction `δ(q₀, ⊔) = ⟨q, ⊔, N⟩` and, for the successor at 1, the superscript `M′`; the Portuguese prints `⟨q₀, ⊔, N⟩` and `M″`. The machine has “the single state q₀”, and the structure being defined is `M″`, as in the values given for 0 and 2.

### en-pt-12

![en-pt-12: Proof: value of t2 written n instead of m](en-pt-12.png)

`content/incompleteness/representability-in-q/sigma1-completeness.tex`, line 116. The English prints `Q ⊢ t₂ = n̄`; the Portuguese prints `Q ⊢ t₂ = m̄`. The line above fixes `n = Val^𝔑(t₁)` and `m = Val^𝔑(t₂)`, and the next sentence considers the case `n = m`.

### en-pt-13

![en-pt-13: Primitive recursion: h(x, z⃗) instead of h(x⃗, y)](en-pt-13.png)

`content/incompleteness/representability-in-q/prim-rec.tex`, lines 14–15. The English prints “the function `h(x, z⃗)`”; the Portuguese prints `h(x⃗, y)`. The equations displayed just below define `h(x⃗, 0)` and `h(x⃗, y + 1)`.

### en-pt-14

![en-pt-14: Condition under ∀w written with x instead of the bound variable w](en-pt-14.png)

`content/second-order-logic/metatheory/second-order-arithmetic.tex`, lines 121–122. The English prints `∀w u(x′) = u(x)′` in the formula that defines addition; the Portuguese prints `∀w u(w′) = u(w)′`. The quantifier binds w, and the condition stated just above is `u(n′) = u(n)′` for all n.

### en-pt-15

![en-pt-15: One-step β-reduction in place of parallel reduction in the inductive definition](en-pt-15.png)

`content/lambda-calculus/church-rosser/parallel-beta-reduction.tex`, line 20. In clause 2 of the definition of parallel β-reduction the English prints `N →β N′` (one-step β-reduction); the Portuguese prints `N ⇒β N′`. The clause is part of the inductive definition of `⇒β`, and the other clauses (lines 22–25) also have `⇒β` in their premises.

### en-pt-16

![en-pt-16: Substitution for the wrong variable in case 2 of the proof](en-pt-16.png)

`content/lambda-calculus/syntax/substitution.tex`, line 105. In case 2 of the proof the English prints `(PQ)[N/y]`; the Portuguese prints `(PQ)[N/x]`. The theorem is about `M[N/x]`, and the same sentence expands the substitution as `(P[N/x])(Q[N/x])`.

### en-pt-17

![en-pt-17: Index of the union does not match its bound variable](en-pt-17.png)

`content/set-theory/choice/countablechoice.tex`, line 64. The English prints `|⋃_{i<n} A_n|`; the Portuguese prints `|⋃_{i<n} A_i|`. The union runs over the index i, as in the definition of `B_n` just above, and the right-hand side is `|A₀| + … + |A_{n−1}|`.

### en-pt-18

![en-pt-18: Bound index m with terms indexed by n](en-pt-18.png)

`content/set-theory/replacement/refproofs.tex`, line 42. The English prints `S = ⋃_{m<ω} S_n`; the Portuguese prints `S = ⋃_{n<ω} S_n`. The bound index has to be the index n of `S_n`; m does not occur in the term.

### en-pt-19

![en-pt-19: Lower-case b for the set B in the definition of β](en-pt-19.png)

`content/set-theory/spine/foundation.tex`, line 82. In the definition of β the English prints `(∃x ∈ b)`; the Portuguese prints `(∃x ∈ B)`. No b is introduced in the proof: B is the set given by Foundation a few lines above, and the next line concludes `B ⊆ V_β`.

### en-pt-20

![en-pt-20: Rule name ¬R on two left-negation inferences in the derivation of DUAL](en-pt-20.png)

`content/normal-modal-logic/sequent-calculus/proofs-in-K.tex`, lines 85 and 102. In the derivation of DUAL the English labels two inferences `¬R`; the Portuguese labels them `¬L`. Both inferences introduce ¬ on the left of the sequent: from `φ ⇒ φ` to `¬φ, φ ⇒`, and from `⇒ □φ, ♢¬φ` to `¬♢¬φ ⇒ □φ`.

### en-pt-21

![en-pt-21: Truth condition of □ given with “some” and with □ψ on both sides](en-pt-21.png)

`content/normal-modal-logic/filtrations/introduction.tex`, lines 88–89. The English prints `𝔐, w ⊩ □ψ iff for some v ∈ W, 𝔐, v ⊩ □ψ`; the Portuguese prints `para todo v ∈ W, 𝔐, v ⊩ ψ` (“for every v ∈ W”). With no accessibility relation, □ψ is true at w when ψ is true at every world; the English uses “some” and repeats □ψ on the right.

### en-pt-22

![en-pt-22: x ≠ ∅ in place of A ≠ ∅ in the unpacking of the hypothesis](en-pt-22.png)

`content/methods/proofs/inference-patterns.tex`, lines 310–311. The English prints `So x ≠ ∅ iff for some x, x ∈ A`; the Portuguese prints `A ≠ ∅ sse para algum x, x ∈ A` (“A ≠ ∅ iff for some x, x ∈ A”). The paragraph unpacks the hypothesis `A ≠ ∅`, and the lines just above derive “`A ≠ ∅` iff either some `x ∈ A` is `∉ ∅` or …”.

### en-pt-23

![en-pt-23: Conjunction with the same conjunct twice](en-pt-23.png)

`content/intuitionistic-logic/introduction/natural-deduction.tex`, line 59. The English prints `φ₁ ∧ φ₁`; the Portuguese prints `φ₁ ∧ φ₂`. The same paragraph says that `N₁` is a construction of `φ₁` and `N₂` a construction of `φ₂`.

### en-pt-24

![en-pt-24: Same term on both sides of the equation instead of the two orders of the arguments](en-pt-24.png)

`content/many-valued-logic/three-valued-logics/lukasiewicz.tex`, lines 54–55. The English prints `∧̃(F, U) = ∧̃(F, U) = F`; the Portuguese prints `∧̃(F, U) = ∧̃(U, F) = F`. The display above gives both orders of the arguments: `∧̃(T, U) = ∧̃(U, T) = U`.

### en-pt-25

![en-pt-25: Material conditional in a non-entailment about the strict conditional](en-pt-25.png)

`content/counterfactuals/introduction/strict-conditional.tex`, line 33. In (62.18) the English prints `¬(φ → ψ) ⊭ φ ∧ ¬ψ`; the Portuguese prints `¬(φ ⥽ ψ) ⊭ φ ∧ ¬ψ`. With the material conditional the entailment holds; the list is about the strict conditional, and (62.19) is the converse `φ ∧ ¬ψ ⊨ ¬(φ ⥽ ψ)`.

### layout-01

![layout-01: Photograph printed over the text (fixed)](layout-01.png)

_Lógica Intermediária_ (`il-screen-pt.pdf`), Appendix D, p. 561 of the 30 November edition and p. 560 of this edition. The 30 November edition prints the photograph of Alfred Tarski (Fig. D.9) over the end of the Tarski biography and the start of section D.10, with the caption on top of a line of text; this edition prints that passage with no image over it, and the photograph stands beside the start of section D.9, on p. 559.

### layout-02

![layout-02: Table of contents: page number run into an entry (fixed)](layout-02.png)

_Sequentes, Provas, Tipos_ (`spt-screen-pt.pdf`), table of contents, p. 8. The 30 November edition prints the entry «6.4 Recuperação de Provas a Partir de Termos de Prova» with its page number, 143, run into the last word, with no leader dots; this edition breaks the entry over two lines, with leader dots and 143 in the page-number column.

### layout-03

![layout-03: Table of contents: part number run into the part title (fixed)](layout-03.png)

_The Open Logic Text_, complete edition (`complete-pt.pdf`), table of contents, p. 23. The 30 November edition prints the number of Part XVIII against its title, «XVIIIHistória»; this edition prints «XVIII História», with a space between number and title as in the other part entries.

### layout-04

![layout-04: Running head on two lines (fixed)](layout-04.png)

_The Open Logic Text_, complete edition (`complete-pt.pdf`), p. 602. The 30 November edition sets the running head «36.7. Q NÃO POSSUI EXTENSÕES COMPLETAS, CONSISTENTES E AXIOMATIZÁVEIS» on two lines, close to the first line of text; this edition sets it on one line, in a smaller size.

### layout-05

![layout-05: Running head on two lines (fixed)](layout-05.png)

_The Open Logic Text_, complete edition (`complete-pt.pdf`), p. 641. The 30 November edition sets the running head «CAPÍTULO 40. LÓGICA DE SEGUNDA ORDEM E TEORIA DOS CONJUNTOS» on two lines, with «CONJUNTOS» alone on the second; this edition sets it on one line, in a smaller size.

### layout-06

![layout-06: Section heading alone at the foot of a page (fixed)](layout-06.png)

_E Se?_ (`wi-screen-pt.pdf`), chapter 8, p. 108 of the 30 November edition and p. 109 of this edition. The 30 November edition prints the heading «8.2 A Linguagem da Lógica Modal Básica» as the last line of p. 108, with Definition 8.1 on the next page; this edition opens p. 109 with the heading, followed by Definition 8.1.

### layout-07

![layout-07: Section heading alone at the foot of a page (fixed)](layout-07.png)

_Sequentes, Provas, Tipos_ (`spt-screen-pt.pdf`), Appendix E, p. 281 of the 30 November edition and p. 282 of this edition. The 30 November edition prints the headings «E.4 Regras de Quantificadores» and «Regras para ∀» at the foot of p. 281, with the rules on the next page; this edition opens p. 282 with both headings, followed by the box with the rules ∀L and ∀R.

### layout-08

![layout-08: Tableau running off the page (fixed)](layout-08.png)

_Caixas e Diamantes_ (`bd-screen-pt.pdf`), Appendix E, p. 310. The 30 November edition sets the justification column of the second tableau past the right margin, so that «Hipótese» is cut off at the page edge as «Hipótes»; this edition sets the tableau within the text width, with «Hipótese» complete.

### layout-09

![layout-09: Derivation running off the page (fixed)](layout-09.png)

_Incompletude e Computabilidade_ (`ic-screen-pt.pdf`), Appendix C, p. 311 of the 30 November edition and p. 310 of this edition. The 30 November edition sets the second derivation wider than the page, so that the rule labels «∨Intro» and «¬Elim» at its right end are cut off at the page edge; this edition sets the derivation within the text width, with both labels complete.

### layout-10

![layout-10: Display running past the margin (fixed)](layout-10.png)

_Conjuntos, Lógica, Computação_ (`slc-screen-pt.pdf`), chapter 4, p. 80. The 30 November edition sets the two-row enumeration that follows «Nossa enumeração completa começa, portanto, assim:» past the right margin, with the final «. . .» of each row at the page edge; this edition sets both rows within the text width.

### layout-11

![layout-11: PDF bookmarks: missing λ (fixed)](layout-11.png)

_The Open Logic Text_, complete edition (`complete-pt.pdf`), PDF bookmarks of the part «O Cálculo Lambda» and its first chapter (pp. 646–659); each panel lists the bookmarks as stored in the file. The 30 November edition stores seven section bookmarks of this chapter without the Greek letter, e.g. «Funções Aritméticas -definíveis»; this edition stores «Funções Aritméticas λ-definíveis», as in the printed headings.

### layout-12

![layout-12: PDF bookmarks: TeX quotation marks (fixed)](layout-12.png)

_Teoria dos Conjuntos_ (`settheory-screen-pt.pdf`), PDF bookmarks of chapter 7 (pp. 112–121); each panel lists the bookmarks as stored in the file. The 30 November edition stores the bookmark of section 7.4 as «7.4 ``Prova'' de Dedekind», with TeX-style quotation marks; this edition stores «7.4 “Prova” de Dedekind», as in the table of contents.
