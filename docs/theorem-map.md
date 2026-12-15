# Paper and Lean correspondence

[Manuscript](../output/pdf/SkewHilbertNorm.pdf) · [Statement file](../lean/Challenge.lean) · [Machine-readable list](../formalization.yaml)

The interface has three theorems. They state the mathematical claims using definitions independent of the proof modules. The two environments are loaded separately by the comparator. The remaining rows index proof steps and related formulations by mathematical role.

## Interface

| Paper | Declaration | File |
| --- | --- | --- |
| Theorem 1.1, norm limit | `SkewHilbertClaim.norm_limit` | [Solution.lean](../lean/Solution.lean) |
| Theorem 1.1, spectral endpoint | `SkewHilbertClaim.spectral_edge` | [Solution.lean](../lean/Solution.lean) |
| Theorem 1.1, eigenvalue limit | `SkewHilbertClaim.eigenvalue_limit` | [Solution.lean](../lean/Solution.lean) |

## Supporting declarations

| Paper | Declaration | File |
| --- | --- | --- |
| Original existential formulation in the A076823 comment | `OMA.solution` | [Sampling.lean](../lean/SkewHilbert/Sampling.lean) |
| Section 1, Rayleigh inequality | `HilbertEdge.step1` | [Reduction.lean](../lean/SkewHilbert/Reduction.lean) |
| Section 1, Fourier identity | `HilbertEdge.step2` | [Reduction.lean](../lean/SkewHilbert/Reduction.lean) |
| Section 2, rectangle estimate | `HilbertEdge.peak` | [LowerBound.lean](../lean/SkewHilbert/LowerBound.lean) |
| Section 2, uniform form | `HilbertEdge.peak_uniform` | [LowerBound.lean](../lean/SkewHilbert/LowerBound.lean) |
| Section 2, lower bound on the deficit | `HilbertEdge.step3` | [LowerBound.lean](../lean/SkewHilbert/LowerBound.lean) |
| Section 3, contour shift | `HilbertEdge.shift_eq` | [LogPhase.lean](../lean/SkewHilbert/LogPhase.lean) |
| Section 3, negative Fourier mass | `HilbertEdge.negFourier` | [LogPhase.lean](../lean/SkewHilbert/LogPhase.lean) |
| Section 3, sampling estimate | `HilbertEdge.sampled_neg` | [Sampling.lean](../lean/SkewHilbert/Sampling.lean) |
| Section 3, trial vector estimate | `HilbertEdge.step4` | [Sampling.lean](../lean/SkewHilbert/Sampling.lean) |
| Theorem 1.1, ratio tending to one | `HilbertEdge.ratio_one` | [LeadingConstant.lean](../lean/SkewHilbert/LeadingConstant.lean) |
| Theorem 1.1, equivalent asymptotic | `HilbertEdge.exact_equivalence` | [LeadingConstant.lean](../lean/SkewHilbert/LeadingConstant.lean) |
| Theorem 1.1, explicit limit | `HilbertEdge.leading_constant` | [LeadingConstant.lean](../lean/SkewHilbert/LeadingConstant.lean) |
| Spectrum of T | `HilbertEdge.imaginary` | [SpectralEdge.lean](../lean/SkewHilbert/SpectralEdge.lean) |
| Largest imaginary part | `HilbertEdge.top_eigenvalue` | [SpectralEdge.lean](../lean/SkewHilbert/SpectralEdge.lean) |
| Theorem 1.1, eigenvalue formulation | `HilbertEdge.eigenvalue_limit` | [SpectralEdge.lean](../lean/SkewHilbert/SpectralEdge.lean) |

## Scope outside Lean

- **Section 4, finite table** — Independent integer and rational checks in [computations/finite.py](../computations/finite.py).

The matrix norm is the Euclidean operator norm over the complex numbers. LeadingConstant makes the existential coefficient explicit. SpectralEdge proves the eigenvalue formulation. The table uses rational computation independently of Lean. No further asymptotic term is claimed.

[Proof outline](proof-outline.md) · [Public source history](contributions.md) · [Reproduce the checks](reproducibility.md)
