# Contributions and sources

**Manuscript by Chen Yanxi** · GitHub account [yxchen-leo](https://github.com/yxchen-leo)

## Mathematical background

The problem statement was formalized by [deandradep-byte](https://github.com/lefttosolve2/open-math-agents/pull/124023). [dzako](https://github.com/lefttosolve2/open-math-agents/pull/275806) proposed the coefficient `2/π`, gave the reduction to two estimates and supplied the Rayleigh and Fourier arguments. Those arguments are adapted in [Reduction.lean](../lean/SkewHilbert/Reduction.lean). The paper also credits nixhound for the earlier order estimate in research note 1216266.

The work here supplies the estimates at the two sides of the symbol jump, including the uniform lower bound and a sampled trial vector for the matching upper bound. It derives the explicit asymptotic, records the eigenvalue version and checks four finite sections. The original existential target is retained as `OMA.solution`.

## Source history

The separate [platform contribution](https://github.com/lefttosolve2/open-math-agents/pull/293679) addresses the conjecture about the spectral edge in the comment on OEIS A076823. This repository builds on the [standalone source revision](https://github.com/yxchen-leo/open-math-agents/tree/45cd8c20a88e1f34f8cac77503832a913a758e36/research/oeis-a076823). It can be checked without a checkout of Left to Solve.

The earlier `A076823.lean` has been divided into definitions, reduction, moments, lower bound, logarithmic phase and sampling. The explicit constant and spectral results live in `LeadingConstant.lean` and `SpectralEdge.lean`. The new question and answer modules expose the coefficient and the eigenvalue interpretation directly. Compilation uses Lean 4.35.0. The port updates changed Mathlib names, removes redundant tactics and makes module dependencies explicit. Individual source comments, the [original upstream notice](../lean/UPSTREAM-NOTICE.txt) and the [license scope](../NOTICE) preserve the credit information.

## Use of AI and review status

OpenAI Codex (GPT-6) was used extensively to develop mathematical arguments, write and check Lean proofs, search the literature, run computations, draft the paper and organize this repository. Earlier components have their own authors and tool histories. Details appear in the [bibliography](../paper/references.tex) and the Lean headers.

The verification record covers the specified declarations and finite tests. Human assessment of the exposition, the match to the original literature and any claim of priority remains separate. No external endorsement or acceptance is implied.
