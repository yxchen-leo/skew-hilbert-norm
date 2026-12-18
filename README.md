# The sharp norm deficit of the finite skew Hilbert matrix

**Chen Yanxi** · Manuscript dated 15 December 2026 · Typeset 18 December 2026 · 8 pages

[Read the paper](output/pdf/SkewHilbertNorm.pdf) · [TeX](paper/main.tex) · [Theorem map](docs/theorem-map.md) · [Lean proofs](lean/Solution.lean) · [Verification record](verification/README.md) · [Releases](https://github.com/yxchen-leo/skew-hilbert-norm/releases)

For each positive integer $R$, let $T_R$ be the real $R\times R$ matrix with zero diagonal and entry $1/(j-k)$ in row $j$, column $k$ when $j\ne k$. Theorem 1.1 determines the leading term of the Euclidean operator norm deficit.

$$
\lim_{R\to\infty}\frac{R(\pi-\lVert T_R\rVert)}{\log R}=\frac{2}{\pi}.
$$

Here $\log$ is the natural logarithm and $\lVert T_R\rVert$ is the largest singular value. The largest imaginary part of an eigenvalue equals $\lVert T_R\rVert$ for every positive size. This gives the same limit in the spectral formulation of the conjecture recorded in the [comment on OEIS A076823](https://oeis.org/A076823). The proof concerns that comment. The sequence definition is a separate question.

## Reading the proof

The [two-sided estimate](lean/SkewHilbert/LeadingConstant.lean) and [spectral interpretation](lean/SkewHilbert/SpectralEdge.lean) are formalized. The four rows of the table in Section 4 are checked independently by [integer and rational arithmetic](computations/finite.py). The paper makes no claim about a second asymptotic term.

The [proof outline](docs/proof-outline.md) follows the argument section by section. The [Lean guide](lean/README.md) describes the independent [statements](lean/Challenge.lean) and the solution. The [machine-readable mapping](formalization.yaml) lists the covered results and their scope.

## Reproduce the results

With Git, Python 3.10 or later, elan and either Tectonic or XeLaTeX, run the following from the repository root.

```sh
cd lean
lake exe cache get
cd ..
python scripts/verify_all.py
```

To run just the exact examples, use `python scripts/check_computations.py`. For individual checks, an offline Mathlib checkout or the source package, see the [reproduction guide](docs/reproducibility.md). A PDF build leaves the checked-in manuscript unchanged.

## Attribution and citation

This manuscript and its accompanying formalization used OpenAI Codex (GPT-6) extensively. [Contributions and sources](docs/contributions.md) describes the roles of earlier contributors, the source history and AI assistance. This repository makes no claim of priority or peer review.

For the paper use the [BibTeX entry](citation.bib). The [citation file](CITATION.cff) also identifies the software version. [History](HISTORY.md) records the changes in this edition.

## Rights

The software, including the Lean code, computations, verification scripts and workflow, is distributed under the [Apache License, Version 2.0](LICENSE). The manuscript, its TeX sources and the PDF are © 2026 Chen Yanxi. **All rights reserved for the manuscript.** See [NOTICE](NOTICE) for the boundary and the upstream notices.
