# Principal nullity and local Pauli checks

**Keven Crick** · [ORCID 0009-0005-1705-5205](https://orcid.org/0009-0005-1705-5205) · kevencrick@icloud.com  
18 December 2026 · Private research note

The binary problem counts nonsingular principal submatrices. The ternary problem counts settings without a deterministic stabilizer parity. A useful common operation is to fix a coordinate and study the remaining face. The first three sections describe Lean theorems. The last section uses separate finite computations.

## 1. The looped interval

All matrices are binary. Let $c_j$ count principal subsets of nullity $j$, including the empty subset, and write $q(x)=\sum_j c_j(x-1)^j$. For a distinguished first vertex the inverse maps are

$$
A=\begin{pmatrix}0&d^T\\d&B\end{pmatrix}
\longmapsto M=B+dd^T,\qquad
d=\operatorname{diag}M,\quad B=M+dd^T.
$$

In Lean, equality of finite matrices means equality on the listed rows for every supported input. This convention removes arbitrary values of the ambient functions off the finite set. The order of the remaining vertices is retained.

For a fixed tail subset $S$, either $d_S$ vanishes on the kernel of $B[S]$ or it cuts that kernel in half. In the first case $d_S$ belongs to the image of $B[S]$ and alternation gives a zero self-pairing. The rank-one update then preserves nullity and bordering raises it by one. In the second case both operations lower nullity by one. In either case the two graph nullities form the unordered pair $\{j,j+1\}$ for $j=\operatorname{null}M[S]$. Hence

$$
q_A(x)=xq_M(x),\qquad c_0(A)=c_0(M),\qquad \max\nu(A)=1+\max\nu(M).
$$

The stronger coefficient identity holds for every integer test function. The included simple-graph theorem now gives $64c_0(M)\le41\cdot2^m$ whenever $\max\nu(M)\ge2$. Equality is attained at each $m\ge6$ by contracting the seven-site family and its true-twin extensions. For those orders the attainable integers strictly between $41\cdot2^m/64$ and $2^{m+1}/3$ are exactly

$$
\left\{\frac{2^{m+1}-2^t}{3}\ \middle|\ t\ge0,\quad t\equiv m+1\pmod2,\quad t+6\le m+1\right\}.
$$

Here $t$ is integral. The delta-matroid formulation uses the matrix representation, with nonsingular principal subsets as feasible sets. No separate abstract exchange-axiom development is needed for these counts.

## 2. A second cliff

Let $M_4(n)$ denote the largest simple-graph count with a principal nullity of at least four. The formal seven-site maximum is **32**. A tight adjacency list in row-mask notation is `[112,48,80,96,71,11,29]`, where bit $i$ denotes column $i$, starting at zero.

The delicate case is a seven-dimensional face with a unique nullity-four point. Its seven neighbors have nullity three. In the case without an all-ones functional pattern, supposing there were just seven such points would leave an isolated triple on each opposite six-face. The resulting square-sum bound is $64+15\cdot4=124$, whereas character orthogonality gives $128$. The signed face identity handles the other case. The proofs are in `Needle` and `Cliff`.

A face containing a nonsingular point can be expressed in graph coordinates centered at that point. The opposite half of a split at a four-check point still has a point of nullity at least three. Thus for $n\ge8$,

$$
M_4(n)\le M_4(n-1)+41\cdot2^{n-8}.
$$

Beyond dimension 15 a second high point is forced. Splitting between two such points gives a smaller graph with at least the same density. These two arguments give the requested $10487/32768$ for $n\ge15$.

**Stronger bound.** Once a high point is unique on a nonempty face that meets nullity zero, it has nullity four and the coordinate functionals are distinct and nonzero. Thus the dimension $d$ is at most 15. Each functional vanishes on seven of the 15 nonzero kernel vectors. Some vector vanishes on at least $\lceil7d/15\rceil$ coordinates and survives every flip among them. This whole subface has zero nonsingular points and codimension at most eight. Peeling off the other halves costs at most $41/128$ of their volume. Induction in the case of two high points gives, at every order,

$$
\frac{c_0}{2^n}\le\frac{41}{128}\left(1-2^{-8}\right)=\frac{10455}{32768}.
$$

The eleven-site rows are `[1264,1888,960,368,1417,331,687,1109,1598,1350,915]`. The first four sites induce the zero matrix. Lean certifies the count $604$, hence density $151/512$. A separate elimination check gives the histogram $(604,983,419,41,1)$. Optimality of the eleven-site witness and sharpness of the stronger bound are unresolved here.

## 3. Three Pauli axes

A frame is an injective linear parametrization $x\mapsto(Xx,Zx)$ of an isotropic binary subspace of dimension $n$ on $n$ sites. These are the unsigned generator data of a pure stabilizer state. Signs affect the fixed parity values and leave their number of independent constraints unchanged. At a site with Pauli label $(u,v)$ the required zero row for settings $X,Y,Z$ is respectively $v,u+v,u$. The compatible kernel has dimension $h(b)$.

For graph states the development also identifies the signed Pauli products satisfying the computational-basis amplitude equation and proves that their maximum independent check count is $h$. The arbitrary-state theorem uses full binary frames. It does not formalize general complex measurement dynamics.

The entire histogram is invariant under local axis permutations with compatible changes of generator coordinates. Lean constructs the equivalence for graph local complementation and puts every frame into graph form. Our variable is shifted. With $Q(t)=\sum_b(t-1)^{h(b)}$, the free count $Q_0=Q(1)$ corresponds to $Q(G,2)$ in the Aigner–van der Holst convention used by Danielsen and Parker. The ABS bivariate polynomial is a distinct construction.

Every axis line has dimensions $j,j,j+1$ in some order. This forces $\sum_b(-2)^{h(b)}=0$ for $n>0$. If the threshold $k\ge1$ occurs, the number of settings with $h\ge k$ is at least

$$3^{\max(0,n+1-2^k)}.$$

At a maximal point of dimension $k$, all free sites act by nonzero functionals. Once there are more than $2^k-1$ sites, two coincide. Changing one and adjusting the other provides a high point in every slice of one coordinate. Induction gives the stated power of three.

**Sharp uniform ceiling.** For $n\ge4$, Lean proves $Q_0/3^n\le44/81$. The four-site path attains equality. A three-face has at most 16 free settings. If it has more than 12, it has just one setting of dimension at least two. More than 44 on a four-face would require that uniqueness in every three-slice. Repeated functionals at a dimension-two point produce a second such point differing in at most two coordinates, a contradiction. A setting of dimension at least three already lowers the four-face cap to 40. Propagating the loss through seven sites, then using three high slices, gives the Lean bound $1184/2187$ from four sites under this extra hypothesis.

## 4. Computer-assisted refinements

The Lean theorem `ternary_reduction` gives, for every $d\le n$, some $d$-site graph with at least the original free fraction. It follows by choosing a largest slice and putting a free setting in graph coordinates. The next table supplies external finite inputs for this reduction.

| Sites | LC classes up to relabeling | Maximum free count | Counts strictly above half |
|---:|---:|---:|:---|
| 1 | 1 | 2 | 2 |
| 2 | 2 | 6 | 6 |
| 3 | 3 | 16 | 16 |
| 4 | 6 | 44 | 44 |
| 5 | 11 | 132 | 132 |
| 6 | 26 | 396 | 372, 396 |
| 7 | 59 | 1096 | 1096 |
| 8 | 182 | 3256 | none |
| 9 | 675 | 9432 | none |
| 10 | not counted | 27744 | none |

The census includes disconnected graphs. Python groups unlabelled graphs using local complementation and nauty canonical labels, then evaluates each representative by elimination on every principal subset with every diagonal toggle. An independent C++ recurrence checks all 268,435,456 labelled graphs at order eight and all smaller positive orders. It splits off the last vertex by deletion, local complementation followed by deletion, and pivot followed by deletion. An isolated vertex doubles the free count and raises the peak by one.

A second C++ calculation adds a vertex with every neighborhood to each smaller LC representative. This covers all classes since a sequence of local complementations on the old sites induces the same transformations on their induced subgraph after extension. It reproduces the distinct histograms through nine sites. At ten sites the 345,600 extensions yield 2,793 distinct histograms. A maximizing graph has graph6 code `I?@XvRqf_`. Direct elimination gives $(27744,24448,6296,540,20,1)$.

Combining the finite data with the reduction gives these sharp **computer-assisted** uniform bounds.

| Domain | Largest free fraction | Equality order |
|---|---:|---:|
| At least eight sites | $3256/6561<1/2$ | 8 |
| At least nine sites | $9432/19683$ | 9 |
| At least ten sites | $27744/59049$ | 10 |
| Peak at least three | $372/729=124/243$ | 6 |
| Peak at least four | $3256/6561$ | 8 |

For the peak rows one compares the restricted small-order maxima with the unrestricted eight-site ceiling, so the reduction need not preserve peak. The finite tables are outside the Lean trust boundary. A kernel proof of these refined constants and the exact optimal fractions at later orders remain open in this package.

## Background and scope

- R. Arratia, B. Bollobás and G. B. Sorkin, [The interlace polynomial of a graph](https://doi.org/10.1016/j.jctb.2004.03.003) (2004) and [A two-variable interlace polynomial](https://arxiv.org/abs/math/0209054) (2004).
- R. Brijder and H. J. Hoogeboom, [Interlace polynomials for multimatroids and delta-matroids](https://arxiv.org/abs/1010.4678).
- M. Hein, J. Eisert and H. J. Briegel, [Multi-party entanglement in graph states](https://arxiv.org/abs/quant-ph/0307130) (2004).
- L. E. Danielsen and M. G. Parker, [Interlace Polynomials: Enumeration, Unimodality, and Connections to Codes](https://arxiv.org/abs/0804.2576), Definition 6 and Tables 1–2. Prior enumeration includes the distinct polynomial counts used for comparison here.
- D. Li and Q. Yan, [A proof of the Arratia–Bollobás–Sorkin conjecture on the interlace polynomial](https://arxiv.org/abs/2612.28130v1), version 1. This concerns the simple-graph spectrum above one third.

This work extends the included InterlaceDesert and GraphStateRigidity arguments. The proof constructions are presented for verification without a claim of first discovery. Historical priority has not been independently exhausted.
