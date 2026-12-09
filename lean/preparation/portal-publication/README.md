# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chernev–Chernev Hypothesis 6.1 on nontrivial cycles in finite-field structure graphs

## Original statement

    For every finite field $K$ satisfying the assumptions below, its structure graph contains a directed cycle of length greater than $1$.

## Source or original work

    Andrey M. Chernev and Nikolay A. Chernev, On the Connected Components of Structure Graphs of Associative Rings, arXiv:2611.07521v1 (5 November 2026). DOI 10.48550/arXiv.2611.07521. Hypothesis 6.1 in §6 (printed and PDF p. 8). The directed structure graph is defined in §3, Definition 3.1 (p. 3). Figure 1 in §4 (p. 5) depicts the graph of the excluded field of order four.

## Definitions and assumptions

    Let $K$ be a finite field of order $p^n$, where $p$ is prime, $n>1$ is the extension degree over the prime field, and $p^n\ne 4$. The structure graph has vertex set $K\times K$ and a directed edge $(a,b)\to(a+b,ab)$ for each ordered pair. A directed cycle of length $r$ consists of pairwise distinct vertices $v_0,\ldots,v_{r-1}$ with a directed edge from $v_i$ to $v_{(i+1)\bmod r}$ for every $0\le i<r$.
