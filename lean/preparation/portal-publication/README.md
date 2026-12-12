# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can incompatible quantum measurements become compatible in all subspaces of any prescribed smaller dimension?

## Original statement

    For every pair of integers $d,n$ with $2\le n<d$, does there exist a finite family $M=\{M_{a\mid x}\}_{x\in X,\,a\in\Omega_x}$ of POVMs on $\mathbb C^d$ that is incompatible on $\mathbb C^d$ but is jointly measurable after compression to every $n$-dimensional subspace? Equivalently, require that
    $$
    \{V^\dagger M_{a\mid x}V\}_{x\in X,\,a\in\Omega_x}
    $$
    be jointly measurable on $\mathbb C^n$ for every linear isometry $V:\mathbb C^n\to\mathbb C^d$. The family may depend on the pair of dimensions, and the parent POVM for the compressed family may depend on the isometry.

## Source or original work

    Roope Uola and coauthors, Quantum measurement incompatibility in subspaces, Physical Review A, 2021. Page eight, Section Six, the second paragraph of the Conclusions.

## Definitions and assumptions

    Let $X$ be the finite set of measurement settings and $\Omega_x$ the finite outcome set for setting $x$. A POVM on $\mathbb C^k$ is a family of positive semidefinite effects with sum $I_k$. A family $E=\{E_{a\mid x}\}$ on $\mathbb C^k$ is jointly measurable if it admits a parent POVM $\{G_\lambda\}_{\lambda\in\prod_{x\in X}\Omega_x}$ on $\mathbb C^k$ with
    $$
    E_{a\mid x}=\sum_{\lambda:\,\lambda_x=a}G_\lambda
    \qquad\text{for every }x\in X,\ a\in\Omega_x.
    $$
    Incompatibility means that no such parent exists.
