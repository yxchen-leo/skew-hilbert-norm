# Exact finite examples

The check brackets the norm for sizes 8, 32, 64 and 128. It uses the leading principal minors of the Hermitian pencil in Section 4. At each endpoint it tests all proper minors and the sign of the last determinant. Rational bounds for π and log 2 then check the displayed digits of the scaled gap. It uses no floating-point eigensolver.

Run `python scripts/check_computations.py` from the repository root. This invokes [finite.py](finite.py) with the Python standard library and compares every output line with [expected.txt](expected.txt).

These tests check finite values and conventions. The general bounds are proved in the [Lean development](../lean/README.md).
