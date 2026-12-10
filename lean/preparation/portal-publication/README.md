# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite-level testing of free spectrahedral inclusion

## Original statement

    Fix a nonnegative dilation factor $\gamma$. Suppose the following inclusion holds at level $2^{g-1}$.
    $$
    D_A(2^{g-1})\subseteq \gamma W^{\min}(C)(2^{g-1}).
    $$
    Must it then hold at every positive matrix size $n$ with the same factor $\gamma$?
    $$
    D_A(n)\subseteq \gamma W^{\min}(C)(n)\qquad\text{for every }n\ge 1.
    $$

## Source or original work

    Andreas Bluhm, Eric Evert, Igor Klep, Victor Magron, and Ion Nechita. Inclusion constants for free spectrahedra with applications to quantum incompatibility. arXiv:2512.17706v1 (2025). DOI 10.48550/arXiv.2512.17706. Section 3.3.1, page 20, Question 3.15, first question. Sections 2.1 and 2.2, pages 6–7, notation, Definition 2.1 and Eq. (8). Section 2.2.2, page 8, Definition 2.4. Section 2.2.4, page 10, minimal matrix convex sets.

## Definitions and assumptions

    Let $g,d\ge 1$ be integers and let $A=(A_1,\ldots,A_g)$ be a tuple of real symmetric $d\times d$ matrices. Define the level $D_A(n)$ of its free spectrahedron to consist of the tuples $X=(X_1,\ldots,X_g)$ of complex Hermitian $n\times n$ matrices satisfying
    $$
    I_{dn}-\sum_{i=1}^{g} A_i\otimes X_i\succeq 0.
    $$
    Assume $D_A$ is bounded, so a single bound on the operator norms of the coordinates $X_i$ works for all levels. Identify $C=D_A(1)$ with the set of $x\in\mathbb R^g$ such that $I_d-\sum_{i=1}^g x_i A_i\succeq 0$.
    
    The level $W^{\min}(C)(n)$ of the minimal matrix convex set over $C$ consists of tuples $Y$ with a finite representation
    $$
    Y_i=\sum_{k=1}^{m}x^{(k)}_i V_k^*V_k\quad(1\le i\le g),
    \qquad \sum_{k=1}^{m}V_k^*V_k=I_n,
    $$
    where $m\ge 1$, all $x^{(k)}$ belong to $C$, and $V_k\in\mathbb C^{1\times n}$. The scaled level $\gamma W^{\min}(C)(n)$ consists of the tuples $\gamma Y$ from this representation.
