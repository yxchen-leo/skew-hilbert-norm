# Exact bounds for four finite sections

Run `python scripts/check_computations.py` from the root with Python 3.10 or newer. The checker reads the four printed rows of Section 4.1 at sizes 8, 32, 64 and 128. It compares both programs with that table and the first program with expected.txt. All four sizes must pass both checks.

1. `finite.py` clears denominators and uses Gaussian integer arithmetic. It checks proper leading minors, the sign of the determinant and every division in the polynomial recurrence. The constant bounds use Machin's formula and the series for twice the inverse hyperbolic tangent at 1/3.
2. `elimination.py` computes the signs of successive pivots by Hermitian elimination with outward rounding to multiples of 2⁻¹⁶⁰. It bounds π using the arctangents of 1/2 and 1/3, and log 2 by the series with terms 1/(j 2ʲ). This program imports no code or constants from the first one.

The lower and upper endpoints for the norm are the printed decimal and that decimal plus 10⁻¹⁰. The corresponding bracket for the scaled deficit has width 10⁻⁶. Both comparisons are strict. The asymptotic theorem uses no numerical estimates from this table.
