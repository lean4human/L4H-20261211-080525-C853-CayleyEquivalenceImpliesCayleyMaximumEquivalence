# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Cayley equivalence imply Cayley-max-equivalence?

## Original statement

    For each nonnegative integer $r$, write $[r]=\{1,\ldots,r\}$, with $[0]=\varnothing$. A Cayley permutation is a word of positive integers whose set of letters is $[k]$ for some $k\ge 0$. Its maximum letter is $k$, with the empty word assigned maximum zero.
    
    A word $w=w_1\cdots w_n$ contains the pattern $p=p_1\cdots p_m$ if there are positions $1\le a_1<\cdots<a_m\le n$ such that for every $1\le i<j\le m$,
    $$
    (w_{a_i}<w_{a_j}\iff p_i<p_j)
    \qquad\text{and}\qquad
    (w_{a_i}=w_{a_j}\iff p_i=p_j).
    $$
    The word avoids $p$ if it does not contain $p$. Let $\mathrm{Cay}(p)[n]$ be the set of length-$n$ Cayley permutations avoiding $p$, and let $\mathrm{Cay}_k(p)[n]$ be the subset with maximum letter exactly $k$.
    
    Is it true that for every $m\ge 0$ and every pair of length-$m$ Cayley patterns $p,q$,
    $$
    \left(\forall n\ge 0,\quad |\mathrm{Cay}(p)[n]|=|\mathrm{Cay}(q)[n]|\right)
    \quad\Longrightarrow\quad
    \left(\forall n,k\ge 0,\quad |\mathrm{Cay}_k(p)[n]|=|\mathrm{Cay}_k(q)[n]|\right)?
    $$

## Source or original work

    Giulio Cerbai, Anders Claesson, Dana C. Ernst, and Hannah Golab. Pattern-avoiding Cayley permutations via combinatorial species. Australasian Journal of Combinatorics, volume 94, issue 2, 2026, pages 267 to 299. Section Eight, Conjecture Eight dot Six, printed page 295.

## Definitions and assumptions

    The patterns $p$ and $q$ are Cayley permutations of the same length. The hypothesis is equality of the total avoidance counts at every host length $n\ge 0$, with all maximum letters included in each total.
