# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonnegativity of the two-color partition coefficients C′(2,4,n) (Andrews–El Bachraoui, Conjecture 2)

## Original statement

    Define the coefficients $C'(2,4,n)$ by specializing equation (1.2) to $(k,m)=(2,4)$.
    
    $$\sum_{n\ge 0} C'(2,4,n)q^n = \sum_{j\ge0} q^{4(2j+1)}\frac{(q^{2j+2},q^{2j+4};q^2)_\infty}{(q^{2j+1};q^2)_\infty^{\,2}}.$$
    
    Prove $C'(2,4,n)\ge 0$ for every natural number $n$, including $0$.

## Source or original work

    George E. Andrews and Mohamed El Bachraoui, Certain positive q-series and inequalities for two-color partitions, arXiv:2507.09276v1 (2025), DOI 10.48550/arXiv.2507.09276. §2, Conjecture 2, PDF p. 3. Equation (1.2) and the definition of a positive series are in §1, PDF p. 1.

## Definitions and assumptions

    Use $(a;r)_\infty=\prod_{i\ge0}(1-ar^i)$ and $(a,b;r)_\infty=(a;r)_\infty(b;r)_\infty$. The equality defines integer coefficients in the formal power series ring $\mathbb Z[[q]]$. For a fixed degree $n$, terms with $j>n$ start above degree $n$. For $i>n$, each numerator factor and each geometric inverse in the denominator is $1$ modulo $q^{n+1}$. Thus the Lean coefficient uses $0\le j,i\le n$ and reads the coefficient of $q^n$.
