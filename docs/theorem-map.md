# Theorem map

[Paper](../output/pdf/SkewHilbertNorm.pdf) · [Statement file](../lean/Challenge.lean) · [All public results](lean-index.md) · [Machine-readable map](../formalization.yaml)

Theorem 1.1 identifies the leading coefficient 2/π for the deficit of the Euclidean operator norm and of the largest imaginary part of an eigenvalue. For R ≥ 2 the latter is strictly positive. Lean also proves Proposition 1.2, Lemma 2.1, Proposition 2.2, both lemmas of Section 3 and all four assertions in the proposed Left to Solve reduction.

## From the catalogue to the original question

The title of [OEIS A076823](https://oeis.org/A076823) describes a positive Hankel matrix. Its comment refers the reader to [Matthews, page 1](http://www.numbertheory.org/PDFS/hilbert.pdf#page=1). That conjecture concerns the skew matrix with entries 1/(j−k) off the diagonal. Subtracting one from both matrix indices preserves every difference. The [Left to Solve statement](https://github.com/lefttosolve2/open-math-agents/blob/9355edad9bb8e73b85418d8e5b6e06df76b93b0e/statements/oeis-a076823.lean) uses the operator norm of this matrix on the complex Euclidean space and asks for a positive coefficient. [Preissmann and Lévêque, Section 2.1](https://msp.org/pjm/2013/265-1/pjm-v265-n1-p09-s.pdf#page=4) use this norm formulation.

The spectrum is imaginary. The upper endpoint is attained, has largest modulus, and equals i times the operator norm. Its imaginary part is positive for sizes at least two. The one by one matrix is zero, so the Lean predicate `edge` imposes no condition in that size. For any such sequence, [`HilbertEdge.edge_iff`](../lean/SkewHilbert/Endpoint.lean#L95) proves equivalence of the two asymptotics **at the same real coefficient**, by eventual equality. By [`HilbertEdge.coefficient`](../lean/SkewHilbert/Endpoint.lean#L107) that coefficient must be 2/π, even when the existential statement omits its sign. Thus [`SkewHilbertClaim.source_iff`](../lean/Solution.lean#L77) compares the existence statements and [`SkewHilbertClaim.unique_constant`](../lean/Solution.lean#L82) settles the sharper question.

The [single-file submission](https://github.com/lefttosolve2/open-math-agents/blob/53785218b04548b87dca1e6f45eeb51a63a82ee6/proofs/oeis-a076823.lean) to Left to Solve uses the original question type. [PR 293679](https://github.com/lefttosolve2/open-math-agents/pull/293679) tracks the review of that submission. The [source record](../verification/provenance.json) identifies the files, their digests and the four reduction steps. The present Lean 4.35 version can be checked independently.

## Independently stated results

The first column refers to the revised paper. Each link leads to a proof in a separate environment from the corresponding declaration in [Challenge.lean](../lean/Challenge.lean). The [comparison](../lean/comparator.json) includes the referenced definitions. In Section 3, the coefficient of the Fourier transform is tested at **every real** k ≥ 0. The functions f and d in `smooth` are continuous on the real line with d the derivative on (0,1). Continuous extensions of both functions from the unit interval suffice. In `phase_regular` and `phase_norm`, the parameter m represents exponent m+1.

| Statement | Declaration and proof |
| --- | --- |
| Theorem 1.1. Limit of R times the norm deficit divided by log R | [`SkewHilbertClaim.norm_limit`](../lean/Solution.lean#L23) |
| Theorem 1.1. The upper endpoint is attained and has imaginary part equal to the norm in every positive size | [`SkewHilbertClaim.spectral_edge`](../lean/Solution.lean#L30) |
| Theorem 1.1 for an arbitrary sequence of maximal imaginary parts in all positive sizes | [`SkewHilbertClaim.eigenvalue_limit`](../lean/Solution.lean#L36) |
| The positive-coefficient existence assertion in the Left to Solve statement | [`SkewHilbertClaim.catalogue_solution`](../lean/Solution.lean#L45) |
| Proposition 1.2. The one by one matrix has norm zero | [`SkewHilbertClaim.size_one`](../lean/Solution.lean#L48) |
| Theorem 1.1. The norm is the positive upper imaginary endpoint for R ≥ 2 | [`SkewHilbertClaim.positive_endpoint`](../lean/Solution.lean#L51) |
| Proposition 1.2. Every spectral value has real part zero | [`SkewHilbertClaim.imaginary`](../lean/Solution.lean#L54) |
| Proposition 1.2. The maximum eigenvalue modulus is the norm for R ≥ 1 | [`SkewHilbertClaim.largest_modulus`](../lean/Solution.lean#L57) |
| Theorem 1.1. Any upper endpoint as in Matthews equals the operator norm for R ≥ 2 | [`SkewHilbertClaim.endpoint_eq`](../lean/Solution.lean#L61) |
| Equivalence of the existence questions in the catalogue and in the eigenvalue formulation, even without a sign assumption on the latter coefficient | [`SkewHilbertClaim.source_iff`](../lean/Solution.lean#L65) |
| Theorem 1.1. For any such edge sequence, the asymptotic with coefficient c holds exactly when c = 2/π | [`SkewHilbertClaim.unique_constant`](../lean/Solution.lean#L70) |
| Proposition 1.2, (1.1). Attained minimum of the normalized first moment on the unit sphere | [`SkewHilbertClaim.minimum`](../lean/Solution.lean#L74) |
| Section 1.1. Integral of the squared modulus of the trigonometric polynomial | [`SkewHilbertClaim.parseval`](../lean/Solution.lean#L78) |
| Proposition 1.2. Fourier coefficient with frequency j − k, including the zero frequency | [`SkewHilbertClaim.entry`](../lean/Solution.lean#L82) |
| Proposition 1.2, (1.2). Exact complex quadratic form after multiplication by i | [`SkewHilbertClaim.quadratic`](../lean/Solution.lean#L87) |
| Proposition 1.2, (1.2). Integral with multiplier π − t in terms of the first moment | [`SkewHilbertClaim.first_moment`](../lean/Solution.lean#L92) |
| Equation (2.2). Pointwise cost at most √R times Rh | [`SkewHilbertClaim.smoothing`](../lean/Solution.lean#L96) |
| Equation (2.3). Square root bound for the backward average when the integration interval lies in [−π,0] | [`SkewHilbertClaim.backward`](../lean/Solution.lean#L100) |
| Lemma 2.1, (2.5). Rectangle estimate with the three side conditions | [`SkewHilbertClaim.rectangle`](../lean/Solution.lean#L106) |
| Proposition 2.2. Uniform estimate for all unit vectors with moment at most c log R / R, for each c strictly between 0 and 2/π | [`SkewHilbertClaim.evacuation`](../lean/Solution.lean#L117) |
| Lemma 3.1, (3.5). Squared norm of the increment of shifted samples | [`SkewHilbertClaim.increment_bound`](../lean/Solution.lean#L124) |
| Lemma 3.1, (3.5). Integral of the squared sample norm over shifts | [`SkewHilbertClaim.sample_energy`](../lean/Solution.lean#L129) |
| Lemma 3.1. Lower bound 2/π for the modulus of the coefficient in (3.6) | [`SkewHilbertClaim.factor_bound`](../lean/Solution.lean#L133) |
| Lemma 3.1, (3.6). Identity for the integral at the real frequency Rt | [`SkewHilbertClaim.sampling_identity`](../lean/Solution.lean#L137) |
| Lemma 3.1, (3.2) to (3.4). Norm error, mass on the second half and first moment | [`SkewHilbertClaim.sampling_lemma`](../lean/Solution.lean#L144) |
| Section 3.2, (3.7). Continuous wave and derivative with the derivative relation on the open interval | [`SkewHilbertClaim.phase_regular`](../lean/Solution.lean#L155) |
| Equation (3.8). Integral of the squared modulus of the wave | [`SkewHilbertClaim.phase_mass`](../lean/Solution.lean#L159) |
| Equation (3.8). Derivative bound for the logarithmic phase | [`SkewHilbertClaim.phase_norm`](../lean/Solution.lean#L163) |
| Section 3.2. Recursion for the integrals of powers of x(1−x) | [`SkewHilbertClaim.moment_recursion`](../lean/Solution.lean#L167) |
| Equation (3.8). The square root of the ratio of successive even moments tends to 4 | [`SkewHilbertClaim.mass_limit`](../lean/Solution.lean#L171) |
| Lemma 3.2, (3.9). Existence of the constant for each fixed angle strictly between zero and π | [`SkewHilbertClaim.fourier_decay`](../lean/Solution.lean#L175) |
| Proposition 1.2. Rayleigh criterion for the operator norm bound (H1) | [`SkewHilbertClaim.part1`](../lean/Solution.lean#L181) |
| Proposition 1.2. Integral expression for the real part of the Hermitian form (H2) | [`SkewHilbertClaim.part2`](../lean/Solution.lean#L187) |
| Section 2. Uniform estimate on both ends by reflection, implying (2.6) via H1 and H2 (H3) | [`SkewHilbertClaim.part3`](../lean/Solution.lean#L194) |
| Section 3.3. Existence of a normalized trial vector for each relative error and all large R (H4) | [`SkewHilbertClaim.part4`](../lean/Solution.lean#L202) |
| Remark 3.3. The derivative of the phase is A divided by the bump. | [`HilbertEdge.phase_speed`](../lean/SkewHilbert/HilbertConcentration.lean#L20) |
| Remark 3.3. For A positive the phase speed has its unique minimum 4A at one half. | [`HilbertEdge.speed_min`](../lean/SkewHilbert/HilbertConcentration.lean#L30) |
| Remark 3.3. Exact second moment about the midpoint of the normalized weight. | [`HilbertEdge.center_variance`](../lean/SkewHilbert/HilbertConcentration.lean#L48) |
| Remark 3.3. Quantitative tail bound by the variance divided by the square of the radius. | [`HilbertEdge.mass_away`](../lean/SkewHilbert/HilbertConcentration.lean#L63) |
| Remark 3.3. For every positive radius the normalized mass outside the central interval tends to zero. | [`HilbertEdge.concentration`](../lean/SkewHilbert/HilbertConcentration.lean#L98) |
| Lemma 3.2. The shifted Fourier integral with the exact constant chosen in the manuscript. | [`HilbertEdge.contour_constant`](../lean/SkewHilbert/HilbertAngle.lean#L86) |
| Remark 3.3. The displayed choice of contour constant tends to infinity as the angle tends to pi from below. | [`HilbertEdge.constant_limit`](../lean/SkewHilbert/HilbertAngle.lean#L57) |
| Remark 3.3. For each fixed positive prefactor a decaying power bound at some fixed angle exists if and only if a exceeds the threshold. | [`HilbertEdge.fixed_angle_iff`](../lean/SkewHilbert/HilbertAngle.lean#L114) |
| Section 4.1. Equation (4.1) at every printed size with the prescribed least common multiples. | [`HilbertEdge.FiniteSigns.all_minors`](../lean/SkewHilbert/SignMinors.lean#L65) |
| Section 4.1. All four pairs of norm and scaled-deficit enclosures as printed. | [`HilbertEdge.FiniteSigns.all_rows`](../lean/SkewHilbert/SignResults.lean#L97) |

## Scope of the evidence

The average of the squared distance from the midpoint under the normalized weight of degree j is 1/(4(2j+3)). This yields a bound outside every interval about the midpoint. For the contour bound the angle is fixed strictly between zero and pi. The explicit prefactor diverges as the angle tends to pi.

The finite estimates use no numerical assumptions from Python. The Gaussian integer calculation proves the signs of all leading minors at both endpoints. Positivity above the norm and a negative direction below it give strict inequalities. The programs for interval elimination and the alternative series calculations for pi and log two are external checks. Historical attributions and priority require reading the sources.

A [declaration index](lean-index.md) lists the additional 206 checks. The [reproduction guide](reproducibility.md) and [logs](../verification/README.md) describe each step of the verification.
