# The sharp norm deficit of the finite skew Hilbert matrix

**Chen Yanxi** · Version 1.2.0 · 22 December 2026 · 10 pages

[Read the paper](output/pdf/SkewHilbertNorm.pdf) · [TeX](paper/main.tex) · [Theorem map](docs/theorem-map.md) · [Lean proofs](lean/Solution.lean) · [Verification record](verification/README.md) · [Releases](https://github.com/yxchen-leo/skew-hilbert-norm/releases)

For each positive integer $R$, let $T_R$ be the real $R\times R$ matrix with zero diagonal and entry $1/(j-k)$ in row $j$, column $k$ when $j\ne k$. Theorem 1.1 determines the leading term of the Euclidean operator norm deficit.

$$
\lim_{R\to\infty}\frac{R(\pi-\lVert T_R\rVert)}{\log R}=\frac{2}{\pi}.
$$

Here $\log$ denotes the natural logarithm. The norm equals the largest singular value. It also equals the largest imaginary part of an eigenvalue, which is positive for $R\ge2$ and zero for $R=1$.

## What problem does this answer?

The conjecture in [Matthews, p. 1](http://www.numbertheory.org/PDFS/hilbert.pdf#page=1) is about the upper imaginary endpoint. The [OEIS A076823 comment](https://oeis.org/A076823) points to this problem. The sequence itself uses a different matrix.

The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/9355edad9bb8e73b85418d8e5b6e06df76b93b0e/statements/oeis-a076823.lean) asks for a positive constant in the norm asymptotic. The [Lean proof](lean/SkewHilbert/Endpoint.lean) identifies the two formulations and proves that the only possible constant is $2/\pi$. The [single-file proof](https://github.com/lefttosolve2/open-math-agents/pull/293679) is an earlier submission with its own review history.

## Reading the proof

A [first moment](paper/sections/01-norm-and-moment.tex) represents the deficit. One-sided averaging limits concentration near the jump at zero. A vector sampled from a function with logarithmic phase gives the matching bound. The [outline](docs/proof-outline.md) gives the two estimates and their roles.

- The [Lean comparison](lean/comparator.json) covers 45 statements. It includes the concentration and angle threshold in Remark 3.3, all signs in (4.1) and both columns of the table. The [declaration index](docs/lean-index.md) links to the proofs and 206 additional checks. The [formalization metadata](formalization.yaml) records their scope.
- At order 128 the scaled deficit still exceeds 1.89, far above its limiting value of about 0.637. The [Lean proof](lean/SkewHilbert/SignResults.lean) and two [independent programs](computations/README.md) verify all four printed rows. The proof of the limit uses no finite examples.
- [Palomar v2](https://palomar-registry.org/entry?id=PALOMAR-2026-12-18-000182&version=2) records 45 statements at [commit `af3a9ec2`](https://github.com/yxchen-leo/skew-hilbert-norm/tree/af3a9ec2b8b7b963193aa5344453b39f6865e350). Their names match the comparison list above. The [Palomar v1 entry](https://palomar-registry.org/entry?id=PALOMAR-2026-12-18-000182&version=1) identifies the earlier three-statement snapshot.

## Reproduce the results

With Git, Python 3.10 or later, elan and either Tectonic or XeLaTeX, run the following from the repository root.

```sh
cd lean
lake exe cache get
cd ..
python scripts/verify_all.py
```

To check all four rows by both methods, use `python scripts/check_computations.py`. For individual checks, an offline Mathlib checkout or the source package, see the [reproduction guide](docs/reproducibility.md). A PDF build leaves the checked-in manuscript unchanged.

## Attribution and citation

This manuscript and its accompanying formalization used OpenAI Codex (GPT-6) extensively. OpenAI Codex (gpt-6.3-astra) assisted with the revision. [Contributions and sources](docs/contributions.md) describes the roles of earlier contributors, the source history and AI assistance. This repository makes no claim of priority or peer review.

For the paper use the [BibTeX entry](citation.bib). The [citation file](CITATION.cff) also identifies the software version. [History](HISTORY.md) records the changes in this edition.

## Rights

The software, including the Lean code, computations, verification scripts and workflow, is distributed under the [Apache License, Version 2.0](LICENSE). The manuscript, its TeX sources and the PDF are © 2026 Chen Yanxi. **All rights reserved for the manuscript.** See [NOTICE](NOTICE) for the boundary and the upstream notices.
