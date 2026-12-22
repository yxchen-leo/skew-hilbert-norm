# Lean development

Lean 4.35.0 is fixed by [lean-toolchain](lean-toolchain). [lakefile.toml](lakefile.toml) pins Mathlib to [56a0058](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). [lake-manifest.json](lake-manifest.json) records the dependency revisions.

## Entry points

- Import [SkewHilbert](SkewHilbert.lean) for the library or [Solution](Solution.lean) for the paper statements. The [definitions](SkewHilbert/Definitions.lean) include both notations for the matrix and the quantities used to measure concentration. [Endpoint](SkewHilbert/Endpoint.lean) gives the correspondence with the original conjecture. [Grid](SkewHilbert/Grid.lean) proves the sampling lemma independently of the trial family.
- [Challenge.lean](Challenge.lean) imports Mathlib and contains 45 proof obligations. The same declarations are proved in Solution or its imports. The two modules must be compiled separately.
- [comparator.json](comparator.json) specifies the 45 statements. No definition is open for replacement. [audit.json](audit.json) adds 206 theorems. [Audit.lean](Audit.lean) asks for the axioms of all 251 declarations.

## Check locally

Run `lake exe cache get` followed by `lake build` here. The 45 placeholder warnings in the question file are expected. From the repository root, `python scripts/check_lean.py` rebuilds the project in fresh storage, compares the statements and replays the solution and its dependencies in the kernel. See the [reproduction guide](../docs/reproducibility.md).

## Finite bounds and concentration

[HilbertConcentration](SkewHilbert/HilbertConcentration.lean) computes the exact second moment about the midpoint. [HilbertAngle](SkewHilbert/HilbertAngle.lean) quantifies the fixed-angle condition. The finite verification starts with [SignRecursion](SkewHilbert/SignRecursion.lean) and separate integer checks for four orders. [SignMinors](SkewHilbert/SignMinors.lean) gives the determinant signs, and [SignResults](SkewHilbert/SignResults.lean) gives the decimal cells for the norm and scaled deficit. Import [Solution](Solution.lean) to use all of these results.

## Module order

| Module | Direct imports |
| --- | --- |
| [Challenge](Challenge.lean) | `Mathlib` |
| [SkewHilbert.Definitions](SkewHilbert/Definitions.lean) | `Mathlib` |
| [SkewHilbert.Reduction](SkewHilbert/Reduction.lean) | `SkewHilbert.Definitions` |
| [SkewHilbert.Moments](SkewHilbert/Moments.lean) | `SkewHilbert.Reduction` |
| [SkewHilbert.Grid](SkewHilbert/Grid.lean) | `SkewHilbert.Moments` |
| [SkewHilbert.LogPhase](SkewHilbert/LogPhase.lean) | `SkewHilbert.Moments` |
| [SkewHilbert.LowerBound](SkewHilbert/LowerBound.lean) | `SkewHilbert.Moments` |
| [SkewHilbert.Sampling](SkewHilbert/Sampling.lean) | `SkewHilbert.Grid`, `SkewHilbert.LowerBound`, `SkewHilbert.LogPhase` |
| [SkewHilbert.LeadingConstant](SkewHilbert/LeadingConstant.lean) | `SkewHilbert.Sampling` |
| [SkewHilbert.SpectralEdge](SkewHilbert/SpectralEdge.lean) | `SkewHilbert.LeadingConstant` |
| [SkewHilbert.Endpoint](SkewHilbert/Endpoint.lean) | `SkewHilbert.SpectralEdge` |
| [SkewHilbert](SkewHilbert.lean) | `SkewHilbert.Endpoint` |
| [SkewHilbert.HilbertConcentration](SkewHilbert/HilbertConcentration.lean) | `SkewHilbert.Sampling`, `Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds` |
| [SkewHilbert.HilbertAngle](SkewHilbert/HilbertAngle.lean) | `SkewHilbert.Sampling`, `Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds` |
| [SkewHilbert.SignRecursion](SkewHilbert/SignRecursion.lean) | Lean prelude |
| [SkewHilbert.SignOrder8](SkewHilbert/SignOrder8.lean) | `SkewHilbert.SignRecursion` |
| [SkewHilbert.SignOrder32](SkewHilbert/SignOrder32.lean) | `SkewHilbert.SignRecursion` |
| [SkewHilbert.SignOrder64](SkewHilbert/SignOrder64.lean) | `SkewHilbert.SignRecursion` |
| [SkewHilbert.SignOrder128](SkewHilbert/SignOrder128.lean) | `SkewHilbert.SignRecursion` |
| [SkewHilbert.SignMatrix](SkewHilbert/SignMatrix.lean) | `SkewHilbert.SignRecursion`, `Mathlib.LinearAlgebra.Matrix.Adjugate`, `Mathlib.Basic.Complex.Basic`, `Mathlib.Algebra.BigOperators.Fin`, `Mathlib.Tactic.FinCases`, `Mathlib.Tactic.FieldSimp`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.Ring`, `Mathlib.Tactic.Positivity`, `Mathlib.Tactic.NormNum` |
| [SkewHilbert.SignRows](SkewHilbert/SignRows.lean) | `SkewHilbert.SignMatrix`, `Mathlib.Tactic.LinearCombination` |
| [SkewHilbert.SignArithmetic](SkewHilbert/SignArithmetic.lean) | `SkewHilbert.SignRows` |
| [SkewHilbert.SignPivot](SkewHilbert/SignPivot.lean) | `SkewHilbert.SignArithmetic` |
| [SkewHilbert.SignSound](SkewHilbert/SignSound.lean) | `SkewHilbert.SignPivot` |
| [SkewHilbert.SignForm](SkewHilbert/SignForm.lean) | `SkewHilbert.SignSound` |
| [SkewHilbert.SignNorm](SkewHilbert/SignNorm.lean) | `SkewHilbert.SignForm`, `Mathlib.Analysis.Complex.ExponentialBounds`, `Mathlib.Analysis.Real.Pi.Bounds`, `SkewHilbert.Endpoint` |
| [SkewHilbert.SignResults](SkewHilbert/SignResults.lean) | `SkewHilbert.SignNorm`, `SkewHilbert.SignOrder8`, `SkewHilbert.SignOrder32`, `SkewHilbert.SignOrder64`, `SkewHilbert.SignOrder128` |
| [SkewHilbert.SignMinors](SkewHilbert/SignMinors.lean) | `SkewHilbert.SignSound`, `SkewHilbert.SignOrder8`, `SkewHilbert.SignOrder32`, `SkewHilbert.SignOrder64`, `SkewHilbert.SignOrder128` |
| [Solution](Solution.lean) | `SkewHilbert`, `SkewHilbert.HilbertConcentration`, `SkewHilbert.HilbertAngle`, `SkewHilbert.SignResults`, `SkewHilbert.SignMinors` |
| [Audit](Audit.lean) | `Solution` |

[Theorem map](../docs/theorem-map.md) · [Declaration index](../docs/lean-index.md) · [Attribution](../docs/contributions.md) · [License scope](../NOTICE)
