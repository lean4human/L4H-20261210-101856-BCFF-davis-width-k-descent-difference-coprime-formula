# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Davis’s Conjecture 9 on the coprime width-k descent difference formula

## Original statement

    Let $S_n$ be the permutations of $\{1,\ldots,n\}$, written as $\sigma=a_1\cdots a_n$. For $1\le j<n$, define the number of width-$j$ descents by
    $$
    \operatorname{des}_j(\sigma)=\bigl|\{i:1\le i\le n-j,\ a_i>a_{i+j}\}\bigr|.
    $$
    Put
    $$
    G_{n,k}(q)=\sum_{\sigma\in S_n}q^{\operatorname{des}_k(\sigma)-\operatorname{des}_{n-k}(\sigma)}.
    $$
    For $m\ge1$, let $A_m(q)=\sum_{\tau\in S_m}q^{\operatorname{des}_1(\tau)}$ be the ordinary Eulerian polynomial, where the descent count of a one-element permutation is zero. Is it true that for all integers $1\le k<n$ with $\gcd(k,n)=1$,
    $$
    G_{n,k}(q)=nq^{1-k}A_{n-1}(q)
    $$
    as an identity in $\mathbb{Z}[q,q^{-1}]$?

## Source or original work

    Robert Davis, “Width-k Generalizations of Classical Permutation Statistics,” Journal of Integer Sequences 20 (2017), Article 17.6.3. §2, Conjecture 9 and the definition immediately preceding it, printed p. 6 (PDF p. 6). DOI 10.48550/arXiv.1701.04788.

## Definitions and assumptions

    $n,k$ are integers with $1\le k<n$ and $\gcd(k,n)=1$. The indeterminate $q$ is formal, and the identity is in $\mathbb{Z}[q,q^{-1}]$.
