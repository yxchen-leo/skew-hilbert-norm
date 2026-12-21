# The sharp norm deficit of the finite skew Hilbert matrix

**Chen Yanxi** · Lean 4.35.0 · [Release v1.1.0](https://github.com/yxchen-leo/skew-hilbert-norm/releases/tag/v1.1.0) · [Manuscript](https://github.com/yxchen-leo/skew-hilbert-norm/blob/1cf14d2041bf9790fee87563e22361d09e9f6386/output/pdf/SkewHilbertNorm.pdf) · [Complete development](https://github.com/yxchen-leo/skew-hilbert-norm/tree/1cf14d2041bf9790fee87563e22361d09e9f6386)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/skew-hilbert-norm/blob/1cf14d2041bf9790fee87563e22361d09e9f6386/docs/theorem-map.md)

For the zero-diagonal matrix with off-diagonal entries 1/(j−k), the gap between π and its Euclidean operator norm is asymptotic to (2/π)(log R)/R. The upper imaginary endpoint of the spectrum gives the same asymptotic. This version also proves the exact variational identity and the sampling estimates.

The [first version](https://palomar-registry.org/entry?id=PALOMAR-2026-12-18-000182&version=1) compared three declarations. Here the formulations in the [Left to Solve submission](https://github.com/lefttosolve2/open-math-agents/pull/293679) and [Matthews, p. 1](http://www.numbertheory.org/PDFS/hilbert.pdf#page=1) are related explicitly. The norm and the largest imaginary part agree in every positive order. The latter is positive from order two on. The [OEIS A076823 comment](https://oeis.org/A076823) refers to this question. The sequence definition concerns the Hankel matrix.

The formal statement in the catalogue is due to [deandradep-byte](https://github.com/lefttosolve2/open-math-agents/pull/124023). [dzako](https://github.com/lefttosolve2/open-math-agents/pull/275806) proposed the coefficient, reduced the claim to two estimates and supplied the Rayleigh and Fourier proofs. The order lower estimate is discussed in [note 1216266](https://lefttosolve.com/api/desk/board?problem=oeis-a076823&since=1215785). The present work supplies both sharp estimates and identifies the coefficient.

## Compared statements

- `SkewHilbertClaim.norm_limit`. Theorem 1.1. Limit of R times the norm deficit divided by log R.
- `SkewHilbertClaim.spectral_edge`. Theorem 1.1. The upper endpoint is attained and has imaginary part equal to the norm in every positive size.
- `SkewHilbertClaim.eigenvalue_limit`. Theorem 1.1 for an arbitrary sequence of maximal imaginary parts in all positive sizes.
- `SkewHilbertClaim.catalogue_solution`. The positive-coefficient existence assertion in the Left to Solve statement.
- `SkewHilbertClaim.size_one`. Proposition 1.2. The one by one matrix has norm zero.
- `SkewHilbertClaim.positive_endpoint`. Theorem 1.1. The norm is the positive upper imaginary endpoint for R ≥ 2.
- `SkewHilbertClaim.imaginary`. Proposition 1.2. Every spectral value has real part zero.
- `SkewHilbertClaim.largest_modulus`. Proposition 1.2. The maximum eigenvalue modulus is the norm for R ≥ 1.
- `SkewHilbertClaim.endpoint_eq`. Theorem 1.1. Any upper endpoint as in Matthews equals the operator norm for R ≥ 2.
- `SkewHilbertClaim.source_iff`. Equivalence of the existence questions in the catalogue and in the eigenvalue formulation, even without a sign assumption on the latter coefficient.
- `SkewHilbertClaim.unique_constant`. Theorem 1.1. For any such edge sequence, the asymptotic with coefficient c holds exactly when c = 2/π.
- `SkewHilbertClaim.minimum`. Proposition 1.2, (1.1). Attained minimum of the normalized first moment on the unit sphere.
- `SkewHilbertClaim.parseval`. Section 1.1. Integral of the squared modulus of the trigonometric polynomial.
- `SkewHilbertClaim.entry`. Proposition 1.2. Fourier coefficient with frequency j − k, including the zero frequency.
- `SkewHilbertClaim.quadratic`. Proposition 1.2, (1.2). Exact complex quadratic form after multiplication by i.
- `SkewHilbertClaim.first_moment`. Proposition 1.2, (1.2). Integral with multiplier π − t in terms of the first moment.
- `SkewHilbertClaim.smoothing`. Equation (2.2). Pointwise cost at most √R times Rh.
- `SkewHilbertClaim.backward`. Equation (2.3). Square root bound for the backward average when the integration interval lies in [−π,0].
- `SkewHilbertClaim.rectangle`. Lemma 2.1, (2.5). Rectangle estimate with the three side conditions.
- `SkewHilbertClaim.evacuation`. Proposition 2.2. Uniform estimate for all unit vectors with moment at most c log R / R, for each c strictly between 0 and 2/π.
- `SkewHilbertClaim.increment_bound`. Lemma 3.1, (3.5). Squared norm of the increment of shifted samples.
- `SkewHilbertClaim.sample_energy`. Lemma 3.1, (3.5). Integral of the squared sample norm over shifts.
- `SkewHilbertClaim.factor_bound`. Lemma 3.1. Lower bound 2/π for the modulus of the coefficient in (3.6).
- `SkewHilbertClaim.sampling_identity`. Lemma 3.1, (3.6). Identity for the integral at the real frequency Rt.
- `SkewHilbertClaim.sampling_lemma`. Lemma 3.1, (3.2) to (3.4). Norm error, mass on the second half and first moment.
- `SkewHilbertClaim.phase_regular`. Section 3.2, (3.7). Continuous wave and derivative with the derivative relation on the open interval.
- `SkewHilbertClaim.phase_mass`. Equation (3.8). Integral of the squared modulus of the wave.
- `SkewHilbertClaim.phase_norm`. Equation (3.8). Derivative bound for the logarithmic phase.
- `SkewHilbertClaim.moment_recursion`. Section 3.2. Recursion for the integrals of powers of x(1−x).
- `SkewHilbertClaim.mass_limit`. Equation (3.8). The square root of the ratio of successive even moments tends to 4.
- `SkewHilbertClaim.fourier_decay`. Lemma 3.2, (3.9). Existence of the constant for each fixed angle strictly between zero and π.
- `SkewHilbertClaim.part1`. Proposition 1.2. Rayleigh criterion for the operator norm bound (H1).
- `SkewHilbertClaim.part2`. Proposition 1.2. Integral expression for the real part of the Hermitian form (H2).
- `SkewHilbertClaim.part3`. Section 2. Uniform estimate on both ends by reflection, implying (2.6) via H1 and H2 (H3).
- `SkewHilbertClaim.part4`. Section 3.3. Existence of a normalized trial vector for each relative error and all large R (H4).

The catalogue asks for some positive coefficient. For the eigenvalue in Matthews, the existence questions are equivalent and Lean identifies the unique possible coefficient. The sequence in the title of OEIS A076823 uses a different matrix. The determinant recurrence, the two computations and the printed decimals in Section 4.1 are separate from the formal proof. No second term is asserted.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 35 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/skew-hilbert-norm/blob/1cf14d2041bf9790fee87563e22361d09e9f6386/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/skew-hilbert-norm/blob/1cf14d2041bf9790fee87563e22361d09e9f6386/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
