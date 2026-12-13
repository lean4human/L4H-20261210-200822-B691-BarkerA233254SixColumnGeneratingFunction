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

## Source attribution

Authors: Colin Barker

Location: In revision eight of OEIS A233254, the second entry in the Formula section gives the empirical generating function contributed by Colin Barker on 11 October 2018. The Name section describes the arrays and the Offset section starts the count at height one.

R. H. Hardin defined and tabulated the sequence in 2013. Colin Barker contributed the empirical generating function on 11 October 2018. Trureturing proves the identity for all heights in the cited theorem. Comparing coefficients gives the equivalent fourth-order recurrence with the initial values in the same OEIS entry.

Previous manuscript commit: `bf8fc2a719cea3470c0229fba0183a10e03caa23`

## 中文题面

对每个正整数 $n$，令 $a(n)$ 为满足下述条件、元素取自 $\{0,1,2,3,4,5\}$ 的 $n\times 6$ 数组 $A$ 的数目。每个数组计数一次。证明或否证 Colin Barker 在 OEIS A233254 中给出的经验普通生成函数。

$$
\sum_{n\ge 1}a(n)x^n=
\frac{8x(17-7488x+974848x^2-40108032x^3)}{(1-64x)(1-1600x+368640x^2-21233664x^3)}.
$$

## 中文假设

行列从 $0$ 开始编号，要求 $A_{0,0}=0$。数组内每条水平边 $(i,j)$–$(i,j+1)$ 和每条反对角边 $(i,j+1)$–$(i+1,j)$ 的两端取值必须不同，且和不等于 $5$。竖直边与主对角边的两端取值不受限制。按逐行从左到右的顺序读取时，每次出现 $2$、$3$ 或 $4$ 之前都必须出现过 $1$，每次出现 $3$ 之前也必须出现过 $2$。每个数组的左上角必为零。右侧相邻格必为一，因为该格的颜色不能为零或五，且颜色二、三、四均须在一之后首次出现。颜色二至五可以缺席。

Lean 中令 $a(0)=0$，并在 $\mathbb{Z}[[x]]$ 中清去分母。分母的零次项系数为 $1$，因此在该环中可逆。
