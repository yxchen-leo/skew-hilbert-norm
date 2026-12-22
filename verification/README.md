# Verification record

Version 1.2.0 · [Manifest](manifest.json) · [SHA-256 inventory](SHA256SUMS) · [How to reproduce the checks](../docs/reproducibility.md)

| Check | Result |
| --- | --- |
| [Fresh build](lean.log) | 30 modules built from the pinned Lean and Mathlib sources with cached dependencies |
| Axiom audit | 251 declarations. None uses an axiom outside `propext`, `Quot.sound`, `Classical.choice` |
| Independent comparison | `Lake.Check` matched the 45 selected statements and their referenced definitions |
| Kernel replay | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Finite examples](computations.log) | Both the exact determinant and interval elimination programs agree with all printed rows |
| [Manuscript](paper.log) | Tectonic compiled the manuscript from source and again from a fresh extraction |
| [Margins](../scripts/check_pdf.py) | All 10 pages passed the one-inch check, including running heads and page numbers |

The separate `Challenge.lean` file contains 45 deliberate placeholders. The solution imports none of them. The comparison used the public Lake libraries and Lean kernel on Windows. The optional Linux comparator has its own CI output. The [theorem map](../docs/theorem-map.md) describes the relation of the formal statements to the mathematics in the paper.

Run `python scripts/verify_release.py` to check the file inventory. The manifest covers the source files, PDF and logs. The checksum list also covers the manifest and excludes itself. Checksums establish file identity. They make no claim about mathematical novelty or peer review.

## Two source archives

The release attachment `paper-source.zip` contains the TeX sources of the article. Its SHA-256 is `421bf30b440e3764c81464c2ee7bc26a9abe7c14e4d02ce608baf8c93f31f685`.

Running `python scripts/package_arxiv.py --test` creates the separate combined manuscript and software archive. The resulting `SkewHilbertNorm-arXiv.zip` has 56 files. Its SHA-256 is `3f47842322f35b5d3e25f470dc9032de3557a98f49270d70bfc143b8b278d9b2`.
