# Version history

## Version 1.2.0 · 22 December 2026

- Compute the exact second moment in Remark 3.3 and prove the fixed-angle criterion with the explicit contour constant.
- Prove the signs of the leading minors at both endpoints in every row of the table. Check the exact divisions in Lean and derive the strict bounds for both columns.
- Keep the two independent Python computations. Expand the comparison from 35 to 45 targets and the audit from 180 to 251 declarations.

## Version 1.1.0 · 21 December 2026

- The revised paper distinguishes the norm, the largest imaginary part and the matrix in the OEIS sequence. It explains the two parameter limits and gives the finite intervals and their checks.
- [Endpoint](lean/SkewHilbert/Endpoint.lean) proves attainment in (1.1), positivity for R ≥ 2 and equivalence with the eigenvalue question. [Grid](lean/SkewHilbert/Grid.lean) proves Lemma 3.1. The smoothing and average bounds now match (2.2) and (2.3).
- The [theorem map](docs/theorem-map.md) links 35 independent statements, up from three. The [Lean index](docs/lean-index.md) lists all 180 public theorem checks.
- A second calculation using outward-rounded interval arithmetic checks the finite examples. Both programs check the same printed table.

## Repository release v1.0.1 · 18 December 2026

Make the matrix dimension and Euclidean operator norm explicit in the statement of the conjecture from the OEIS comment. The manuscript and proof sources are unchanged from the 18 December layout update.

## Typesetting update · 18 December 2026

- The 8-page PDF leaves at least one inch of clear space on each side, including above the running title and below the page number. The abstract, notes, running heads and references use 10-point type.
- Added a [page margin check](scripts/check_pdf.py) and refreshed the [verification record](verification/README.md) and source archive digest.
- The manuscript date, mathematical text, numbering, Lean sources and licenses are unchanged.

## 1.0.0 · 15 December 2026

First repository edition of *The sharp norm deficit of the finite skew Hilbert matrix*.

- Added the manuscript, section sources, bibliography and PDF.
- Reorganized the [earlier formalization](https://github.com/yxchen-leo/open-math-agents/tree/45cd8c20a88e1f34f8cac77503832a913a758e36/research/oeis-a076823) for Lean 4.35.0 with pinned Mathlib dependencies.
- Separated three independently stated proof obligations from their solutions and mapped 19 audited declarations to the paper.
- Included exact finite checks, an export comparison and kernel replay, a reproducible source archive builder and a GitHub workflow.

The [Left to Solve submission](https://github.com/lefttosolve2/open-math-agents/pull/293679) concerns the earlier platform statement. This repository has its own scope as described in the [theorem map](docs/theorem-map.md).
