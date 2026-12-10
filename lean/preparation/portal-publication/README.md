# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for six-column colour arrays (OEIS A233254)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times 6$ arrays $A$ with entries in $\{0,1,2,3,4,5\}$ satisfying the conditions below. Count each array once. Prove or disprove Colin Barker’s empirical ordinary generating function in OEIS A233254.
    
    $$
    \sum_{n\ge 1}a(n)x^n=
    \frac{8x(17-7488x+974848x^2-40108032x^3)}{(1-64x)(1-1600x+368640x^2-21233664x^3)}.
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233254 (6 December 2013), NAME and OFFSET. Colin Barker, FORMULA, second entry (11 October 2018), “Empirical g.f.”

## Definitions and assumptions

    Index rows and columns from $0$ and require $A_{0,0}=0$. The endpoints of each horizontal bond $(i,j)$–$(i,j+1)$ and each antidiagonal bond $(i,j+1)$–$(i+1,j)$ contained in the array must have different values whose sum is not $5$. Vertical and main-diagonal neighbours are unrestricted. Reading row by row from left to right, each occurrence of $2$, $3$, or $4$ must have a strictly earlier $1$, and each occurrence of $3$ must have a strictly earlier $2$. The conditions allow colours to be absent.
    
    In Lean we put $a(0)=0$ and clear the denominator in $\mathbb{Z}[[x]]$. The denominator has degree-zero coefficient $1$, so it is invertible there.
