# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.13 on divergence with sublogarithmic even additions

## Original statement

    Can a set $A\subseteq 2P$ of positive even integers and a positive starting point $x_0\in P$ satisfy both conditions below?
    $$
    C_A(N)=o(\log N)\quad(N\to\infty),
    \qquad
    \lim_{n\to\infty}T_{O\cup A}^{\,n}(x_0)=+\infty
    $$

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.13, first sentence, under “The distance of the Collatz map from provable behaviour,” printed and PDF p. 33. The map and divergence are defined in §1.1, pp. 1–2. §6.2, p. 28, asks the same existence question after Proposition 6.2. §6.5, p. 32, explicitly leaves it open.

## Definitions and assumptions

    Let $P=\{1,2,3,\ldots\}$, $2P=\{2,4,6,\ldots\}$ and $O=\{1,3,5,\ldots\}$. For $S\subseteq P$ and $x\in P$, define $T_S\colon P\to P$ by
    $$
    U(x)=\left\lceil\frac{3x}{2}\right\rceil,\qquad
    D(x)=\left\lceil\frac{x}{2}\right\rceil,\qquad
    T_S(x)=
    \begin{cases}
    U(x) & x\in S,\\
    D(x) & x\notin S.
    \end{cases}
    $$
    For $N\in P$, let $C_A(N)=\#(A\cap[1,N])$, with both endpoints included. Here $\log$ is the natural logarithm. The little-o condition means $C_A(N)/\log N\to0$ as $N\to\infty$ through integers $N\ge2$.
    Write $T_S^n$ for the $n$-fold iterate, with $T_S^0$ the identity. Divergence means that the orbit eventually exceeds every finite bound. The set $A$ may be empty or finite.
