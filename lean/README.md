# Lean development

Lean 4.35.0 is fixed by [lean-toolchain](lean-toolchain). [lakefile.toml](lakefile.toml) pins Mathlib to [56a0058](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679). [lake-manifest.json](lake-manifest.json) records the dependency revisions.

## Entry points

- Import [SkewHilbert](SkewHilbert.lean) for the library or [Solution](Solution.lean) for the paper statements. [Endpoint](SkewHilbert/Endpoint.lean) gives the correspondence with the original conjecture. [Grid](SkewHilbert/Grid.lean) proves the sampling lemma independently of the trial family.
- [Challenge.lean](Challenge.lean) imports Mathlib and contains 35 deliberate proof holes. The same names occur in Solution in a separate environment. The two modules must be compiled separately.
- [comparator.json](comparator.json) specifies the 35 statements. No definition is open for replacement. [audit.json](audit.json) adds 145 theorems. [Audit.lean](Audit.lean) asks for the axioms of all 180 declarations.

## Check locally

Run `lake exe cache get` followed by `lake build` here. The 35 placeholder warnings in the question file are expected. From the repository root, `python scripts/check_lean.py` rebuilds the project in fresh storage, compares the statements and replays the solution and its dependencies in the kernel. See the [reproduction guide](../docs/reproducibility.md).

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
| [Solution](Solution.lean) | `SkewHilbert` |
| [Audit](Audit.lean) | `Solution` |

[Theorem map](../docs/theorem-map.md) · [Declaration index](../docs/lean-index.md) · [Attribution](../docs/contributions.md) · [License scope](../NOTICE)
