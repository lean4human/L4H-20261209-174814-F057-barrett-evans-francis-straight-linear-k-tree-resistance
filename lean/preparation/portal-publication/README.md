# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barrett–Evans–Francis Conjecture 44 on resistance increments in straight linear k-trees

## Original statement

    For integers $k\ge 1$ and $n\ge 2$, let $G_{n,k}$ be the straight linear $k$-tree on vertices $1,\ldots,n$. Vertices $i$ and $j$ are adjacent exactly when $0<|i-j|\le k$, and each edge has resistance one.
    
    Write $R_{n,k}$ for the effective resistance from vertex $1$ to vertex $n$. This is the voltage drop $V_1-V_n$ for a voltage vector $V$ satisfying $L_{G_{n,k}}V=e_1-e_n$, where $L_{G_{n,k}}$ is the graph Laplacian and $e_i$ is the $i$th coordinate vector.
    
    Show that for every fixed $k\ge 1$ a sequence of these endpoint resistances exists, and that every such sequence satisfies
    $$
    \lim_{n\to\infty}\bigl(R_{n+1,k}-R_{n,k}\bigr)
    =\frac{6}{k(k+1)(2k+1)}.
    $$

## Source or original work

    Wayne Barrett, Emily J. Evans, and Amanda E. Francis, Resistance Distance in Straight Linear 2-Trees, arXiv:1712.05883v1 (16 December 2017). §7, p. 20, Definition 43 and Conjecture 44.

## Definitions and assumptions

    The positive integer $k$ stays fixed as $n\to\infty$. The networks are the full straight linear $k$-trees with unit resistors.
