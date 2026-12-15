# Proof outline

## From a matrix to a first moment

[Section 1](../paper/sections/01-norm-and-moment.tex) writes the quadratic form of $iT_R$ as an integral against the sawtooth symbol. The coefficients of a unit vector give a trigonometric polynomial with mean square one. Reflection handles the other end of the spectrum. The norm deficit is the minimum first moment on $[0,2\pi]$.

## Lower bound

[Section 2](../paper/sections/02-lower-bound.tex) takes $T=c\log R/R$ with $0<c<2/\pi$. A small moment would force concentration near one side of the jump and very little mass on the other. A one-sided averaging bound feeds a maximum modulus argument in a rectangle. The resulting uniform estimate rules out that concentration. In Lean the final estimate is `HilbertEdge.step3`.

## Trial vector

[Section 3](../paper/sections/03-logarithmic-phase.tex) samples a function with a logarithmic phase. Its discrete derivative controls the positive part of the moment. A contour shift bounds the unwanted negative Fourier mass. Choosing the parameters gives `HilbertEdge.step4`, the matching upper estimate. The two bounds squeeze the scaled gap to $2/\pi$.

## Spectral interpretation and finite sections

The Hermitian calculation in [SpectralEdge.lean](../lean/SkewHilbert/SpectralEdge.lean) identifies the positive imaginary endpoint. [Section 4](../paper/sections/04-verification.tex) gives a separate determinant calculation to check the normalization and illustrate the slow approach to the limit.

[Theorem map](theorem-map.md) · [Paper](../output/pdf/SkewHilbertNorm.pdf)
