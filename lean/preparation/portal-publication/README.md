# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Foucart–Liao Question 2 on Chebyshev-center regularization in finite-dimensional real Hilbert spaces

## Original statement

    Is a Chebyshev center always obtained by regularization in the real setting? Let $H=\mathbb R^n$ with its Euclidean norm, and let
    $$C=\{f\in H:\|Pf\|\leq\varepsilon,\ \|y-\Lambda f\|\leq\eta\}.$$
    For every Chebyshev center $c$ of $C$, is there a parameter $\tau\in(0,1)$ such that $c$ minimizes
    $$ (1-\tau)\|Pf\|^2+\tau\|y-\Lambda f\|^2 $$
    over all $f\in H$? In other words, must every such center satisfy the regularization characterization (8)?

## Source or original work

    Simon Foucart and Chunyang Liao, S-Procedure Relaxation: a Case of Exactness Involving Chebyshev Centers, arXiv:2310.09677v1 (14 October 2023), §5, Question 2, p. 13.

## Definitions and assumptions

    For all $n,m\in\mathbb N$, take real linear maps $P:H\to H$ and $\Lambda:H\to\mathbb R^m$, data $y\in\mathbb R^m$, and positive error bounds $\varepsilon,\eta$. Assume $C$ is nonempty and bounded. A Chebyshev center is a point $c\in H$ minimizing $\sup_{f\in C}\|f-c\|$ over $H$. Equivalently, for all $c'\in H$ and $M\in\mathbb R$, if $\|f-c'\|\le M$ holds for every $f\in C$, then $\|f-c\|\le M$ holds for every $f\in C$. The proposed assertion is without the special hypotheses that $P$ is an orthogonal projector and $\Lambda\Lambda^*=I_m$. The separate bounds follow the feasible-set notation in §4 and include the equal-bound case of equation (25).
