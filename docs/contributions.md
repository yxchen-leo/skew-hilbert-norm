# Contributions and sources

**Manuscript by Chen Yanxi** · GitHub account [yxchen-leo](https://github.com/yxchen-leo)

## Mathematical background

The problem statement was formalized by [deandradep-byte](https://github.com/lefttosolve2/open-math-agents/pull/124023). [dzako](https://github.com/lefttosolve2/open-math-agents/pull/275806) proposed the coefficient `2/π`, gave the reduction to two estimates and supplied the Rayleigh and Fourier arguments. Those arguments are adapted in [Reduction.lean](../lean/SkewHilbert/Reduction.lean). The paper also credits nixhound for an argument for the order lower bound in [research note 1216266](https://lefttosolve.com/api/desk/board?problem=oeis-a076823&since=1215785). The exact leading constant requires both matching estimates.

The work here supplies the estimates at the two sides of the symbol jump, including the uniform lower bound and a sampled trial vector for the matching upper bound. It derives the explicit asymptotic, records the eigenvalue version and checks four finite sections. The original existential target is retained as `OMA.solution`.

## Source history

The separate [platform contribution](https://github.com/lefttosolve2/open-math-agents/pull/293679) addresses the conjecture about the spectral edge in the comment on OEIS A076823. This repository builds on the [standalone source revision](https://github.com/yxchen-leo/open-math-agents/tree/45cd8c20a88e1f34f8cac77503832a913a758e36/research/oeis-a076823). It can be checked without a checkout of Left to Solve.

The earlier `A076823.lean` has been divided into definitions, reduction, moments, lower bound, logarithmic phase and sampling. The explicit constant and spectral results live in `LeadingConstant.lean` and `SpectralEdge.lean`. The new question and answer modules expose the coefficient and the eigenvalue interpretation directly. Compilation uses Lean 4.35.0. The port updates changed Mathlib names, removes redundant tactics and makes module dependencies explicit. Individual source comments, the [original upstream notice](../lean/UPSTREAM-NOTICE.txt) and the [license scope](../NOTICE) preserve the credit information.

## Comparison with the earlier sources

- The [upstream statement](https://github.com/lefttosolve2/open-math-agents/blob/9355edad9bb8e73b85418d8e5b6e06df76b93b0e/statements/oeis-a076823.lean) agrees with the matrix, norm and existential question in [Definitions](../lean/SkewHilbert/Definitions.lean). The proof in [PR 293679](https://github.com/lefttosolve2/open-math-agents/pull/293679) uses the corresponding theorem type. It was open on 21 December 2026. Our check of the [file at the PR head](https://github.com/lefttosolve2/open-math-agents/blob/53785218b04548b87dca1e6f45eeb51a63a82ee6/proofs/oeis-a076823.lean) used the earlier Lean 4.33.1 project separately.
- The [source record](../verification/provenance.json) pins the [earlier manuscript](https://github.com/yxchen-leo/open-math-agents/blob/568886867fc860a28f9f55a1245b4913251c00cf/research/oeis-a076823/Proof.md) and both Lean predecessors. The present article only claims the leading asymptotic. It makes no claim about a finer correction term.
- [Grid](../lean/SkewHilbert/Grid.lean) treats general sampled functions. [Endpoint](../lean/SkewHilbert/Endpoint.lean) proves the attained minimum, handles size one and proves the equivalence at the same coefficient for every admissible sequence of eigenvalues.
- We adapted checking tools from [record-lattice-triangles](https://github.com/yxchen-leo/record-lattice-triangles/tree/462f4b175e0bc95f156b643bc086ae3ee3e48388/scripts) and used a second calculation by interval elimination to check the table.

## Use of AI and review status

OpenAI Codex (GPT-6) was used extensively to develop mathematical arguments, write and check Lean proofs, search the literature, run computations, draft the paper and organize this repository. OpenAI Codex (gpt-6.3-astra) assisted with the revised manuscript, Lean proofs, finite calculations and source checks. Earlier components have their own authors and tool histories. Details appear in the [bibliography](../paper/references.tex) and the Lean headers.

The verification record covers the specified declarations and finite tests. Human assessment of the exposition, the match to the original literature and any claim of priority remains separate. No external endorsement or acceptance is implied.
