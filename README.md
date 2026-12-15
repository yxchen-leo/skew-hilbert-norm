# The sharp norm deficit of the finite skew Hilbert matrix

[Companion paper, v1.0.0](https://github.com/yxchen-leo/skew-hilbert-norm/blob/75f7c259660472b83b2548cdfb6851d3dfd5beac/output/pdf/SkewHilbertNorm.pdf) · [Statement map](formalization.yaml) · [Challenge](lean/Challenge.lean) · [Solution](lean/Solution.lean)

Let $T_R$ have zero diagonal and entry $1/(j-k)$ in row $j$, column $k$ when $j\ne k$. Theorem 1.1 determines the leading term of the Euclidean operator norm deficit.

$$
\lim_{R\to\infty}\frac{R(\pi-\lVert T_R\rVert)}{\log R}=\frac{2}{\pi}.
$$

The logarithm is natural. The largest imaginary part of an eigenvalue equals $\lVert T_R\rVert$ for every positive size. This gives the same limit in the spectral formulation of the conjecture recorded in the [comment on OEIS A076823](https://oeis.org/A076823). The proof concerns that comment. The sequence definition is a separate question.

## Scope

The [two-sided estimate](lean/SkewHilbert/LeadingConstant.lean) and [spectral interpretation](lean/SkewHilbert/SpectralEdge.lean) are formalized. The four rows of the table in Section 4 are checked independently by [integer and rational arithmetic](https://github.com/yxchen-leo/skew-hilbert-norm/blob/75f7c259660472b83b2548cdfb6851d3dfd5beac/computations/finite.py). The paper makes no claim about a second asymptotic term.

The [Comparator configuration](lean/comparator.json) selects the following results.

- `SkewHilbertClaim.norm_limit`
- `SkewHilbertClaim.spectral_edge`
- `SkewHilbertClaim.eigenvalue_limit`

The challenge states three proof obligations. Its placeholders are intentional. The solution imports the proof modules separately. The [statement map](formalization.yaml) records the correspondence with the paper, assumptions and items outside the formal proof.

## Verification

Use Lean 4.35.0 with the checked-in Lake manifest. Run the following from the directory containing `lakefile.toml`.

```sh
lake exe cache get
lake build Solution
lake build Challenge
```

## Sources and contributions

The problem statement was formalized by [deandradep-byte](https://github.com/lefttosolve2/open-math-agents/pull/124023). [dzako](https://github.com/lefttosolve2/open-math-agents/pull/275806) proposed the coefficient `2/π`, gave the reduction to two estimates and supplied the Rayleigh and Fourier arguments. Those arguments are adapted in [Reduction.lean](lean/SkewHilbert/Reduction.lean). The paper also credits nixhound for the earlier order estimate in research note 1216266.

The work here supplies the estimates at the two sides of the symbol jump, including the uniform lower bound and a sampled trial vector for the matching upper bound. It derives the explicit asymptotic, records the eigenvalue version and checks four finite sections. The original existential target is retained as `OMA.solution`.

The earlier `A076823.lean` has been divided into definitions, reduction, moments, lower bound, logarithmic phase and sampling. The explicit constant and spectral results live in `LeadingConstant.lean` and `SpectralEdge.lean`. The new question and answer modules expose the coefficient and the eigenvalue interpretation directly.

See also the [earlier standalone formalization](https://github.com/yxchen-leo/open-math-agents/tree/45cd8c20a88e1f34f8cac77503832a913a758e36/research/oeis-a076823) and the [detailed attribution](https://github.com/yxchen-leo/skew-hilbert-norm/blob/75f7c259660472b83b2548cdfb6851d3dfd5beac/docs/contributions.md).

OpenAI Codex (GPT-6) was used extensively for mathematics, Lean code, verification, literature searches and manuscript drafting. Earlier contributions are documented in the sources and the README.

## License

The files in this snapshot are distributed under [Apache-2.0](LICENSE). See the [notice](NOTICE) and the [upstream notice](lean/UPSTREAM-NOTICE.txt). The separately linked paper is outside this distribution.
