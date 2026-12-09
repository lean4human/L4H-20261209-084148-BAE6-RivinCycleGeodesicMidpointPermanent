# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rivin’s Open Problem 2 on the permanent at the cycle-geodesic midpoint

## Original statement

    Prove the signed midpoint asymptotic in Open Problem 2 as $n\to\infty$ through odd integers.
    
    $$
    \operatorname{perm}(\gamma_n(1/2))
    =(-1)^{(n-1)/2}\,2e^{-n}\left(1+\frac{1}{3n}+O(n^{-2})\right).
    $$
    
    The Lean target states the remainder as a uniform bound. There is a single real constant $C\ge0$ such that for every positive odd integer $n$,
    
    $$
    \left|\frac{\operatorname{perm}(\gamma_n(1/2))}{(-1)^{(n-1)/2}\,2e^{-n}}
    -1-\frac{1}{3n}\right|\le \frac{C}{n^2}.
    $$
    
    Also prove the companion assertion in Observation 5(ii). For every positive even integer $n$, $\operatorname{perm}(\gamma_n(1/2))=0$.

## Source or original work

    Igor Rivin, Permanents of matrix ensembles: computation, distribution, and geometry, arXiv:2602.10141v3, 16 February 2026. §8.4, Open Problem 2 (p. 19). The matrix is given in §4.1, equation (2) (p. 7), and the two parity cases in Observation 5 (pp. 7–8).

## Definitions and assumptions

    Let $n\ge1$ be an integer. Let $C_n$ be the cyclic permutation matrix with $(C_n)_{ij}=\delta_{i,j+1\pmod n}$. Use the circulant in equation (2) for the geodesic from $I$ to $C_n$. For $0<t<1$ its complex entries are
    
    $$
    \gamma_n(t)_{j\ell}
    =\frac{e^{2\pi i t}-1}{n\bigl(e^{2\pi i(\ell-j+t)/n}-1\bigr)},
    \qquad j,\ell\in\{0,\ldots,n-1\}.
    $$
    
    Here $i$ in the exponential denotes the imaginary unit. The parameter is fixed at $t=1/2$. The permanent is $\operatorname{perm}(A)=\sum_{\sigma\in S_n}\prod_{j=0}^{n-1} A_{j,\sigma(j)}$, and $|\cdot|$ denotes the complex modulus.
