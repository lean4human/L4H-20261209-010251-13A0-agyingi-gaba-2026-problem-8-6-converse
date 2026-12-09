# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ambient q-admissibility of fixed complete sublattices (Agyingi–Gaba Problem 8.6)

## Original statement

    Let $T\colon X\to X$ be a nonexpansive self-map of a bounded $q$-hyperconvex $T_0$ quasi-metric space $(X,d)$. If $\operatorname{Fix}(T)=\{x\in X:T(x)=x\}$ is a complete sublattice of the ambient specialization order, must $\operatorname{Fix}(T)$ be $q$-admissible in $X$?

## Source or original work

    Collins Amburo Agyingi, Yaé Ulrich Gaba, Smyth completeness and nonexpansive iteration in q-hyperconvex T0-quasi-metric spaces, arXiv:2611.32417v2 (30 November 2026). §8, printed p. 18, Problem 8.6, last paragraph (“The converse is open.”). See §2 for equation (1) and §3 for Proposition 3.11.

## Definitions and assumptions

    The specialization order is $x\le_d y$ if and only if $d(x,y)=0$. An ambient complete sublattice contains the supremum and infimum computed in $X$ of every subset of itself, including the empty subset. Nonexpansiveness means $d(Tx,Ty)\le d(x,y)$ for all $x,y\in X$. A double ball with center $c\in X$ and independent nonnegative real radii $r,s$ is $\{z\in X:d(c,z)\le r,\ d(z,c)\le s\}$. The ambient space is $q$-hyperconvex if for every family of such balls satisfying $d(c_i,c_j)\le r_i+s_j$ for every ordered pair $i,j$, the balls have a common point. A set is $q$-admissible in $X$ if it is an intersection of these ambient double balls. Both definitions allow empty families.
