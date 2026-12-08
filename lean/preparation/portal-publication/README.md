# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Blitvić–Kammoun–Steingrímsson Conjecture 7.1 on maximum permutation packing counts

## Original statement

    Let $K,m,j$ be integers with $K\ge 2$, $1\le m<K$, $2m\le K$, and $j\ge 1$. A pattern $\pi$ is a permutation of $\{1,\ldots,K\}$. Call it compatible if its length-$m$ prefix and suffix are order-isomorphic.
    
    Write $C(\pi,m,j)$ for the number of permutations $\sigma$ of $\{1,\ldots,K+(j-1)(K-m)\}$ such that for every $0\le t<j$ and every $1\le a,b\le K$,
    $$
    \sigma_{t(K-m)+a}<\sigma_{t(K-m)+b}\quad\Longleftrightarrow\quad \pi_a<\pi_b.
    $$
    Additional occurrences at other starting positions are allowed.
    
    The conjecture asserts that for each such triple $(K,m,j)$ there is a compatible pattern $\rho$ with prefix $(1,3,\ldots,2m-1)$ and suffix $(2,4,\ldots,2m)$ such that $C(\pi,m,j)\le C(\rho,m,j)$ for every compatible pattern $\pi$. The middle entries of $\rho$ may be ordered arbitrarily.

## Source or original work

    Natasha Blitvić, Mohammed Slim Kammoun and Einar Steingrímsson, Permutations, Pattern Covers, Posets and Positivity: Part I: Patterns and Posets, arXiv:2610.29846v1 (21 October 2026), DOI 10.48550/arXiv.2610.29846. §7, item 4, Conjecture 7.1, p. 47.

## Definitions and assumptions

    The parameters satisfy $K\ge 2$, $1\le m<K$, $2m\le K$, and $j\ge 1$. For each comparison pattern $\pi$, compatibility means $\pi_a<\pi_b$ if and only if $\pi_{K-m+a}<\pi_{K-m+b}$ for all $1\le a,b\le m$. The prescribed starts are $1+t(K-m)$ for $0\le t<j$.
