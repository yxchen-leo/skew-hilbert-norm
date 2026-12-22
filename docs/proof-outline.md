# Proof outline

## From a matrix to a first moment

In [Section 1](../paper/sections/01-norm-and-moment.tex), multiplying the skew matrix by $i$ gives a Hermitian matrix with symmetric spectrum. For a unit vector $v$ the trigonometric polynomial $P_v$ with coefficients $v_j$ and frequencies $-j$ has mean square one. Its first moment with weight $t$ on $[0,2\pi]$, using normalized measure, is $\pi-\langle v,iT_Rv\rangle$. The minimum is attained and equals the norm deficit.

## Lower bound

[Section 2](../paper/sections/02-lower-bound.tex) takes $T=c(\log R)/R$ with $0<c<2/\pi$. Suppose the moment is at most $T$. A backward average controls the values just left of the jump at zero. Applying the maximum modulus principle on a rectangle gives a bound of $2R^{1/2-g}$ on $[0,T]$ for some $g>0$. The mass in that interval tends to zero uniformly. Taking the minimum gives the lower limit after letting $c$ approach $2/\pi$. In Lean, `HilbertEdge.step3` also estimates the reflected polynomial.

## Trial vector

[Section 3](../paper/sections/03-logarithmic-phase.tex) samples a function with logarithmic phase. The discrete difference controls the moment on the first half of the period. On the second half the proof needs small Fourier mass. For fixed $m$ and $0<\theta<\pi$, shifting the contour gives a squared bound with a factor $R^{-2a\theta}$ when the phase parameter is $a\log R$. Taking $2a\theta>1$ makes the error negligible. The derivative term contributes at most $4a$ in the limit as $m$ grows. Letting $a$ decrease to $1/(2\pi)$ proves the matching upper bound. The trial vector estimate is `HilbertEdge.step4`.

## Spectral formulation and finite sections

[SpectralEdge](../lean/SkewHilbert/SpectralEdge.lean) and [Endpoint](../lean/SkewHilbert/Endpoint.lean) relate the upper imaginary part to the operator norm. [Section 4](../paper/sections/04-verification.tex) gives separate finite checks for four sizes. The proof of the limiting constant is independent of those checks. See [the leading minors](../lean/SkewHilbert/SignMinors.lean) and [both columns](../lean/SkewHilbert/SignResults.lean).

[Theorem map](theorem-map.md) · [Paper](../output/pdf/SkewHilbertNorm.pdf)
