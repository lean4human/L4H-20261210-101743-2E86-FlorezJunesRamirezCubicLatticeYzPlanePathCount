# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Flórez–Junes–Ramírez Conjecture 2 on cubic-lattice paths in the yz-plane

## Original statement

    Let $N_{yz}(k)$ count the paths in $C_3^+(k)$ that lie entirely in the $yz$-plane, so $x(V_r)=0$ for every $0\le r\le k$. Does the following identity hold for every positive integer $k$?
    
    $$N_{yz}(k)=\sum_{i=1}^{k+1}\frac{\binom{2i}{i}\binom{k}{i-1}}{i+1}.$$

## Source or original work

    Rigoberto Flórez, Leandro Junes, and José L. Ramírez, “Further Results on Paths in an n-Dimensional Cubic Lattice,” Journal of Integer Sequences 21 (2018), Article 18.1.2. §6, Conjecture 2, p. 23. The path family is defined in §2, p. 3, and the yz-plane data appear in Table 4 on p. 24.

## Definitions and assumptions

    A length-$k$ path in the cubic lattice $\mathbb Z^3$ starts at the origin and each step is one of $\pm e_x,\pm e_y,\pm e_z$, where $e_x,e_y,e_z$ are the coordinate unit vectors. Let $V_r$ be the vertex after $r$ steps. The family $C_3^+(k)$ consists of these paths with $z(V_r)\ge 0$ for every $1\le r\le k$ and $z(V_k)=0$.

## Source attribution

Authors: Rigoberto Flórez, Leandro Junes, José L. Ramírez

Location: Section 6, Conjecture 2, printed and PDF page 23. Section 2 on page 3 defines the path family. The second row of Table 4 on page 24 lists the proposed values.

Registration kind: `written-result`

Rigoberto Flórez, Leandro Junes, and José L. Ramírez posed Conjecture 2. Deleting the zero first coordinate maps these paths bijectively to the two-dimensional family in their Theorem 13 on page 19, with the original height and length preserved. The theorem and Figure 1 give fourteen paths at length three. The conjectured sum is thirty-six at that length, as in Table 4 on page 24. The fixed Trureturing formalization gives the same counterexample.

Previous manuscript commit: `55cc64e70bb08979d7559394cc05889b4b116e74`

## 中文题面

令 $N_{yz}(k)$ 为 $C_3^+(k)$ 中完全位于 $yz$ 平面内的路径数，也就是每个顶点 $V_r$（$0\le r\le k$）都满足 $x(V_r)=0$ 的路径数。对每个正整数 $k$，下式都成立吗？

$$N_{yz}(k)=\sum_{i=1}^{k+1}\frac{\binom{2i}{i}\binom{k}{i-1}}{i+1}.$$

## Mathematical value

The conjecture asks whether a sum of products of binomial coefficients counts paths lying entirely in the plane spanned by the second and third coordinate axes. The second row of Table 4 identifies the proposed values with terms of integer sequence A002212 at the index one greater than the path length. At length three the actual count is fourteen and the proposed sum is thirty-six.

## 中文价值说明

猜想询问一个含二项式系数的和式能否计数完全位于第二、第三坐标轴所张平面内的路径。表 4 第二行将猜想值对应到整数数列 A002212 中索引比路径长度大一的项。长度三时，实际路径数为十四，猜想中的和为三十六。
