# The sharp norm deficit of the finite skew Hilbert matrix

**Chen Yanxi** · Lean 4.35.0 · [Release v1.2.0](https://github.com/yxchen-leo/skew-hilbert-norm/releases/tag/v1.2.0) · [Manuscript](https://github.com/yxchen-leo/skew-hilbert-norm/blob/95021446818c2388efc2ca19e850b4bc31f53269/output/pdf/SkewHilbertNorm.pdf) · [Complete development](https://github.com/yxchen-leo/skew-hilbert-norm/tree/95021446818c2388efc2ca19e850b4bc31f53269)

[Statement file](lean/Challenge.lean) · [Solutions](lean/Solution.lean) · [Comparator](lean/comparator.json) · [Metadata](formalization.yaml) · [Paper correspondence](https://github.com/yxchen-leo/skew-hilbert-norm/blob/95021446818c2388efc2ca19e850b4bc31f53269/docs/theorem-map.md)

For the finite skew Hilbert matrix we prove that the Euclidean norm deficit is asymptotic to (2/pi) log R / R. This is also the deficit of the upper imaginary endpoint. The Lean development includes the limiting coefficient and strict enclosures of the norm and scaled deficit in four finite dimensions.

For each positive integer $R$, let $T_R$ be the real $R\times R$ matrix with zero diagonal and entry $1/(j-k)$ in row $j$, column $k$ when $j\ne k$. Theorem 1.1 determines the leading term of the Euclidean operator norm deficit.

$$
\lim_{R\to\infty}\frac{R(\pi-\lVert T_R\rVert)}{\log R}=\frac{2}{\pi}.
$$

Here $\log$ denotes the natural logarithm. The norm equals the largest singular value. It also equals the largest imaginary part of an eigenvalue, which is positive for $R\ge2$ and zero for $R=1$.

The [comment on OEIS A076823](https://oeis.org/A076823) points to [Matthews, p. 1](http://www.numbertheory.org/PDFS/hilbert.pdf#page=1). The sequence concerns a different Hankel matrix. Here the spectral endpoint and norm formulations agree for all dimensions at least two. The finite calculations cover orders 8, 32, 64 and 128.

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
- `HilbertEdge.phase_speed`. Remark 3.3. The derivative of the phase is A divided by the bump.
- `HilbertEdge.speed_min`. Remark 3.3. For A positive the phase speed has its unique minimum 4A at one half.
- `HilbertEdge.center_variance`. Remark 3.3. Exact second moment about the midpoint of the normalized weight.
- `HilbertEdge.mass_away`. Remark 3.3. Quantitative tail bound by the variance divided by the square of the radius.
- `HilbertEdge.concentration`. Remark 3.3. For every positive radius the normalized mass outside the central interval tends to zero.
- `HilbertEdge.contour_constant`. Lemma 3.2. The shifted Fourier integral with the exact constant chosen in the manuscript.
- `HilbertEdge.constant_limit`. Remark 3.3. The displayed choice of contour constant tends to infinity as the angle tends to pi from below.
- `HilbertEdge.fixed_angle_iff`. Remark 3.3. For each fixed positive prefactor a decaying power bound at some fixed angle exists if and only if a exceeds the threshold.
- `HilbertEdge.FiniteSigns.all_minors`. Section 4.1. Equation (4.1) at every printed size with the prescribed least common multiples.
- `HilbertEdge.FiniteSigns.all_rows`. Section 4.1. All four pairs of norm and scaled-deficit enclosures as printed.

The OEIS comment points to the skew Hilbert matrix. The sequence title concerns a different matrix. The catalogue asks for a positive constant in the norm asymptotic. The spectral endpoint and norm formulations agree at every size R ≥ 2 and the constant is 2/pi. Size one is treated separately. The formal finite estimates use Mathlib bounds for pi and log two, independently of the constants in the two Python programs.

## Verification

The only allowed axioms are `Classical.choice`, `Quot.sound` and `propext`. The independent statement file imports no proof modules. Its 45 placeholders specify the questions. The solution supplies the proofs. The configuration, sources of the proofs and pinned dependencies are identical to those in the linked release.

From the repository root, with Git and elan installed, run the following commands. The final command uses Linux with bubblewrap and user namespaces enabled.

```sh
cd lean
lake exe cache get
lake build Challenge Solution
lake comparator --config comparator.json
```

For additional axiom reports and portable replay, use the [verification instructions](https://github.com/yxchen-leo/skew-hilbert-norm/blob/95021446818c2388efc2ca19e850b4bc31f53269/docs/reproducibility.md) in the source release. The [workflow](.github/workflows/palomar.yml) calls the full Palomar mechanical preflight.

## Authorship and use

Chen Yanxi is the author and maintainer. OpenAI Codex assisted extensively in research, proof development, writing and validation. [Contributions](https://github.com/yxchen-leo/skew-hilbert-norm/blob/95021446818c2388efc2ca19e850b4bc31f53269/docs/contributions.md) and [formalization.yaml](formalization.yaml) record the sources, earlier results and model attribution. Independent peer review is unconfirmed and priority is unknown.

The contents of this branch are distributed under [Apache-2.0](LICENSE). See [NOTICE](NOTICE) for attribution. The manuscript retains its separate copyright.
