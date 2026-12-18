# A sharp 41/128 threshold for the vertex-nullity interlace polynomial

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25393743.svg)](https://doi.org/10.5281/zenodo.25393743) · **Zenodo (PDF + archive):** [10.5281/zenodo.25393743](https://zenodo.org/records/25393743) (Concept DOI: [10.5281/zenodo.25393742](https://doi.org/10.5281/zenodo.25393742)) · **Writeup:** [kevencrick.com/p/interlace-desert-lean4/](https://kevencrick.com/p/interlace-desert-lean4/)

**Keven Crick** · [ORCID 0009-0005-1705-5205](https://orcid.org/0009-0005-1705-5205)
Lean 4.37.0 · core library only (`Init`) · Apache-2.0 · version 1.0.0

## Result

Let $G$ be a simple graph on $n\ge1$ vertices with binary adjacency matrix $A$. For a vertex subset $S$, write $f(S)$ for the nullity of the principal submatrix $A[S]$ over $\mathbb F_2$. Let $c_j$ be the number of subsets with $f(S)=j$, and let $q_N(G;x)=\sum_S(x-1)^{f(S)}$. The empty principal matrix counts as nonsingular, so $q_N(G;1)=c_0$. Put $r=\dim\ker(I+A)$, $B(n,r)=(2^n-(-1)^n(-2)^r)/3$ and $J_n=B(n,0)$.

- **Ceiling.** If $c_3>0$, then $128\,c_0\le 41\cdot2^n$. No restriction on $n$ is needed (`spectral_desert_41_128`).
  - Since one toggle changes a principal nullity by at most one, $c_3>0$ is equivalent to "some principal nullity is at least three". This equivalence is a written step and is not one of the formal statements.
- **Sharpness.** For every $d\ge7$ there is a graph of order $d$ with $c_0=41\cdot2^{d-7}$, $c_3=2^{d-7}$ and no principal nullity of four or more (`sharp_41_128`).
- **The band below one third.** For $n\ge7$ the values of $c_0$ strictly between $41\cdot2^{n-7}$ and $2^n/3$ are exactly the numbers $(2^n-2^t)/3$ with $0\le t\le n-6$ and $t\equiv n\pmod 2$. Necessity and realization are separate formal statements:
  - `desert_candidates (G : Graph) (hn : 7 ≤ n G) (l : 41 * 2^n G < 128 * q G 1) (u : 3 * q G 1 < 2^n G) : ¬High G 3 ∧ q G 1 = B (n G) (r G) ∧ r G % 2 = n G % 2 ∧ r G + 6 ≤ n G`
  - `desert_attainment (d t : Nat) (a : t%2 = d%2) (b : t+6 ≤ d) : ∃ G : Graph, n G = d ∧ r G = t ∧ q G 1 = B d t ∧ 41 * 2^d < 128 * q G 1 ∧ 3 * q G 1 < 2^d`
  - Counting the admissible $t$ gives $\lfloor n/2\rfloor-2$ distinct values. Distinct $t$ give distinct values. This count is a written step and is not itself a formal statement.
  - For example, order 7 has only 42, and order 12 has 1344, 1360, 1364 and 1365; here $1344=B(12,6)$.
- **Holes.** For $n\ge9$ no graph has $c_0\in\{J_n-2,\ J_n-4,\ J_n-6\}$ (`three_holes`). The value $J_n-2$ is already known to be missing for $n\ge8$, including $n=8$, from DOI 10.5281/zenodo.25390478.
- **Deficit.** If some principal nullity is at least three, then $2^n\le 64\,(B(n,r)-c_0)$ (`exponential_deficit`). For $n\ge9$, a principal nullity of at least four forces $B(n,r)-c_0\ge8$ (`second_hole_unconditional`).
- **Multiplicity.** At a maximum nullity $k\ge1$, $c_k\ge2^{\max(0,n+1-2^k)}$ and $c_k\ge2^{\lfloor(n-1)/(2^k-1)\rfloor}$ (`kernel_mult`). At maximum three, $c_3\ge2^{n-7}$, and $c_3\ge4$ for $n\ge9$ (`exact_multiplicity`, `four_triples`).
- **Identities.** The package also proves:
  - the evaluation $q_N(G;-1)=(-1)^n(-2)^r$ (`signed_evaluation`);
  - the parity balance (`parity_balance`);
  - the identity $c_0=B(n,r)-\sum_{j\ge3}\alpha_jc_j$ (`master_identity`);
  - the parity criterion $c_0\equiv J_n\pmod 2\iff r=0$ (`parity_nullity`);
  - true-twin doubling of every $c_k$ and of $q_N$ (`true_twin_double`);
  - the kernel-functional lemmas (`kernel_functionals`, `even_count`).

## Prior work and credits

- **Li and Yan.** D. Li and Q. Yan, *A proof of the Arratia–Bollobás–Sorkin conjecture on the interlace polynomial*, arXiv:2612.28130v1.
  - Their Theorems 2 and 4 determine every value of $c_0/2^n$ above $1/3$ and give the rank-dependent gap. The identity $c_0=B(n,r)$ for graphs with no principal nullity of three or more is the equality case of their Theorem 4, and Corollary 12 gives the largest value below $1/3$.
  - Their rank parameter is $\operatorname{rank}(I+A)=n-r$.
  - `parity_nullity` is a corollary of their Lemma 6 and Proposition 7.
- **True-twin doubling.** This is the clique-replacement identity of R. Arratia, B. Bollobás and G. B. Sorkin, *The interlace polynomial of a graph*, Proposition 38 (arXiv:math/0209045). See also J. A. Ellis-Monaghan and I. Sarmiento, *Distance hereditary graphs and the interlace polynomial*, Corollary 4.14 (arXiv:math/0604088).
- **The evaluation at −1.** This is due to P. N. Balister, B. Bollobás, J. Cutler and L. Pebody, *The interlace polynomial of graphs at −1*, Eur. J. Combin. 23(7) (2002) 761–767, doi:10.1006/eujc.2002.0602.
- **The hole J_n − 2 for n ≥ 8.** This is in Keven Crick, *The Arratia-Bollobás-Sorkin Interlace Spectrum and the Largest Missing Value Below One Third*, doi:10.5281/zenodo.25390478 (concept doi:10.5281/zenodo.25390477). That record is a separate Lean development of arXiv:2612.28130, and no code is shared.
- **What is not stated in arXiv:2612.28130** (priority unassessed for each):
  - the 41/128 ceiling and its sharpness;
  - the characterization of the band between $41\cdot2^{n-7}$ and $2^n/3$;
  - the multiplicity bounds;
  - the exponential deficit;
  - the holes $J_n-4$ and $J_n-6$ for $n\ge9$.
- **Prior formalizations.** No prior Lean 4 formalization of the 41/128 threshold or the band classification for the vertex-nullity interlace polynomial was found in dated searches of GitHub and Palomar (December 18, 2026); absence of a hit does not establish global priority.
- **Author's census.** The author separately enumerated all unlabeled graphs of orders 7 to 10 with nauty `geng`. That census is the author's own computation and is not part of this record. No theorem depends on it.

## Definitions

The definitions are in [Defs.lean](InterlaceDesert/Defs.lean).

- **Graph.** A `Graph` has a duplicate-free list `V` of natural-number vertices and an $\mathbb F_2$-linear map `A` on Boolean vectors. Its quadratic form vanishes on vectors supported on `V`. On `V` this is exactly a symmetric zero-diagonal binary matrix, so every finite simple graph has such an encoding. Values outside `V` are never read.
- **Principal kernel.** For a subset mask $s$, `ker G s` lists the vectors supported on $s$ with $(Ax)_i=0$ for $i\in s$. This is the principal kernel extended by zero.
- **Closed kernel.** `rad G` is $\ker(I+A)$.
- **Nullities.** `nul` and `r` are base-two logarithms of the kernel sizes. `nullity_counts` proves that the sizes are exactly $2^{\texttt{nul}}$ and $2^{r}$.
- **Counts.** `c G k` counts subsets of nullity $k$. `q G x` is $q_N(G;x)$ at an integer $x$. `B`, `J`, `alpha` and `delta` are as above.
- **Height.** `High G k` means that some principal nullity is at least $k$.
- **The order-7 graph.** `sevenA` is the complete graph on $0,\dots,6$ with edges $03,04,16,23,26,46$ removed. Its histogram is $(41,63,23,1)$.

## Lean statements

All 19 declarations are in [Solution.lean](InterlaceDesert/Solution.lean), namespace `InterlaceDesert`:

`nullity_counts`, `signed_evaluation`, `parity_balance`, `master_identity`, `parity_nullity`, `kernel_functionals`, `even_count`, `kernel_mult`, `true_twin_double`, `seven_vertex`, `sharp_41_128`, `exact_multiplicity`, `four_triples`, `exponential_deficit`, `second_hole_unconditional`, `three_holes`, `spectral_desert_41_128`, `desert_candidates`, `desert_attainment`.

The development has 18 modules, 2,219 lines and 180 theorems. The only kernel computations are five `decide +kernel` checks on the seven-vertex graph, covering its 128 subsets. The seven-vertex ceiling itself is proved combinatorially, with no enumeration of graphs.

## Build and check

Use the pinned toolchain (`leanprover/lean4:v4.37.0`). The package has no Lake dependencies.

```bash
sha256sum -c SHA256SUMS
lake build InterlaceDesert.Solution
lake env leanchecker --fresh InterlaceDesert.Solution
```

## Verification

These sources were checked on 18 December 2026 with the pinned Lean 4.37.0 release on x86_64 and aarch64 in an independent lab run. The run used the original package, which also contains a separate statement file.

- **Build.** `lake build InterlaceDesert.Solution` exits 0 with no warnings on both architectures.
- **Axioms.** `#print axioms` for each of the 19 declarations reports only `propext`, `Classical.choice` and `Quot.sound`. The sets are identical on both architectures.
- **Kernel replay.** `lake env leanchecker --fresh InterlaceDesert.Solution` exits 0 on both architectures.
- **Statements.** Every declaration of the separate statement file appears verbatim in these sources: 19 theorem statements and all definitions. Its definitions are byte-identical to `Defs.lean`.
- **False statements are rejected.** All 21 deliberately false variants of the 19 statements fail to check. Examples:
  - 40 in place of 41;
  - $c_2>0$ in place of $c_3>0$;
  - $t+4\le d$ in place of $t+6\le d$;
  - the parity hypothesis removed;
  - the holes at order 8.
- **Altered definitions are rejected.** All 14 altered definitions break the proof. Examples:
  - a swapped principal-kernel test;
  - the closed kernel without the identity;
  - a wrong sign in $B$ or $J$;
  - a penalty starting at four;
  - an altered true-twin map or seven-vertex graph.
- **Automated mutations.** A further automated run of 104 mutations of the statements and hypotheses in `Solution`, `Stairs`, `Master`, `Seven`, `Induction` and `Deficit` gave 104 rejected and 0 surviving.
- **Definitions cross-check.** An independent re-implementation of the definitions agreed with direct $\mathbb F_2$ computation on 240 random graphs of order at most 6, and on 30 true-twin extensions.

## Licence

Apache-2.0. See [LICENSE](LICENSE).

---

## Manuscript & Fail-Closed Verification

- **Manuscript:** `latex/main.pdf` (sources in `latex/main.tex`, `latex/references.bib`, `latex/main.bbl`, Version `v1.0.0`, Apache-2.0)
- **Fail-Closed Verification:** `python3 -IB repro/verify_all.py` (add `--lake /path/to/lake` for live build and `leanchecker --fresh`)
