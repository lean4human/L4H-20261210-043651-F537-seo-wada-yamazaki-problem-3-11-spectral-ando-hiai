# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Ando–Hiai property for the weighted spectral geometric mean (Seo–Wada–Yamazaki, Problem 3.11)

## Original statement

    Let $A,B$ be bounded, strictly positive operators on a complex Hilbert space. Write $\#$ for the geometric mean and $\natural_t$ for the weighted spectral geometric mean, defined by
    
    $$
    X\mathbin{\#}Y
    = X^{1/2}\bigl(X^{-1/2}YX^{-1/2}\bigr)^{1/2}X^{1/2},
    \qquad
    A\natural_t B=(A^{-1}\mathbin{\#}B)^t A(A^{-1}\mathbin{\#}B)^t .
    $$
    
    Is the following implication valid for every such pair $A,B$, every $t\in(0,1)\setminus\{1/2\}$ and every $0<q\le 1$?
    
    $$
    A\natural_t B\le I \quad\Longrightarrow\quad A^q\natural_t B^q\le I .
    $$
    
    The Lean target states this implication for positive definite complex $m\times m$ matrices in every dimension $m$. A counterexample in any dimension also answers the operator question in the negative.

## Source or original work

    Seo, Wada, and Yamazaki, arXiv:2512.22807v1, §3, Problem 3.11, p. 10.

## Definitions and assumptions

    Strict positivity means positivity and bounded invertibility. All real powers use spectral functional calculus. The order is the Löwner order, and $I$ is the identity on the same space as $A$ and $B$.
