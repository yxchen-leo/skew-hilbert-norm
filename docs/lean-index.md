# Public Lean declarations

[Theorem map](theorem-map.md) · [Audit](../lean/audit.json) · [Proof entry point](../lean/Solution.lean)

## Independently stated results

The 45 declarations in this table have separate specifications in [Challenge](../lean/Challenge.lean). Each link gives the source of the proof.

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

## Supporting results

The other 206 declarations have axiom reports and kernel checks. The independent comparison covers the first table.

| Statement | Declaration and proof |
| --- | --- |
| Proposition 1.2, extremizing vector and exact minimum. eigenvector | [`HilbertEdge.eigenvector`](../lean/SkewHilbert/Endpoint.lean#L18) |
| Proposition 1.2, extremizing vector and exact minimum. moment_min | [`HilbertEdge.moment_min`](../lean/SkewHilbert/Endpoint.lean#L28) |
| Theorem 1.1, positivity, size one and eigenvalue moduli. strict_endpoint | [`HilbertEdge.strict_endpoint`](../lean/SkewHilbert/Endpoint.lean#L52) |
| Proposition 1.2. The one by one matrix has norm zero | [`HilbertEdge.size_one`](../lean/SkewHilbert/Endpoint.lean#L61) |
| Theorem 1.1, positivity, size one and eigenvalue moduli. highest | [`HilbertEdge.highest`](../lean/SkewHilbert/Endpoint.lean#L65) |
| Theorem 1.1, positivity, size one and eigenvalue moduli. furthest | [`HilbertEdge.furthest`](../lean/SkewHilbert/Endpoint.lean#L70) |
| Theorem 1.1, comparison with Matthews and uniqueness. norm_edge | [`HilbertEdge.norm_edge`](../lean/SkewHilbert/Endpoint.lean#L86) |
| Theorem 1.1, comparison with Matthews and uniqueness. edge_eq | [`HilbertEdge.edge_eq`](../lean/SkewHilbert/Endpoint.lean#L89) |
| Theorem 1.1, comparison with Matthews and uniqueness. edge_iff | [`HilbertEdge.edge_iff`](../lean/SkewHilbert/Endpoint.lean#L95) |
| Theorem 1.1, comparison with Matthews and uniqueness. sharp_edge | [`HilbertEdge.sharp_edge`](../lean/SkewHilbert/Endpoint.lean#L102) |
| Theorem 1.1. Any real coefficient satisfying the norm asymptotic equals 2/π | [`HilbertEdge.coefficient`](../lean/SkewHilbert/Endpoint.lean#L107) |
| Theorem 1.1, comparison with Matthews and uniqueness. catalogue_iff | [`HilbertEdge.catalogue_iff`](../lean/SkewHilbert/Endpoint.lean#L121) |
| Theorem 1.1, comparison with Matthews and uniqueness. sharp_iff | [`HilbertEdge.sharp_iff`](../lean/SkewHilbert/Endpoint.lean#L129) |
| Lemma 3.1, partition and change of variables. partition | [`HilbertEdge.partition`](../lean/SkewHilbert/Grid.lean#L23) |
| Lemma 3.1, partition and change of variables. sum_cell | [`HilbertEdge.sum_cell`](../lean/SkewHilbert/Grid.lean#L32) |
| Lemma 3.1, partition and change of variables. cgrid | [`HilbertEdge.cgrid`](../lean/SkewHilbert/Grid.lean#L43) |
| Lemma 3.1, partition and change of variables. grid_energy | [`HilbertEdge.grid_energy`](../lean/SkewHilbert/Grid.lean#L59) |
| Lemma 3.1, increments and sample norms. energy_nn | [`HilbertEdge.energy_nn`](../lean/SkewHilbert/Grid.lean#L64) |
| Lemma 3.1, increments and sample norms. increment | [`HilbertEdge.increment`](../lean/SkewHilbert/Grid.lean#L67) |
| Lemma 3.1, increments and sample norms. all_increments | [`HilbertEdge.all_increments`](../lean/SkewHilbert/Grid.lean#L81) |
| Lemma 3.1, increments and sample norms. grid_accuracy | [`HilbertEdge.grid_accuracy`](../lean/SkewHilbert/Grid.lean#L96) |
| Lemma 3.1, increments and sample norms. energy_pos_of_samples | [`HilbertEdge.energy_pos_of_samples`](../lean/SkewHilbert/Grid.lean#L132) |
| Lemma 3.1, chord estimates and discrete difference. chord_eq | [`HilbertEdge.chord_eq`](../lean/SkewHilbert/Grid.lean#L148) |
| Lemma 3.1, chord estimates and discrete difference. chord_lower | [`HilbertEdge.chord_lower`](../lean/SkewHilbert/Grid.lean#L156) |
| Lemma 3.1, chord estimates and discrete difference. chord_side | [`HilbertEdge.chord_side`](../lean/SkewHilbert/Grid.lean#L161) |
| Lemma 3.1, chord estimates and discrete difference. Psub | [`HilbertEdge.Psub`](../lean/SkewHilbert/Grid.lean#L173) |
| Lemma 3.1, chord estimates and discrete difference. Pdiff | [`HilbertEdge.Pdiff`](../lean/SkewHilbert/Grid.lean#L176) |
| Lemma 3.1, normalized moment. loss_est | [`HilbertEdge.loss_est`](../lean/SkewHilbert/Grid.lean#L198) |
| Lemma 3.1, sampling identity and remainder. factor_sharp | [`HilbertEdge.factor_sharp`](../lean/SkewHilbert/Grid.lean#L240) |
| Lemma 3.1, sampling identity and remainder. factor_lower | [`HilbertEdge.factor_lower`](../lean/SkewHilbert/Grid.lean#L257) |
| Lemma 3.1, sampling identity and remainder. cerr | [`HilbertEdge.cerr`](../lean/SkewHilbert/Grid.lean#L260) |
| Lemma 3.1, sampling identity and remainder. residue_bound | [`HilbertEdge.residue_bound`](../lean/SkewHilbert/Grid.lean#L265) |
| Lemma 3.1, sampling identity and remainder. sampling | [`HilbertEdge.sampling`](../lean/SkewHilbert/Grid.lean#L275) |
| Lemma 3.1, sampling identity and remainder. bound_err | [`HilbertEdge.bound_err`](../lean/SkewHilbert/Grid.lean#L302) |
| Lemma 3.1, second half of the period and conclusion. tail_cts | [`HilbertEdge.tail_cts`](../lean/SkewHilbert/Grid.lean#L326) |
| Lemma 3.1, second half of the period and conclusion. tail_int | [`HilbertEdge.tail_int`](../lean/SkewHilbert/Grid.lean#L335) |
| Lemma 3.1, second half of the period and conclusion. sampled_neg | [`HilbertEdge.sampled_neg`](../lean/SkewHilbert/Grid.lean#L350) |
| Lemma 3.1, (3.2) to (3.4). Norm error, mass on the second half and first moment | [`HilbertEdge.sampling_lemma`](../lean/SkewHilbert/Grid.lean#L381) |
| Theorem 1.1, ratio and scaled limits. ratio_one | [`HilbertEdge.ratio_one`](../lean/SkewHilbert/LeadingConstant.lean#L23) |
| Theorem 1.1, ratio and scaled limits. exact_equivalence | [`HilbertEdge.exact_equivalence`](../lean/SkewHilbert/LeadingConstant.lean#L60) |
| Theorem 1.1, ratio and scaled limits. leading_constant | [`HilbertEdge.leading_constant`](../lean/SkewHilbert/LeadingConstant.lean#L65) |
| Section 3.2, amplitude and derivative. bump_nn | [`HilbertEdge.bump_nn`](../lean/SkewHilbert/LogPhase.lean#L23) |
| Section 3.2, amplitude and derivative. bump_le | [`HilbertEdge.bump_le`](../lean/SkewHilbert/LogPhase.lean#L25) |
| Section 3.2, amplitude and derivative. cbump | [`HilbertEdge.cbump`](../lean/SkewHilbert/LogPhase.lean#L28) |
| Section 3.2, amplitude and derivative. wave_norm | [`HilbertEdge.wave_norm`](../lean/SkewHilbert/LogPhase.lean#L29) |
| Section 3.2, amplitude and derivative. wave0 | [`HilbertEdge.wave0`](../lean/SkewHilbert/LogPhase.lean#L31) |
| Section 3.2, amplitude and derivative. wave1 | [`HilbertEdge.wave1`](../lean/SkewHilbert/LogPhase.lean#L33) |
| Section 3.2, amplitude and derivative. cwave | [`HilbertEdge.cwave`](../lean/SkewHilbert/LogPhase.lean#L36) |
| Section 3.2, amplitude and derivative. bumpDer | [`HilbertEdge.bumpDer`](../lean/SkewHilbert/LogPhase.lean#L50) |
| Section 3.2, amplitude and derivative. waveDer | [`HilbertEdge.waveDer`](../lean/SkewHilbert/LogPhase.lean#L54) |
| Lemma 3.2, deformation and derivatives. cturn | [`HilbertEdge.cturn`](../lean/SkewHilbert/LogPhase.lean#L76) |
| Lemma 3.2, deformation and derivatives. turn_norm | [`HilbertEdge.turn_norm`](../lean/SkewHilbert/LogPhase.lean#L77) |
| Lemma 3.2, deformation and derivatives. turn0 | [`HilbertEdge.turn0`](../lean/SkewHilbert/LogPhase.lean#L78) |
| Lemma 3.2, deformation and derivatives. turn_im | [`HilbertEdge.turn_im`](../lean/SkewHilbert/LogPhase.lean#L79) |
| Lemma 3.2, deformation and derivatives. Dne | [`HilbertEdge.Dne`](../lean/SkewHilbert/LogPhase.lean#L81) |
| Lemma 3.2, deformation and derivatives. arc_id | [`HilbertEdge.arc_id`](../lean/SkewHilbert/LogPhase.lean#L90) |
| Lemma 3.2, deformation and derivatives. dturn | [`HilbertEdge.dturn`](../lean/SkewHilbert/LogPhase.lean#L98) |
| Lemma 3.2, deformation and derivatives. dax | [`HilbertEdge.dax`](../lean/SkewHilbert/LogPhase.lean#L102) |
| Lemma 3.2, deformation and derivatives. day | [`HilbertEdge.day`](../lean/SkewHilbert/LogPhase.lean#L110) |
| Lemma 3.2, deformation and derivatives. djx | [`HilbertEdge.djx`](../lean/SkewHilbert/LogPhase.lean#L120) |
| Lemma 3.2, deformation and derivatives. djy | [`HilbertEdge.djy`](../lean/SkewHilbert/LogPhase.lean#L134) |
| Lemma 3.2, differentiated integrands and integration. derivY | [`HilbertEdge.derivY`](../lean/SkewHilbert/LogPhase.lean#L156) |
| Lemma 3.2, differentiated integrands and integration. derivX | [`HilbertEdge.derivX`](../lean/SkewHilbert/LogPhase.lean#L186) |
| Lemma 3.2, differentiated integrands and integration. cint | [`HilbertEdge.cint`](../lean/SkewHilbert/LogPhase.lean#L216) |
| Lemma 3.2, differentiated integrands and integration. crate | [`HilbertEdge.crate`](../lean/SkewHilbert/LogPhase.lean#L232) |
| Lemma 3.2, differentiated integrands and integration. sliceX | [`HilbertEdge.sliceX`](../lean/SkewHilbert/LogPhase.lean#L245) |
| Lemma 3.2, differentiated integrands and integration. sliceY | [`HilbertEdge.sliceY`](../lean/SkewHilbert/LogPhase.lean#L249) |
| Lemma 3.2, differentiated integrands and integration. intIcc | [`HilbertEdge.intIcc`](../lean/SkewHilbert/LogPhase.lean#L254) |
| Lemma 3.2, equality of integrals and decay. shift_eq | [`HilbertEdge.shift_eq`](../lean/SkewHilbert/LogPhase.lean#L257) |
| Lemma 3.2, equality of integrals and decay. arc_height | [`HilbertEdge.arc_height`](../lean/SkewHilbert/LogPhase.lean#L291) |
| Lemma 3.2, equality of integrals and decay. arc_decay | [`HilbertEdge.arc_decay`](../lean/SkewHilbert/LogPhase.lean#L312) |
| Lemma 3.2, equality of integrals and decay. negFourier | [`HilbertEdge.negFourier`](../lean/SkewHilbert/LogPhase.lean#L328) |
| Section 2.1, frequencies, growth and smoothing. whole_diff | [`HilbertEdge.whole_diff`](../lean/SkewHilbert/LowerBound.lean#L24) |
| Section 2.1, frequencies, growth and smoothing. ell1 | [`HilbertEdge.ell1`](../lean/SkewHilbert/LowerBound.lean#L28) |
| Section 2.1, frequencies, growth and smoothing. mult_le | [`HilbertEdge.mult_le`](../lean/SkewHilbert/LowerBound.lean#L34) |
| Section 2.1, frequencies, growth and smoothing. mult_close | [`HilbertEdge.mult_close`](../lean/SkewHilbert/LowerBound.lean#L41) |
| Section 2.1, frequencies, growth and smoothing. whole_growth | [`HilbertEdge.whole_growth`](../lean/SkewHilbert/LowerBound.lean#L60) |
| Section 2.1, frequencies, growth and smoothing. whole_eq | [`HilbertEdge.whole_eq`](../lean/SkewHilbert/LowerBound.lean#L77) |
| Section 2.1, frequencies, growth and smoothing. whole_close | [`HilbertEdge.whole_close`](../lean/SkewHilbert/LowerBound.lean#L89) |
| Section 2.1, frequencies, growth and smoothing. whole_mean | [`HilbertEdge.whole_mean`](../lean/SkewHilbert/LowerBound.lean#L105) |
| Section 2.1, backward averages. tail_mass | [`HilbertEdge.tail_mass`](../lean/SkewHilbert/LowerBound.lean#L124) |
| Section 2.1, backward averages. sharp_left | [`HilbertEdge.sharp_left`](../lean/SkewHilbert/LowerBound.lean#L137) |
| Section 2.1, backward averages. whole_left | [`HilbertEdge.whole_left`](../lean/SkewHilbert/LowerBound.lean#L157) |
| Lemma 2.1, boundary values and maximum modulus. sinRe | [`HilbertEdge.sinRe`](../lean/SkewHilbert/LowerBound.lean#L196) |
| Lemma 2.1, boundary values and maximum modulus. slitIm | [`HilbertEdge.slitIm`](../lean/SkewHilbert/LowerBound.lean#L204) |
| Lemma 2.1, boundary values and maximum modulus. slitEnd | [`HilbertEdge.slitEnd`](../lean/SkewHilbert/LowerBound.lean#L212) |
| Lemma 2.1, boundary values and maximum modulus. slitBound | [`HilbertEdge.slitBound`](../lean/SkewHilbert/LowerBound.lean#L219) |
| Lemma 2.1, boundary values and maximum modulus. barrierRe | [`HilbertEdge.barrierRe`](../lean/SkewHilbert/LowerBound.lean#L231) |
| Lemma 2.1, boundary values and maximum modulus. peak | [`HilbertEdge.peak`](../lean/SkewHilbert/LowerBound.lean#L237) |
| Proposition 2.2, fixed parameters and uniform bound. peak_params | [`HilbertEdge.peak_params`](../lean/SkewHilbert/LowerBound.lean#L285) |
| Proposition 2.2, fixed parameters and uniform bound. Ltop | [`HilbertEdge.Ltop`](../lean/SkewHilbert/LowerBound.lean#L322) |
| Proposition 2.2, fixed parameters and uniform bound. Lsmall | [`HilbertEdge.Lsmall`](../lean/SkewHilbert/LowerBound.lean#L325) |
| Proposition 2.2, fixed parameters and uniform bound. Ldiv | [`HilbertEdge.Ldiv`](../lean/SkewHilbert/LowerBound.lean#L334) |
| Proposition 2.2, fixed parameters and uniform bound. peak_scale | [`HilbertEdge.peak_scale`](../lean/SkewHilbert/LowerBound.lean#L339) |
| Proposition 2.2, fixed parameters and uniform bound. peak_uniform | [`HilbertEdge.peak_uniform`](../lean/SkewHilbert/LowerBound.lean#L353) |
| Section 2, uniform loss and rescaling. loss_floor | [`HilbertEdge.loss_floor`](../lean/SkewHilbert/LowerBound.lean#L404) |
| Section 2, uniform loss and rescaling. eventually_scaled | [`HilbertEdge.eventually_scaled`](../lean/SkewHilbert/LowerBound.lean#L423) |
| Lemma 2.1, (2.5). Rectangle estimate with the three side conditions | [`HilbertEdge.rectangle`](../lean/SkewHilbert/LowerBound.lean#L432) |
| Proposition 2.2. Uniform estimate for all unit vectors with moment at most c log R / R, for each c strictly between 0 and 2/π | [`HilbertEdge.evacuation`](../lean/SkewHilbert/LowerBound.lean#L451) |
| Lemma 2.1, Proposition 2.2 and the uniform estimate. step3 | [`HilbertEdge.step3`](../lean/SkewHilbert/LowerBound.lean#L477) |
| Proposition 1.2, integrability and Parseval. cP | [`HilbertEdge.cP`](../lean/SkewHilbert/Moments.lean#L26) |
| Proposition 1.2, integrability and Parseval. cdens | [`HilbertEdge.cdens`](../lean/SkewHilbert/Moments.lean#L27) |
| Proposition 1.2, integrability and Parseval. dens_nn | [`HilbertEdge.dens_nn`](../lean/SkewHilbert/Moments.lean#L28) |
| Proposition 1.2, integrability and Parseval. dens_int | [`HilbertEdge.dens_int`](../lean/SkewHilbert/Moments.lean#L29) |
| Proposition 1.2, integrability and Parseval. loss_int | [`HilbertEdge.loss_int`](../lean/SkewHilbert/Moments.lean#L31) |
| Section 1.1. Integral of the squared modulus of the trigonometric polynomial | [`HilbertEdge.parseval`](../lean/SkewHilbert/Moments.lean#L59) |
| Sections 1 and 2, first moment and reflection. gain_eq | [`HilbertEdge.gain_eq`](../lean/SkewHilbert/Moments.lean#L91) |
| Sections 1 and 2, first moment and reflection. periodic | [`HilbertEdge.periodic`](../lean/SkewHilbert/Moments.lean#L98) |
| Sections 1 and 2, first moment and reflection. dens_shift | [`HilbertEdge.dens_shift`](../lean/SkewHilbert/Moments.lean#L108) |
| Sections 1 and 2, first moment and reflection. flipped_integral | [`HilbertEdge.flipped_integral`](../lean/SkewHilbert/Moments.lean#L111) |
| Sections 1 and 2, first moment and reflection. flip_vec | [`HilbertEdge.flip_vec`](../lean/SkewHilbert/Moments.lean#L118) |
| Sections 1 and 2, first moment and reflection. unit_gain | [`HilbertEdge.unit_gain`](../lean/SkewHilbert/Moments.lean#L140) |
| Sections 1 and 2, first moment and reflection. gain_bound | [`HilbertEdge.gain_bound`](../lean/SkewHilbert/Moments.lean#L157) |
| Sections 2 and 3, integral comparisons. cauchyInt | [`HilbertEdge.cauchyInt`](../lean/SkewHilbert/Moments.lean#L173) |
| Sections 2 and 3, integral comparisons. swapBox | [`HilbertEdge.swapBox`](../lean/SkewHilbert/Moments.lean#L191) |
| Theorem 1.1 from H1 through H4. finish | [`HilbertEdge.finish`](../lean/SkewHilbert/Reduction.lean#L45) |
| Proposition 1.2, Rayleigh bound and Fourier calculation. step1 | [`HilbertEdge.step1`](../lean/SkewHilbert/Reduction.lean#L82) |
| Proposition 1.2, Rayleigh bound and Fourier calculation. matrix_entry | [`HilbertEdge.matrix_entry`](../lean/SkewHilbert/Reduction.lean#L121) |
| Proposition 1.2, Rayleigh bound and Fourier calculation. quadratic_integral | [`HilbertEdge.quadratic_integral`](../lean/SkewHilbert/Reduction.lean#L161) |
| Proposition 1.2, Rayleigh bound and Fourier calculation. step2 | [`HilbertEdge.step2`](../lean/SkewHilbert/Reduction.lean#L200) |
| Section 3.2, moments of x(1−x). mass_step | [`HilbertEdge.mass_step`](../lean/SkewHilbert/Sampling.lean#L22) |
| Section 3.2, moments of x(1−x). mass_pos | [`HilbertEdge.mass_pos`](../lean/SkewHilbert/Sampling.lean#L40) |
| Section 3.2, moments of x(1−x). mass_ratio | [`HilbertEdge.mass_ratio`](../lean/SkewHilbert/Sampling.lean#L47) |
| Equation (3.8). The square root of the ratio of successive even moments tends to 4 | [`HilbertEdge.mass_limit`](../lean/SkewHilbert/Sampling.lean#L53) |
| Section 3.2, moments of x(1−x). mass_slope | [`HilbertEdge.mass_slope`](../lean/SkewHilbert/Sampling.lean#L70) |
| Section 3.2, logarithmic phase and derivative. phase_bound | [`HilbertEdge.phase_bound`](../lean/SkewHilbert/Sampling.lean#L81) |
| Section 3.2, logarithmic phase and derivative. phase_cont | [`HilbertEdge.phase_cont`](../lean/SkewHilbert/Sampling.lean#L97) |
| Section 3.2, logarithmic phase and derivative. phase_c1 | [`HilbertEdge.phase_c1`](../lean/SkewHilbert/Sampling.lean#L101) |
| Equation (3.8). Integral of the squared modulus of the wave | [`HilbertEdge.phase_mass`](../lean/SkewHilbert/Sampling.lean#L105) |
| Section 3.2, logarithmic phase and derivative. phase_energy | [`HilbertEdge.phase_energy`](../lean/SkewHilbert/Sampling.lean#L109) |
| Equation (3.8). Derivative bound for the logarithmic phase | [`HilbertEdge.phase_norm`](../lean/SkewHilbert/Sampling.lean#L115) |
| Section 3.3, sample norms. cell_energy | [`HilbertEdge.cell_energy`](../lean/SkewHilbert/Sampling.lean#L121) |
| Section 3.3, sample norms. diff_bound | [`HilbertEdge.diff_bound`](../lean/SkewHilbert/Sampling.lean#L135) |
| Section 3.3, sample norms. grid_mass | [`HilbertEdge.grid_mass`](../lean/SkewHilbert/Sampling.lean#L141) |
| Section 3.3, sample norms. grid_lower | [`HilbertEdge.grid_lower`](../lean/SkewHilbert/Sampling.lean#L153) |
| Section 3.3, trial parameters and limits. trial_params | [`HilbertEdge.trial_params`](../lean/SkewHilbert/Sampling.lean#L162) |
| Section 3.3, trial parameters and limits. vanish | [`HilbertEdge.vanish`](../lean/SkewHilbert/Sampling.lean#L182) |
| Section 3.3, trial parameters and limits. Ldiv2 | [`HilbertEdge.Ldiv2`](../lean/SkewHilbert/Sampling.lean#L193) |
| Section 3.3, trial parameters and limits. trial_limits | [`HilbertEdge.trial_limits`](../lean/SkewHilbert/Sampling.lean#L198) |
| Section 3.3, trial vector and conclusion. assemble | [`HilbertEdge.assemble`](../lean/SkewHilbert/Sampling.lean#L238) |
| Section 3.3, trial vector and conclusion. step4 | [`HilbertEdge.step4`](../lean/SkewHilbert/Sampling.lean#L275) |
| The positive-coefficient existence assertion in the Left to Solve statement | [`OMA.solution`](../lean/SkewHilbert/Sampling.lean#L307) |
| Proposition 1.2. Every spectral value has real part zero | [`HilbertEdge.imaginary`](../lean/SkewHilbert/SpectralEdge.lean#L77) |
| Theorem 1.1, spectrum and the scaled deficit of the upper endpoint. top_eigenvalue | [`HilbertEdge.top_eigenvalue`](../lean/SkewHilbert/SpectralEdge.lean#L91) |
| Theorem 1.1 for an arbitrary sequence of maximal imaginary parts in all positive sizes | [`HilbertEdge.eigenvalue_limit`](../lean/SkewHilbert/SpectralEdge.lean#L128) |
| Remark 3.3. A fixed admissible angle with twice a times the angle above one exists exactly above the claimed threshold. | [`HilbertEdge.angle_possible`](../lean/SkewHilbert/HilbertAngle.lean#L13) |
| Remark 3.3. The squared leakage bound times the dimension as a real power. | [`HilbertEdge.angular_power`](../lean/SkewHilbert/HilbertAngle.lean#L30) |
| Lemma 3.2. Uniform half-angle lower bound on the squared denominator. | [`HilbertEdge.line_bound`](../lean/SkewHilbert/HilbertAngle.lean#L39) |
| Lemma 3.2. The explicit constant in the contour estimate is positive. | [`HilbertEdge.angle_pos`](../lean/SkewHilbert/HilbertAngle.lean#L51) |
| Lemma 3.2. Explicit bound by the inverse squared cosine of the half-angle. | [`HilbertEdge.jacobian_bound`](../lean/SkewHilbert/HilbertAngle.lean#L79) |
| Section 4.1. Exact integer divisions and negative final pivot at the lower endpoint in order 8. | [`HilbertEdge.FiniteSigns.below8`](../lean/SkewHilbert/SignOrder8.lean#L11) |
| Section 4.1. Exact integer divisions and positive final pivot at the upper endpoint in order 8. | [`HilbertEdge.FiniteSigns.above8`](../lean/SkewHilbert/SignOrder8.lean#L18) |
| Section 4.1. Exact integer divisions and negative final pivot at the lower endpoint in order 32. | [`HilbertEdge.FiniteSigns.below32`](../lean/SkewHilbert/SignOrder32.lean#L11) |
| Section 4.1. Exact integer divisions and positive final pivot at the upper endpoint in order 32. | [`HilbertEdge.FiniteSigns.above32`](../lean/SkewHilbert/SignOrder32.lean#L18) |
| Section 4.1. Exact integer divisions and negative final pivot at the lower endpoint in order 64. | [`HilbertEdge.FiniteSigns.below64`](../lean/SkewHilbert/SignOrder64.lean#L11) |
| Section 4.1. Exact integer divisions and positive final pivot at the upper endpoint in order 64. | [`HilbertEdge.FiniteSigns.above64`](../lean/SkewHilbert/SignOrder64.lean#L18) |
| Section 4.1. Exact integer divisions and negative final pivot at the lower endpoint in order 128. | [`HilbertEdge.FiniteSigns.below128`](../lean/SkewHilbert/SignOrder128.lean#L11) |
| Section 4.1. Exact integer divisions and positive final pivot at the upper endpoint in order 128. | [`HilbertEdge.FiniteSigns.above128`](../lean/SkewHilbert/SignOrder128.lean#L18) |
| Section 4.1. Diagonal of the scaled Hermitian section. | [`HilbertEdge.FiniteSigns.diagonal`](../lean/SkewHilbert/SignMatrix.lean#L28) |
| Section 4.1. The leading corner is the smaller section. | [`HilbertEdge.FiniteSigns.corner`](../lean/SkewHilbert/SignMatrix.lean#L30) |
| Section 4.1. A simultaneous index shift preserves entries. | [`HilbertEdge.FiniteSigns.translated`](../lean/SkewHilbert/SignMatrix.lean#L33) |
| Section 4.1. Conjugate symmetry of the entries. | [`HilbertEdge.FiniteSigns.hermitian`](../lean/SkewHilbert/SignMatrix.lean#L37) |
| Section 4.1. Reversing both indices transposes the matrix. | [`HilbertEdge.FiniteSigns.reflected`](../lean/SkewHilbert/SignMatrix.lean#L46) |
| Section 4.1. The form respects conjugate reversal. | [`HilbertEdge.FiniteSigns.reversed`](../lean/SkewHilbert/SignMatrix.lean#L60) |
| Section 4.1. The final diagonal cofactor is the determinant of the leading corner. | [`HilbertEdge.FiniteSigns.cofactor`](../lean/SkewHilbert/SignMatrix.lean#L70) |
| Section 4.1. Applying the adjugate to the last residual identifies the determinant. | [`HilbertEdge.FiniteSigns.determinant_step`](../lean/SkewHilbert/SignMatrix.lean#L76) |
| Section 4.1. The zero pair embeds as zero. | [`HilbertEdge.FiniteSigns.embed_zero`](../lean/SkewHilbert/SignRows.lean#L20) |
| Section 4.1. Coordinates after adding a constant term. | [`HilbertEdge.FiniteSigns.digits_cons`](../lean/SkewHilbert/SignRows.lean#L22) |
| Section 4.1. Reversal of the stored coefficients. | [`HilbertEdge.FiniteSigns.zrev`](../lean/SkewHilbert/SignRows.lean#L25) |
| Section 4.1. The Gaussian integer recursion computes a finite linear combination. | [`HilbertEdge.FiniteSigns.first_flux`](../lean/SkewHilbert/SignRows.lean#L31) |
| Section 4.1. Prepending zero shifts the polynomial by one place. | [`HilbertEdge.FiniteSigns.shift_vector`](../lean/SkewHilbert/SignRows.lean#L55) |
| Section 4.1. The shifted polynomial has zero constant term. | [`HilbertEdge.FiniteSigns.shift_zero`](../lean/SkewHilbert/SignRows.lean#L59) |
| Section 4.1. The first row after clearing denominators. | [`HilbertEdge.FiniteSigns.leading_entry`](../lean/SkewHilbert/SignRows.lean#L62) |
| Section 4.1. The first residual of the shifted polynomial. | [`HilbertEdge.FiniteSigns.first_row`](../lean/SkewHilbert/SignRows.lean#L71) |
| Section 4.1. Numerator of the conjugate-reversal update. | [`HilbertEdge.FiniteSigns.embed_mix`](../lean/SkewHilbert/SignArithmetic.lean#L15) |
| Section 4.1. The new pivot numerator is the difference of two squares in modulus. | [`HilbertEdge.FiniteSigns.embed_next`](../lean/SkewHilbert/SignArithmetic.lean#L21) |
| Section 4.1. Validity of each exact division gives the vector update over the complex numbers. | [`HilbertEdge.FiniteSigns.vector_step`](../lean/SkewHilbert/SignArithmetic.lean#L26) |
| Section 4.1. Shifting the monic polynomial preserves the old residual below the first entry. | [`HilbertEdge.FiniteSigns.shifted_residual`](../lean/SkewHilbert/SignPivot.lean#L15) |
| Section 4.1. The two residuals give the next pivot identity. | [`HilbertEdge.FiniteSigns.pivot_extend`](../lean/SkewHilbert/SignPivot.lean#L25) |
| Section 4.1. The integral coefficient update lifts to the next matrix order. | [`HilbertEdge.FiniteSigns.lift_pivot`](../lean/SkewHilbert/SignPivot.lean#L66) |
| Section 4.1. Inductive correctness of the signed calculation for a prescribed remaining length. | [`HilbertEdge.FiniteSigns.verify_sound`](../lean/SkewHilbert/SignSound.lean#L23) |
| Section 4.1. A successful integer test gives the full chain of pivot and determinant identities. | [`HilbertEdge.FiniteSigns.checked`](../lean/SkewHilbert/SignSound.lean#L55) |
| Section 4.1. The sign of the final tested integer is the sign of the leading determinant. | [`HilbertEdge.FiniteSigns.determinant_sign`](../lean/SkewHilbert/SignSound.lean#L67) |
| Section 4.1. Conjugate symmetry of the quadratic form. | [`HilbertEdge.FiniteSigns.form_conj`](../lean/SkewHilbert/SignForm.lean#L17) |
| Section 4.1. The mixed form at the last pivot vector. | [`HilbertEdge.FiniteSigns.at_pivot`](../lean/SkewHilbert/SignForm.lean#L28) |
| Section 4.1. Subtracting a multiple of the final vector. | [`HilbertEdge.FiniteSigns.form_sub`](../lean/SkewHilbert/SignForm.lean#L33) |
| Section 4.1. Dropping a vanishing final coordinate. | [`HilbertEdge.FiniteSigns.shorter`](../lean/SkewHilbert/SignForm.lean#L38) |
| Section 4.1. Completing the square in the final coordinate. | [`HilbertEdge.FiniteSigns.completion`](../lean/SkewHilbert/SignForm.lean#L48) |
| Section 4.1. One positive pivot extends a positive form. | [`HilbertEdge.FiniteSigns.positive_succ`](../lean/SkewHilbert/SignForm.lean#L75) |
| Section 4.1. Positivity on all nonzero vectors at the upper endpoint. | [`HilbertEdge.FiniteSigns.positive_form`](../lean/SkewHilbert/SignForm.lean#L104) |
| Section 4.1. A negative direction at the lower endpoint. | [`HilbertEdge.FiniteSigns.negative_witness`](../lean/SkewHilbert/SignForm.lean#L119) |
| Section 4.1. Identification with the scaled skew Hilbert section in the original theorem. | [`HilbertEdge.FiniteSigns.at_scale`](../lean/SkewHilbert/SignNorm.lean#L21) |
| Section 4.1. The quadratic form as a linear combination of squared length and Fourier gain. | [`HilbertEdge.FiniteSigns.real_form`](../lean/SkewHilbert/SignNorm.lean#L32) |
| Section 4.1. Upper pivot signs imply a strict upper bound on the Euclidean norm. | [`HilbertEdge.FiniteSigns.norm_upper`](../lean/SkewHilbert/SignNorm.lean#L49) |
| Section 4.1. A negative direction gives a strict lower bound on the same norm. | [`HilbertEdge.FiniteSigns.norm_lower`](../lean/SkewHilbert/SignNorm.lean#L65) |
| Section 4.1. Conversion to bounds on the scaled deficit using proved enclosures for pi and log two. | [`HilbertEdge.FiniteSigns.decimals`](../lean/SkewHilbert/SignNorm.lean#L85) |
| Section 4.1. Opposite final signs and positive proper pivots in size 8. | [`HilbertEdge.FiniteSigns.signs8`](../lean/SkewHilbert/SignResults.lean#L21) |
| Section 4.1. Strict decimal inequalities in both numerical columns for size 8. | [`HilbertEdge.FiniteSigns.row8`](../lean/SkewHilbert/SignResults.lean#L27) |
| Section 4.1. Opposite final signs and positive proper pivots in size 32. | [`HilbertEdge.FiniteSigns.signs32`](../lean/SkewHilbert/SignResults.lean#L40) |
| Section 4.1. Strict decimal inequalities in both numerical columns for size 32. | [`HilbertEdge.FiniteSigns.row32`](../lean/SkewHilbert/SignResults.lean#L46) |
| Section 4.1. Opposite final signs and positive proper pivots in size 64. | [`HilbertEdge.FiniteSigns.signs64`](../lean/SkewHilbert/SignResults.lean#L59) |
| Section 4.1. Strict decimal inequalities in both numerical columns for size 64. | [`HilbertEdge.FiniteSigns.row64`](../lean/SkewHilbert/SignResults.lean#L65) |
| Section 4.1. Opposite final signs and positive proper pivots in size 128. | [`HilbertEdge.FiniteSigns.signs128`](../lean/SkewHilbert/SignResults.lean#L78) |
| Section 4.1. Strict decimal inequalities in both numerical columns for size 128. | [`HilbertEdge.FiniteSigns.row128`](../lean/SkewHilbert/SignResults.lean#L84) |
| Section 4.1. Strict positivity and reality of a tested minor. | [`HilbertEdge.FiniteSigns.minor_pos`](../lean/SkewHilbert/SignMinors.lean#L37) |
| Section 4.1. Sign tests imply all determinant assertions at the two decimal endpoints. | [`HilbertEdge.FiniteSigns.signs_to_brackets`](../lean/SkewHilbert/SignMinors.lean#L44) |
