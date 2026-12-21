"""Bound the negative index by elimination with outward rounding.

The checked data are the four printed rows. This check does not use the
orthogonal-polynomial recursion or the constant bounds in finite.py.
"""
from fractions import Fraction

# (lo, hi) denotes [lo / SCALE, hi / SCALE]. Products before division
# below have denominator SCALE**2.
SCALE = 1 << 160


def enclose(a, b):
    if b <= 0:
        raise ArithmeticError("positive denominator required")
    return a // b, -(-a // b)


def product(a, b):
    corners = a[0]*b[0], a[0]*b[1], a[1]*b[0], a[1]*b[1]
    return min(corners), max(corners)


def plus(a, b):
    return a[0] + b[0], a[1] + b[1]


def minus(a, b):
    return a[0] - b[1], a[1] - b[0]


def divide(a, p):
    # The pivot interval has a positive lower endpoint. Output is in
    # units of 1 / SCALE, as the input product carries two powers.
    lo, hi = a
    return lo // p[lo >= 0], -(-hi // p[hi < 0])


def negative_count(n, t):
    """Return the negative index of t I - i T if all early pivots are positive."""
    zero = (0, 0)
    diag = enclose(t.numerator * SCALE, t.denominator)
    col = [(zero, enclose(-SCALE, k)) for k in range(1, n)]
    lower = [[col[i-j-1] for j in range(i)] + [(diag, zero)] for i in range(n)]

    for k in range(n - 1):
        p = lower[k][k][0]
        if p[0] <= 0:
            raise ArithmeticError(f"unresolved or nonpositive pivot {k} for size {n}")
        # Store the lower triangle. Hermitian symmetry determines the rest.
        for i in range(k + 1, n):
            x, y = lower[i][k]
            for j in range(k + 1, i + 1):
                u, v = lower[j][k]
                re, im = lower[i][j]
                a = plus(product(x, u), product(y, v))
                b = minus(product(y, u), product(x, v))
                lower[i][j] = minus(re, divide(a, p)), minus(im, divide(b, p))
    p = lower[-1][-1][0]
    if p[0] > 0:
        return 0
    if p[1] < 0:
        return 1
    raise ArithmeticError(f"undecided last pivot for size {n}")


def angle(q):
    # The even partial sum for arctan(1/q) is a lower bound.
    x = Fraction(1, q)
    a = sum((-1)**j * x**(2*j + 1) / (2*j + 1) for j in range(48))
    return a, a + x**97 / 97


def verify():
    # arctan(1/2) + arctan(1/3) = pi/4.
    p, q = angle(2)
    u, v = angle(3)
    lo, hi = 4*(p + u), 4*(q + v)
    # log 2 = sum_{j >= 1} 1 / (j * 2^j).
    a = sum(Fraction(1, j * 2**j) for j in range(1, 97))
    b = a + Fraction(1, 97 * 2**96)
    rows = [(8, "2.3542933667", "3.028887"), (32, "2.8958381750", "2.269112"),
            (64, "3.0080543908", "2.054986"), (128, "3.0697950660", "1.894071")]
    for n, t, g in rows:
        x, gap = Fraction(t), Fraction(g)
        y = x + Fraction(1, 10**10)
        if (negative_count(n, x), negative_count(n, y)) != (1, 0):
            raise ArithmeticError(f"wrong index at size {n}")
        m = n.bit_length() - 1
        if 2**m != n or not (gap < n*(lo-y)/(m*b) < n*(hi-x)/(m*a) < gap + Fraction(1, 10**6)):
            raise ArithmeticError(f"wrong scaled deficit at size {n}")
        print(f"enclosed {n} norm {t} scaled gap {g}")


if __name__ == "__main__":
    verify()
