# Verification record

Version 1.0.0 (manuscript) · Repository v1.0.1 · [Manifest and environment](manifest.json) · [SHA-256 inventory](SHA256SUMS)

The 18 December 2026 layout update preserves the manuscript version. The [paper log](paper.log) covers the new PDF and source archive. The Lean log covers the unchanged proof sources.

| Check | Recorded result |
| --- | --- |
| [Lean reconstruction](lean.log) | 11 project modules built from source with the pinned dependencies |
| Axiom audit | 19 declarations using only `Classical.choice`, `Quot.sound` and `propext` |
| Independent interface | Three statements and their referenced definitions matched in `Lake.Check` |
| Kernel | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Exact examples](computations.log) | All recorded values reproduced |
| [Manuscript](paper.log) | Tectonic built the paper and its extracted archive. pdfLaTeX also compiled the archive. |
| [Margins](../scripts/check_pdf.py) | All 8 pages passed the one-inch check, including running heads and page numbers. |

The three `sorry` placeholders belong exclusively to the deliberately separate challenge module. The proof modules contain none. The recorded comparison used the public Lake libraries on Windows. The optional Linux command has its own CI output.

The four finite sections in Section 4 are checked by exact arithmetic. The limits of the formalization are documented in the [theorem map](../docs/theorem-map.md). The logs describe local checks. No priority determination or external mathematical review is implied.

Run `python scripts/verify_release.py` to verify the checkout. The manifest covers the material and logs. The checksum list additionally covers the manifest and excludes itself. A digest confirms consistency with this version. The [reproduction guide](../docs/reproducibility.md) explains how to rerun the checks.

The GitHub release attaches a TeX-only `paper-source.zip` for the manuscript. The larger bundle below also contains Lean and Python files, so its digest is different.

The deterministic source bundle `SkewHilbertNorm-arXiv.zip` has 34 entries. Recreate it with `python scripts/package_arxiv.py --test`. Its SHA-256 digest is

```text
717f4ebcaaeab1946340c5537ff27f391e766b0a0262e0f8e8d2facea57cbe42
```
