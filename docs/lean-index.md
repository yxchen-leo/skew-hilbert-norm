# Public Lean declarations

[Theorem map](theorem-map.md) · [Audit commands](../lean/Audit.lean) · [Proof entry point](../lean/Solution.lean)

The 35 comparisons appear first. The following 145 declarations are additional checks of axiom dependencies and kernel replay. The groups locate a proof step in the paper. Select a name to read its full Lean type, hypotheses and proof. The formal lower bound also uses reflection to treat the opposite endpoint.

## Solution

| Statement | Declaration and proof |
| --- | --- |
| Theorem 1.1. Limit of R times the norm deficit divided by log R | [`SkewHilbertClaim.norm_limit`](../lean/Solution.lean#L27) |
| Theorem 1.1. The upper endpoint is attained and has imaginary part equal to the norm in every positive size | [`SkewHilbertClaim.spectral_edge`](../lean/Solution.lean#L34) |
| Theorem 1.1 for an arbitrary sequence of maximal imaginary parts in all positive sizes | [`SkewHilbertClaim.eigenvalue_limit`](../lean/Solution.lean#L40) |
| The positive-coefficient existence assertion in the Left to Solve statement | [`SkewHilbertClaim.catalogue_solution`](../lean/Solution.lean#L57) |
| Proposition 1.2. The one by one matrix has norm zero | [`SkewHilbertClaim.size_one`](../lean/Solution.lean#L60) |
| Theorem 1.1. The norm is the positive upper imaginary endpoint for R ≥ 2 | [`SkewHilbertClaim.positive_endpoint`](../lean/Solution.lean#L63) |
| Proposition 1.2. Every spectral value has real part zero | [`SkewHilbertClaim.imaginary`](../lean/Solution.lean#L66) |
| Proposition 1.2. The maximum eigenvalue modulus is the norm for R ≥ 1 | [`SkewHilbertClaim.largest_modulus`](../lean/Solution.lean#L69) |
| Theorem 1.1. Any upper endpoint as in Matthews equals the operator norm for R ≥ 2 | [`SkewHilbertClaim.endpoint_eq`](../lean/Solution.lean#L73) |
| Equivalence of the existence questions in the catalogue and in the eigenvalue formulation, even without a sign assumption on the latter coefficient | [`SkewHilbertClaim.source_iff`](../lean/Solution.lean#L77) |
| Theorem 1.1. For any such edge sequence, the asymptotic with coefficient c holds exactly when c = 2/π | [`SkewHilbertClaim.unique_constant`](../lean/Solution.lean#L82) |
| Proposition 1.2, (1.1). Attained minimum of the normalized first moment on the unit sphere | [`SkewHilbertClaim.minimum`](../lean/Solution.lean#L94) |
| Section 1.1. Integral of the squared modulus of the trigonometric polynomial | [`SkewHilbertClaim.parseval`](../lean/Solution.lean#L98) |
| Proposition 1.2. Fourier coefficient with frequency j − k, including the zero frequency | [`SkewHilbertClaim.entry`](../lean/Solution.lean#L102) |
| Proposition 1.2, (1.2). Exact complex quadratic form after multiplication by i | [`SkewHilbertClaim.quadratic`](../lean/Solution.lean#L107) |
| Proposition 1.2, (1.2). Integral with multiplier π − t in terms of the first moment | [`SkewHilbertClaim.first_moment`](../lean/Solution.lean#L112) |
| Equation (2.2). Pointwise cost at most √R times Rh | [`SkewHilbertClaim.smoothing`](../lean/Solution.lean#L120) |
| Equation (2.3). Square root bound for the backward average when the integration interval lies in [−π,0] | [`SkewHilbertClaim.backward`](../lean/Solution.lean#L124) |
| Lemma 2.1, (2.5). Rectangle estimate with the three side conditions | [`SkewHilbertClaim.rectangle`](../lean/Solution.lean#L130) |
| Proposition 2.2. Uniform estimate for all unit vectors with moment at most c log R / R, for each c strictly between 0 and 2/π | [`SkewHilbertClaim.evacuation`](../lean/Solution.lean#L141) |
| Lemma 3.1, (3.5). Squared norm of the increment of shifted samples | [`SkewHilbertClaim.increment_bound`](../lean/Solution.lean#L156) |
| Lemma 3.1, (3.5). Integral of the squared sample norm over shifts | [`SkewHilbertClaim.sample_energy`](../lean/Solution.lean#L161) |
| Lemma 3.1. Lower bound 2/π for the modulus of the coefficient in (3.6) | [`SkewHilbertClaim.factor_bound`](../lean/Solution.lean#L165) |
| Lemma 3.1, (3.6). Identity for the integral at the real frequency Rt | [`SkewHilbertClaim.sampling_identity`](../lean/Solution.lean#L169) |
| Lemma 3.1, (3.2) to (3.4). Norm error, mass on the second half and first moment | [`SkewHilbertClaim.sampling_lemma`](../lean/Solution.lean#L176) |
| Section 3.2, (3.7). Continuous wave and derivative with the derivative relation on the open interval | [`SkewHilbertClaim.phase_regular`](../lean/Solution.lean#L195) |
| Equation (3.8). Integral of the squared modulus of the wave | [`SkewHilbertClaim.phase_mass`](../lean/Solution.lean#L199) |
| Equation (3.8). Derivative bound for the logarithmic phase | [`SkewHilbertClaim.phase_norm`](../lean/Solution.lean#L203) |
| Section 3.2. Recursion for the integrals of powers of x(1−x) | [`SkewHilbertClaim.moment_recursion`](../lean/Solution.lean#L207) |
| Equation (3.8). The square root of the ratio of successive even moments tends to 4 | [`SkewHilbertClaim.mass_limit`](../lean/Solution.lean#L211) |
| Lemma 3.2, (3.9). Existence of the constant for each fixed angle strictly between zero and π | [`SkewHilbertClaim.fourier_decay`](../lean/Solution.lean#L215) |
| Proposition 1.2. Rayleigh criterion for the operator norm bound (H1) | [`SkewHilbertClaim.part1`](../lean/Solution.lean#L221) |
| Proposition 1.2. Integral expression for the real part of the Hermitian form (H2) | [`SkewHilbertClaim.part2`](../lean/Solution.lean#L227) |
| Section 2. Uniform estimate on both ends by reflection, implying (2.6) via H1 and H2 (H3) | [`SkewHilbertClaim.part3`](../lean/Solution.lean#L234) |
| Section 3.3. Existence of a normalized trial vector for each relative error and all large R (H4) | [`SkewHilbertClaim.part4`](../lean/Solution.lean#L242) |

## SkewHilbert.Endpoint

| Proof step | Lean declarations |
| --- | --- |
| Proposition 1.2, extremizing vector and exact minimum | [`eigenvector`](../lean/SkewHilbert/Endpoint.lean#L18) · [`moment_min`](../lean/SkewHilbert/Endpoint.lean#L28) |
| Theorem 1.1, positivity, size one and eigenvalue moduli | [`strict_endpoint`](../lean/SkewHilbert/Endpoint.lean#L52) · [`size_one`](../lean/SkewHilbert/Endpoint.lean#L61) · [`highest`](../lean/SkewHilbert/Endpoint.lean#L65) · [`furthest`](../lean/SkewHilbert/Endpoint.lean#L70) |
| Theorem 1.1, comparison with Matthews and uniqueness | [`norm_edge`](../lean/SkewHilbert/Endpoint.lean#L86) · [`edge_eq`](../lean/SkewHilbert/Endpoint.lean#L89) · [`edge_iff`](../lean/SkewHilbert/Endpoint.lean#L95) · [`sharp_edge`](../lean/SkewHilbert/Endpoint.lean#L102) · [`coefficient`](../lean/SkewHilbert/Endpoint.lean#L107) · [`catalogue_iff`](../lean/SkewHilbert/Endpoint.lean#L121) · [`sharp_iff`](../lean/SkewHilbert/Endpoint.lean#L129) |

## SkewHilbert.Grid

| Proof step | Lean declarations |
| --- | --- |
| Lemma 3.1, partition and change of variables | [`partition`](../lean/SkewHilbert/Grid.lean#L23) · [`sum_cell`](../lean/SkewHilbert/Grid.lean#L32) · [`cgrid`](../lean/SkewHilbert/Grid.lean#L43) · [`grid_energy`](../lean/SkewHilbert/Grid.lean#L59) |
| Lemma 3.1, increments and sample norms | [`energy_nn`](../lean/SkewHilbert/Grid.lean#L64) · [`increment`](../lean/SkewHilbert/Grid.lean#L67) · [`all_increments`](../lean/SkewHilbert/Grid.lean#L81) · [`grid_accuracy`](../lean/SkewHilbert/Grid.lean#L96) · [`energy_pos_of_samples`](../lean/SkewHilbert/Grid.lean#L132) |
| Lemma 3.1, chord estimates and discrete difference | [`chord_eq`](../lean/SkewHilbert/Grid.lean#L148) · [`chord_lower`](../lean/SkewHilbert/Grid.lean#L156) · [`chord_side`](../lean/SkewHilbert/Grid.lean#L161) · [`Psub`](../lean/SkewHilbert/Grid.lean#L173) · [`Pdiff`](../lean/SkewHilbert/Grid.lean#L176) |
| Lemma 3.1, normalized moment | [`loss_est`](../lean/SkewHilbert/Grid.lean#L198) |
| Lemma 3.1, sampling identity and remainder | [`factor_sharp`](../lean/SkewHilbert/Grid.lean#L240) · [`factor_lower`](../lean/SkewHilbert/Grid.lean#L257) · [`cerr`](../lean/SkewHilbert/Grid.lean#L260) · [`residue_bound`](../lean/SkewHilbert/Grid.lean#L265) · [`sampling`](../lean/SkewHilbert/Grid.lean#L275) · [`bound_err`](../lean/SkewHilbert/Grid.lean#L302) |
| Lemma 3.1, second half of the period and conclusion | [`tail_cts`](../lean/SkewHilbert/Grid.lean#L326) · [`tail_int`](../lean/SkewHilbert/Grid.lean#L335) · [`sampled_neg`](../lean/SkewHilbert/Grid.lean#L350) · [`sampling_lemma`](../lean/SkewHilbert/Grid.lean#L381) |

## SkewHilbert.LeadingConstant

| Proof step | Lean declarations |
| --- | --- |
| Theorem 1.1, ratio and scaled limits | [`ratio_one`](../lean/SkewHilbert/LeadingConstant.lean#L23) · [`exact_equivalence`](../lean/SkewHilbert/LeadingConstant.lean#L60) · [`leading_constant`](../lean/SkewHilbert/LeadingConstant.lean#L65) |

## SkewHilbert.LogPhase

| Proof step | Lean declarations |
| --- | --- |
| Section 3.2, amplitude and derivative | [`bump_nn`](../lean/SkewHilbert/LogPhase.lean#L24) · [`bump_le`](../lean/SkewHilbert/LogPhase.lean#L26) · [`cbump`](../lean/SkewHilbert/LogPhase.lean#L29) · [`wave_norm`](../lean/SkewHilbert/LogPhase.lean#L30) · [`wave0`](../lean/SkewHilbert/LogPhase.lean#L32) · [`wave1`](../lean/SkewHilbert/LogPhase.lean#L34) · [`cwave`](../lean/SkewHilbert/LogPhase.lean#L37) · [`bumpDer`](../lean/SkewHilbert/LogPhase.lean#L51) · [`waveDer`](../lean/SkewHilbert/LogPhase.lean#L55) |
| Lemma 3.2, deformation and derivatives | [`cturn`](../lean/SkewHilbert/LogPhase.lean#L77) · [`turn_norm`](../lean/SkewHilbert/LogPhase.lean#L78) · [`turn0`](../lean/SkewHilbert/LogPhase.lean#L79) · [`turn_im`](../lean/SkewHilbert/LogPhase.lean#L80) · [`Dne`](../lean/SkewHilbert/LogPhase.lean#L82) · [`arc_id`](../lean/SkewHilbert/LogPhase.lean#L91) · [`dturn`](../lean/SkewHilbert/LogPhase.lean#L99) · [`dax`](../lean/SkewHilbert/LogPhase.lean#L103) · [`day`](../lean/SkewHilbert/LogPhase.lean#L111) · [`djx`](../lean/SkewHilbert/LogPhase.lean#L121) · [`djy`](../lean/SkewHilbert/LogPhase.lean#L135) |
| Lemma 3.2, differentiated integrands and integration | [`derivY`](../lean/SkewHilbert/LogPhase.lean#L157) · [`derivX`](../lean/SkewHilbert/LogPhase.lean#L187) · [`cint`](../lean/SkewHilbert/LogPhase.lean#L217) · [`crate`](../lean/SkewHilbert/LogPhase.lean#L233) · [`sliceX`](../lean/SkewHilbert/LogPhase.lean#L246) · [`sliceY`](../lean/SkewHilbert/LogPhase.lean#L250) · [`intIcc`](../lean/SkewHilbert/LogPhase.lean#L255) |
| Lemma 3.2, equality of integrals and decay | [`shift_eq`](../lean/SkewHilbert/LogPhase.lean#L258) · [`arc_height`](../lean/SkewHilbert/LogPhase.lean#L292) · [`arc_decay`](../lean/SkewHilbert/LogPhase.lean#L313) · [`negFourier`](../lean/SkewHilbert/LogPhase.lean#L329) |

## SkewHilbert.LowerBound

| Proof step | Lean declarations |
| --- | --- |
| Section 2.1, frequencies, growth and smoothing | [`whole_diff`](../lean/SkewHilbert/LowerBound.lean#L24) · [`ell1`](../lean/SkewHilbert/LowerBound.lean#L28) · [`mult_le`](../lean/SkewHilbert/LowerBound.lean#L34) · [`mult_close`](../lean/SkewHilbert/LowerBound.lean#L41) · [`whole_growth`](../lean/SkewHilbert/LowerBound.lean#L60) · [`whole_eq`](../lean/SkewHilbert/LowerBound.lean#L77) · [`whole_close`](../lean/SkewHilbert/LowerBound.lean#L89) · [`whole_mean`](../lean/SkewHilbert/LowerBound.lean#L105) |
| Section 2.1, backward averages | [`tail_mass`](../lean/SkewHilbert/LowerBound.lean#L124) · [`sharp_left`](../lean/SkewHilbert/LowerBound.lean#L137) · [`whole_left`](../lean/SkewHilbert/LowerBound.lean#L157) |
| Lemma 2.1, boundary values and maximum modulus | [`sinRe`](../lean/SkewHilbert/LowerBound.lean#L196) · [`slitIm`](../lean/SkewHilbert/LowerBound.lean#L204) · [`slitEnd`](../lean/SkewHilbert/LowerBound.lean#L212) · [`slitBound`](../lean/SkewHilbert/LowerBound.lean#L219) · [`barrierRe`](../lean/SkewHilbert/LowerBound.lean#L231) · [`peak`](../lean/SkewHilbert/LowerBound.lean#L237) |
| Proposition 2.2, fixed parameters and uniform bound | [`peak_params`](../lean/SkewHilbert/LowerBound.lean#L285) · [`Ltop`](../lean/SkewHilbert/LowerBound.lean#L322) · [`Lsmall`](../lean/SkewHilbert/LowerBound.lean#L325) · [`Ldiv`](../lean/SkewHilbert/LowerBound.lean#L334) · [`peak_scale`](../lean/SkewHilbert/LowerBound.lean#L339) · [`peak_uniform`](../lean/SkewHilbert/LowerBound.lean#L353) |
| Section 2, uniform loss and rescaling | [`loss_floor`](../lean/SkewHilbert/LowerBound.lean#L404) · [`eventually_scaled`](../lean/SkewHilbert/LowerBound.lean#L423) |
| Lemma 2.1, Proposition 2.2 and the uniform estimate | [`rectangle`](../lean/SkewHilbert/LowerBound.lean#L432) · [`evacuation`](../lean/SkewHilbert/LowerBound.lean#L451) · [`step3`](../lean/SkewHilbert/LowerBound.lean#L477) |

## SkewHilbert.Moments

| Proof step | Lean declarations |
| --- | --- |
| Proposition 1.2, integrability and Parseval | [`cP`](../lean/SkewHilbert/Moments.lean#L26) · [`cdens`](../lean/SkewHilbert/Moments.lean#L27) · [`dens_nn`](../lean/SkewHilbert/Moments.lean#L28) · [`dens_int`](../lean/SkewHilbert/Moments.lean#L29) · [`loss_int`](../lean/SkewHilbert/Moments.lean#L31) · [`parseval`](../lean/SkewHilbert/Moments.lean#L59) |
| Sections 1 and 2, first moment and reflection | [`gain_eq`](../lean/SkewHilbert/Moments.lean#L91) · [`periodic`](../lean/SkewHilbert/Moments.lean#L98) · [`dens_shift`](../lean/SkewHilbert/Moments.lean#L108) · [`flipped_integral`](../lean/SkewHilbert/Moments.lean#L111) · [`flip_vec`](../lean/SkewHilbert/Moments.lean#L118) · [`unit_gain`](../lean/SkewHilbert/Moments.lean#L140) · [`gain_bound`](../lean/SkewHilbert/Moments.lean#L157) |
| Sections 2 and 3, integral comparisons | [`cauchyInt`](../lean/SkewHilbert/Moments.lean#L173) · [`swapBox`](../lean/SkewHilbert/Moments.lean#L191) |

## SkewHilbert.Reduction

| Proof step | Lean declarations |
| --- | --- |
| Theorem 1.1 from H1 through H4 | [`finish`](../lean/SkewHilbert/Reduction.lean#L45) |
| Proposition 1.2, Rayleigh bound and Fourier calculation | [`step1`](../lean/SkewHilbert/Reduction.lean#L82) · [`matrix_entry`](../lean/SkewHilbert/Reduction.lean#L121) · [`quadratic_integral`](../lean/SkewHilbert/Reduction.lean#L161) · [`step2`](../lean/SkewHilbert/Reduction.lean#L200) |

## SkewHilbert.Sampling

| Proof step | Lean declarations |
| --- | --- |
| Section 3.2, moments of x(1−x) | [`mass_step`](../lean/SkewHilbert/Sampling.lean#L22) · [`mass_pos`](../lean/SkewHilbert/Sampling.lean#L40) · [`mass_ratio`](../lean/SkewHilbert/Sampling.lean#L47) · [`mass_limit`](../lean/SkewHilbert/Sampling.lean#L53) · [`mass_slope`](../lean/SkewHilbert/Sampling.lean#L70) |
| Section 3.2, logarithmic phase and derivative | [`phase_bound`](../lean/SkewHilbert/Sampling.lean#L81) · [`phase_cont`](../lean/SkewHilbert/Sampling.lean#L97) · [`phase_c1`](../lean/SkewHilbert/Sampling.lean#L101) · [`phase_mass`](../lean/SkewHilbert/Sampling.lean#L105) · [`phase_energy`](../lean/SkewHilbert/Sampling.lean#L109) · [`phase_norm`](../lean/SkewHilbert/Sampling.lean#L115) |
| Section 3.3, sample norms | [`cell_energy`](../lean/SkewHilbert/Sampling.lean#L121) · [`diff_bound`](../lean/SkewHilbert/Sampling.lean#L135) · [`grid_mass`](../lean/SkewHilbert/Sampling.lean#L141) · [`grid_lower`](../lean/SkewHilbert/Sampling.lean#L153) |
| Section 3.3, trial parameters and limits | [`trial_params`](../lean/SkewHilbert/Sampling.lean#L162) · [`vanish`](../lean/SkewHilbert/Sampling.lean#L182) · [`Ldiv2`](../lean/SkewHilbert/Sampling.lean#L193) · [`trial_limits`](../lean/SkewHilbert/Sampling.lean#L198) |
| Section 3.3, trial vector and conclusion | [`assemble`](../lean/SkewHilbert/Sampling.lean#L238) · [`step4`](../lean/SkewHilbert/Sampling.lean#L275) |
| Existential statement for the operator norm | [`solution`](../lean/SkewHilbert/Sampling.lean#L307) |

## SkewHilbert.SpectralEdge

| Proof step | Lean declarations |
| --- | --- |
| Theorem 1.1, spectrum and the scaled deficit of the upper endpoint | [`imaginary`](../lean/SkewHilbert/SpectralEdge.lean#L77) · [`top_eigenvalue`](../lean/SkewHilbert/SpectralEdge.lean#L91) · [`eigenvalue_limit`](../lean/SkewHilbert/SpectralEdge.lean#L128) |

The nine private helper proofs below are checked inside their modules and replayed when used. They have no separate public targets.

[`HilbertEdge.arithY`](../lean/SkewHilbert/LogPhase.lean#L150) · [`HilbertEdge.waveScaled`](../lean/SkewHilbert/LogPhase.lean#L170) · [`HilbertEdge.arithX`](../lean/SkewHilbert/LogPhase.lean#L177) · [`HilbertEdge.boxmax`](../lean/SkewHilbert/LowerBound.lean#L167) · [`HilbertEdge.orth`](../lean/SkewHilbert/Moments.lean#L35) · [`HilbertEdge.eigen_iff`](../lean/SkewHilbert/SpectralEdge.lean#L29) · [`HilbertEdge.sp`](../lean/SkewHilbert/SpectralEdge.lean#L40) · [`HilbertEdge.herm`](../lean/SkewHilbert/SpectralEdge.lean#L44) · [`HilbertEdge.reflect`](../lean/SkewHilbert/SpectralEdge.lean#L58)
