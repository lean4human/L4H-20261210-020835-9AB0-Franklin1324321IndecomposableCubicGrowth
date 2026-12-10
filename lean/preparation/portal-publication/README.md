# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the count of sum-indecomposable 132- and 4321-avoiders grow cubically?

## Original statement

    Let $a_n=|S_n^{\ast}(132,4321)|$ be the number of permutations of length $n$ that avoid both $132$ and $4321$ and are indecomposable under the direct sum. Does $a_n$ grow on the order of $n^3$?
    
    More precisely, do there exist positive real numbers $c,C$ and a positive integer $N$ for which the following bounds hold for every integer $n\ge N$?
    $$
    c n^3\le a_n\le C n^3.
    $$

## Source or original work

    Atli Fannar Franklín, Pattern avoiding permutations enumerated by inversions, Discrete Mathematics & Theoretical Computer Science 27:1, Permutation Patterns 2024 #5 (2025), arXiv:2410.07467v4. §1, printed and PDF p. 2, lines 100–103 of the fixed text. Franklín writes that “experimental results suggest” that $S_n^{\ast}(132,4321)$ “grows like” $n^3$. The notation is defined on p. 2, lines 74–78, and the direct sum on p. 1, lines 29–37.

## Definitions and assumptions

    Write a length-$n$ permutation of $\{1,\ldots,n\}$ as $\pi_1\cdots\pi_n$. It avoids the classical pattern $132$ if there are no $i<j<k$ with $\pi_i<\pi_k<\pi_j$, and it avoids $4321$ if there are no $i<j<k<\ell$ with $\pi_i>\pi_j>\pi_k>\pi_\ell$.
    
    A permutation is sum-indecomposable if it cannot be expressed as a direct sum of two nonempty permutations. Equivalently, there is no $k$ with $1\le k<n$ for which $\{\pi_1,\ldots,\pi_k\}=\{1,\ldots,k\}$.
