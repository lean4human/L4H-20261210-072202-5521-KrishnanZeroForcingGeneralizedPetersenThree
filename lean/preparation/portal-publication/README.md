# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Krishnan’s Conjecture 5 on the zero forcing number of generalized Petersen graphs P(n,3)

## Original statement

    For an integer $n\ge 13$, let $P(n,3)$ be the simple undirected generalized Petersen graph with disjoint vertex layers $u_0,\ldots,u_{n-1}$ and $v_0,\ldots,v_{n-1}$. Its edges are $u_i u_{i+1}$, $u_i v_i$, and $v_i v_{i+3}$ for every $i$, with subscripts taken modulo $n$.
    
    In a finite graph $G$, start with a set $S$ of black vertices and color all other vertices white. A black vertex with exactly one white neighbor can turn that neighbor black. A set $S$ is a zero forcing set if repeated applications of this rule can turn every vertex black. Write $Z(G)$ for the minimum cardinality of a zero forcing set.
    
    Is $Z(P(n,3))=8$ for every integer $n\ge 13$?

## Source or original work

    Arnav Krishnan, A Correction to the Zero Forcing Number of the Generalized Petersen Graphs P(n,3), arXiv:2607.19412v1 (13 July 2026), DOI 10.48550/arXiv.2607.19412. §4, Conjecture 5, printed and PDF p. 4. “Z(P(n, 3)) = 8 for every n ≥ 13.” Section 1, p. 1, defines the graph and the color change rule.

## Definitions and assumptions

    The inner step is fixed at $3$. The condition $n\ge 13$ is the conjectured range and implies the graph’s defining inequality $3<n/2$.
