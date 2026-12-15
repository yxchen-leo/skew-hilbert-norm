"""Exact finite-dimensional cross-check for the skew Hilbert matrix.

Python >=3.10. Only integer and rational operations are used.
See the finite check in the paper for the orthogonal polynomial recursion.
Each candidate denominator is fixed before the test. No numerical eigensolver
or transcendental library is used here.
"""
from math import lcm
from fractions import Fraction as F

def exact_div(a,b):
    q,r=divmod(a,b)
    if r: raise ArithmeticError('unexpected nonintegral quotient')
    return q

def inertia_test(n,t):
    # The matrix is L*(t*I-i*T). D_j is its leading minor of size j.
    L=lcm(t.denominator,*range(1,n))
    d,e=1,int(t*L)
    # Coefficients of D_m p_m in ascending degree, starting with m=0.
    c=[(1,0)]
    for m in range(n-1):
        if min(d,e)<=0:raise ArithmeticError('a proper leading minor is not positive')
        a=-sum(y*(L//(j+1)) for j,(x,y) in enumerate(c))
        b= sum(x*(L//(j+1)) for j,(x,y) in enumerate(c))
        f=exact_div(e*e-a*a-b*b,d)
        if m+2==n: return (f>0)-(f<0)
        q=[(0,0)]+c
        for j,(x,y) in enumerate(reversed(c)):
            u,v=q[j]
            q[j]=(exact_div(e*u-a*x-b*y,d),exact_div(e*v+a*y-b*x,d))
        q[-1]=(e,0)
        c=q
        d,e=e,f
    raise ValueError('matrix too small')

def atan_bounds(q):
    x=F(1,q)
    a=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(20))
    return a,a+x**41/41

def constants():
    a,b=atan_bounds(5)
    c,d=atan_bounds(239)
    lo,hi=16*a-4*d,16*b-4*c
    x=F(1,3)
    s=2*sum(x**(2*j+1)/(2*j+1) for j in range(24))
    return (lo,hi),(s,s+2*x**49/(49*(1-x*x)))

def main():
    (pi0,pi1),(l0,l1)=constants()
    for k,t,g in [(3,'2.3542933667','3.028887'), (5,'2.8958381750','2.269112'),
                  (6,'3.0080543908','2.054986'), (7,'3.0697950660','1.894071')]:
        n=2**k
        a=F(t)
        b=a+F(1,10**10)
        if inertia_test(n,a)!=-1 or inertia_test(n,b)!=1:
            raise ArithmeticError('could not bracket norm')
        if not F(g)<n*(pi0-b)/(k*l1)<n*(pi1-a)/(k*l0)<F(g)+F(1,10**6):
            raise ArithmeticError('could not bracket scaled gap')
        print('verified',n,'norm floor at 10 digits',t,'scaled gap floor at 6 digits',g,flush=True)

if __name__=='__main__':main()
