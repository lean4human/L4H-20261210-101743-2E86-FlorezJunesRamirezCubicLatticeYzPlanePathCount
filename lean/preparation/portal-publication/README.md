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
