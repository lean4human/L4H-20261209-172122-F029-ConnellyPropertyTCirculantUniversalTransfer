# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Connelly et al.’s Property T Circulant Conjecture for Universal Perfect State Transfer

## Original statement

    Let $n\ge 2$ be an integer and let $A=\operatorname{Circ}(a_0,\ldots,a_{n-1})$ be a Hermitian circulant with $a_0=0$. Suppose $A$ has property T and universal perfect state transfer. Must $A$ be switching equivalent to $K_2=\operatorname{Circ}(0,1)$ or to the oriented triangle $\operatorname{Circ}(0,-\mathrm{i},\mathrm{i})$?
    
    This is Conjecture 1 of Connelly et al., read together with the introduction, which lists both circulants as the conjectured set of examples.

## Source or original work

    Erin Connelly, Nathaniel Grammel, Michael Kraut, Luis Serazo, Christino Tamon, Universality in perfect state transfer, arXiv:1701.04145v2 (2017). DOI 10.1016/j.laa.2017.06.015. §8, Conjecture 1, p. 15. The closing paragraph of §1 on p. 2 names both examples. Definitions are on pp. 1 and 3.

## Definitions and assumptions

    The vertices are indexed by $\mathbb{Z}/n\mathbb{Z}$, with $A_{jk}=a_{k-j}$ and $a_j\in\mathbb{C}$. The condition $a_0=0$ excludes loops. Property T requires $|A_{jk}|=1$ whenever $A_{jk}\ne 0$. Universal perfect state transfer means that for every ordered pair $(u,v)$ there exists a real time $t$ such that $|U(t)_{v,u}|=1$, where $U(t)=\exp(-\mathrm{i}tA)$. Matrices $A$ and $B$ are switching equivalent if their index sets have the same size and there is a monomial matrix $M$ with $MA=BM$. Here $M$ is a permutation matrix times an invertible complex diagonal matrix.
