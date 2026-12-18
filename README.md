# Graph-state parity checks, circle graphs and closed adjacency

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25394269.svg)](https://doi.org/10.5281/zenodo.25394269) · **Zenodo (PDF + archive):** [10.5281/zenodo.25394269](https://zenodo.org/records/25394269) (Concept DOI: [10.5281/zenodo.25393742](https://doi.org/10.5281/zenodo.25393742)) · **Writeup:** [kevencrick.com/p/interlace-desert-lean4/](https://kevencrick.com/p/interlace-desert-lean4/)

**Keven Crick** · [ORCID 0009-0005-1705-5205](https://orcid.org/0009-0005-1705-5205)
Lean 4.37.0 · core library only (`Init`) · Apache-2.0 · version 2.0.0

**Version 2.0.0 supersedes version 1.0.0 (doi:10.5281/zenodo.25393743) of this concept (doi:10.5281/zenodo.25393742).** It is an expanded Lean project. Its `InterlaceDesert/` library is the complete v1.0.0 development, with all 18 modules byte-identical to v1.0.0, and the new `GraphStateRigidity/` library builds on it. See [CHANGELOG.md](CHANGELOG.md).

## Results

Let $G$ be a simple graph on $n$ vertices with binary adjacency matrix $A$. Write $d(S)=\dim\ker A[S]$ over $\mathbb F_2$, $c_j=|\{S:d(S)=j\}|$ and $q_N(G;x)=\sum_S(x-1)^{d(S)}$, so $c_0=q_N(G;1)$. The empty principal matrix counts as nonsingular. Put $r=\dim\ker(I+A)$ and $B(n,r)=(2^n-(-1)^n(-2)^r)/3$.

Consider the graph state $|G\rangle$, whose computational amplitudes are proportional to $(-1)^{e(b)}$, where $e(b)$ is the parity of the number of edges induced by $b$. A **setting** measures $X$ on a vertex set $S$ and $Z$ on the rest. A parity of outcomes is **deterministic** if it is constant on every possible outcome. A setting is **correlation-free** if no nonempty set of outcomes has a deterministic parity.

- **Checks are principal kernels.**
  - The deterministic parities of the setting $S$ correspond bijectively to $\ker A[S]$. There are exactly $2^{d(S)}$ signed checks, the identity included (`check_count`, `deterministic_iff`, `measurement_iff`).
  - A setting supports $k$ independent checks iff $k\le d(S)$ (`independent_iff`).
  - The correlation-free settings are counted by $c_0$ (`free_eq`, `correlation_free`).
- **Multiplicity.** If some setting supports $k$ independent checks, then at least $2^{\max(0,n-(2^k-1))}$ settings do (`multiplicity`).
- **Ceiling.** If some setting supports three independent checks, equivalently some principal nullity is at least three, then $128\cdot\#\{\text{correlation-free settings}\}\le41\cdot2^n$ (`ceiling`, `seen_iff`). For every $d\ge7$ there is a graph of order $d$ that attains $41\cdot2^{d-7}$ (`sharp`).
- **The band below one third.** For $d\ge7$, `exact_desert` states:
  - `(candidates d).Nodup ∧ (candidates d).length = d/2-2 ∧ ∀ m : Int, m ∈ candidates d ↔ 41*2^d < 128*m ∧ 3*m < 2^d ∧ ∃ G : Graph, n G = d ∧ free G = m`
  - Here `candidates d` lists $B(d,t)=(2^d-2^t)/3$ for $t\equiv d\pmod 2$, $0\le t\le d-6$ (`candidate_formula`).
  - So the attainable counts strictly between $41\cdot2^{d-7}$ and $2^d/3$ are exactly these $\lfloor d/2\rfloor-2$ distinct values. In v2.0.0 this count is a formal statement.
- **Circle graphs.** The package defines circle graphs as interlace graphs of double-occurrence words (`Circle`, `interval_rule`).
  - **Ceiling:** under the same three-check hypothesis, a circle graph has $16\,c_0\le5\cdot2^n$. For $n\ge7$ this means at most $40\cdot2^{n-7}$ correlation-free settings (`circle_separation`, `circle_state`, `obstruction`).
  - **Separation:** for every $d\ge7$ there is a graph of order $d$ that attains $41\cdot2^{d-7}$ and is not a circle graph (`sharp_non_circle`).
  - **Sharpness of 5/16 is computational, not formal.** It rests on the $n=7$ chord diagram with endpoint pairs $(0,3),(1,5),(2,9),(4,11),(6,10),(7,12),(8,13)$, whose interlace graph has histogram $(40,62,24,2)$. This value was checked by the author's enumeration of all 135,135 pairings of 14 points and re-checked by the verifying lab. No sharpness theorem for circle graphs is among the formal statements.
- **Closed adjacency.** Let $\operatorname{ns}$ be the number of nonsingular principal submatrices of $A+I$.
  - $\operatorname{ns}$ is even iff $A$ is singular (`closed_parity`), and at odd order $\operatorname{ns}$ is even (`closed_odd`).
  - At even order $\operatorname{ns}\not\equiv2\pmod 4$ (`closed_even`; see also `closed_principal`).
- **The Pauli layer.** The package proves:
  - the Pauli group laws in the normal form $i^k X^xZ^z$ (`mul_assoc`, `pauli_group`, `commutation`);
  - the generators $K_v=X_v Z^{N(v)}$ (`gen_commute`, `gen_square`, `K_generator`);
  - the products $K_x=(-1)^{e(x)}X^xZ^{Ax}$ (`K_form`, `K_zero`, `K_add`, `amplitude`);
  - that the stabilizer of $|G\rangle$ is exactly $\{K_x\}$ (`K_stabilizes`, `stabilizer`, `faithful`);
  - a measurement semantics through unnormalized Hadamards (`had_twice`, `outcome_exists`).

## Prior work and credits

- **Flat spectra.** The identity "correlation-free {X,Z} settings = $q_N(G;1)$" is in substance due to C. Riera and M. G. Parker, *One and two-variable interlace polynomials: a spectral interpretation*, LNCS 3969 (2006) 397–411, doi:10.1007/11779360_31. As L. E. Danielsen and M. G. Parker, *Interlace polynomials: enumeration, unimodality and connections to codes*, arXiv:0804.2576, put it, $q(G,1)$ counts flat spectra of the graph state with respect to a set of local transforms. `free_eq` is a formal proof of this statement in the {X,Z} setting language.
- **Graph-state stabilizers and Pauli measurements.** These follow M. Hein, J. Eisert and H. J. Briegel, *Multi-party entanglement in graph states*, arXiv:quant-ph/0307130, and M. Hein, W. Dür, J. Eisert, R. Raussendorf, M. Van den Nest and H.-J. Briegel, *Entanglement in graph states and its applications*, arXiv:quant-ph/0602096. Local Clifford equivalence and local complementation are due to M. Van den Nest, J. Dehaene and B. De Moor, arXiv:quant-ph/0308151.
- **The interlace polynomial through GF(2) nullities and isotropic systems.** See:
  - M. Aigner and H. van der Holst, *Interlace polynomials*, Linear Algebra Appl., doi:10.1016/j.laa.2003.06.010;
  - A. Bouchet, *Isotropic systems*, European J. Combin., doi:10.1016/S0195-6698(87)80027-6, and *Graphic presentations of isotropic systems*, J. Combin. Theory Ser. B, doi:10.1016/0095-8956(88)90055-x;
  - J. A. Ellis-Monaghan and I. Sarmiento, *Isotropic systems and the interlace polynomial*, arXiv:math/0606641, and *Distance hereditary graphs and the interlace polynomial*, arXiv:math/0604088 (Corollary 4.14).
- **Interlace polynomial and true twins.** R. Arratia, B. Bollobás and G. B. Sorkin, *The interlace polynomial of a graph*, arXiv:math/0209045. Proposition 38 is the clique-replacement (true-twin) identity used for sharpness.
- **Values above one third.** D. Li and Q. Yan, *A proof of the Arratia–Bollobás–Sorkin conjecture on the interlace polynomial*, arXiv:2612.28130v1.
  - Theorems 2 and 4 and Corollary 12 cover the spectrum above one third, the rank-dependent gap and its equality case.
  - The parity criterion of the inherited v1 library is a corollary of their Lemma 6 and Proposition 7.
- **The evaluation at −1.** P. N. Balister, B. Bollobás, J. Cutler and L. Pebody, *The interlace polynomial of graphs at −1*, Eur. J. Combin. 23(7) (2002) 761–767, doi:10.1006/eujc.2002.0602.
- **Earlier records by the author.**
  - doi:10.5281/zenodo.25393743 (v1.0.0 of this concept), whose 41/128 threshold and band results are reused here.
  - doi:10.5281/zenodo.25390478 (concept doi:10.5281/zenodo.25390477), for the hole $J_n-2$, $n\ge8$.
- **Closed adjacency.** The parity statement `closed_parity` follows from the classical expansion of $\det(I+M)$ in principal minors. `closed_odd` is immediate.
- **What is new here.** The following are not stated in arXiv:2612.28130, arXiv:0804.2576 or doi:10.1007/11779360_31; priority unassessed:
  - the 41/128 ceiling and its sharpness in the correlation-free-setting language;
  - the 5/16 ceiling for circle graphs and the separation `sharp_non_circle`;
  - the classification of the band below one third;
  - the multiplicity bound;
  - `closed_even`.
- **Prior formalizations.** No prior Lean 4 formalization of the correlation-free Pauli-setting count of graph states, its 41/128 and 5/16 ceilings or the band classification was found in dated searches of GitHub and Palomar (December 18, 2026); absence of a hit does not establish global priority.

## Definitions

The definitions are in [InterlaceDesert/Defs.lean](InterlaceDesert/Defs.lean) (graphs, kernels, counts; unchanged from v1.0.0) and [GraphStateRigidity/Model.lean](GraphStateRigidity/Model.lean).

- **Pauli.** A `Pauli` is the normal form $i^{\mathrm{lo}+2\,\mathrm{neg}}X^xZ^z$ with binary masks. `mul` adds the masks and carries the phase $z\cdot x'$.
- **Generators.** `gen G i` is $X_iZ^{N(i)}$. `K G x` is the product of the generators selected by $x$.
- **Edge parity and stabilization.** `edges G V b` is the parity of the edges induced by $b$. `stabilizes G p` says that $p$ fixes the unnormalized state $\sum_b(-1)^{e(b)}|b\rangle$.
- **Checks.** A `Check` for a setting is a stabilizing Pauli that has no $Z$ part at $X$ sites and no $X$ part at $Z$ sites.
- **Measurement.** `measured` applies an unnormalized Hadamard at each $X$ site to the amplitude table. `Deterministic` asks for a constant parity on its support.
- **Counts.** `Indep`, `many` and `free` count independent check families and correlation-free settings. `Setting G` is a function on the vertex positions.
- **Circle graphs.** `Tour` and `Interlaces` describe a double-occurrence word and its interlace graph. `ClosedNS` and `ns` describe the closed system $A+I$.

## Lean statements

There are 48 main declarations, namespace `GraphStateRigidity`:

`mul_assoc`, `pauli_group`, `commutation`, `gen_commute`, `gen_square`, `K_form`, `K_zero`, `K_add`, `K_generator`, `amplitude`, `K_stabilizes`, `stabilizer`, `faithful`, `principal`, `measurable_iff`, `check_bijection`, `y_free`, `parity_check`, `outcome_faithful`, `check_closed`, `had_twice`, `measurement_iff`, `outcome_exists`, `deterministic_iff`, `independent_iff`, `expand_support`, `read_expand`, `expand_read`, `settings_complete`, `seen_iff`, `multiplicity`, `free_iff`, `free_eq`, `ceiling`, `sharp`, `interval_rule`, `circle_separation`, `obstruction`, `closed_odd`, `closed_even`, `candidate_formula`, `exact_desert`, `circle_state`, `sharp_non_circle`, `closed_parity`, `correlation_free`, `check_count`, `closed_principal`.

The development has 28 modules and 3,764 lines: 18 inherited `InterlaceDesert` modules and 10 `GraphStateRigidity` modules, with 283 theorems in total. The only kernel computations are five `decide +kernel` checks on one explicit seven-vertex graph, inherited unchanged from v1.0.0. The 19 v1.0.0 theorems remain available in `InterlaceDesert.Solution`.

## Build and check

Use the pinned toolchain (`leanprover/lean4:v4.37.0`). The package has no Lake dependencies.

```bash
sha256sum -c SHA256SUMS
lake build GraphStateRigidity.Solution
lake env leanchecker --fresh GraphStateRigidity.Solution
```

## Verification

These sources were checked on 18 December 2026 with the pinned Lean 4.37.0 release on x86_64 and aarch64, in an independent lab run. The run used the original package, which also contains a separate statement file.

- **Build.** `lake build GraphStateRigidity.Solution` exits 0 with no warnings on both architectures.
- **Axioms.** `#print axioms` was run for each of the 48 declarations. Each reports only `propext`, `Classical.choice` and `Quot.sound`; seven of them use only `propext` and `Quot.sound`. The sets are identical on both architectures.
- **Kernel replay.** `lake env leanchecker --fresh GraphStateRigidity.Solution` exits 0 on both architectures.
- **Statements.** All 112 declarations of the separate statement file, 48 theorem statements and 64 definitions, appear verbatim in these sources.
- **False statements are rejected.** All 28 deliberately false variants fail to check. Examples:
  - 40/128 in place of 41/128;
  - 4/16 in place of 5/16 for circle graphs;
  - the wrong sign of $K_x$;
  - the band length $d/2-1$;
  - the closed counts modulo 2 and 4.
- **Altered definitions are rejected.** All 14 altered definitions break the proof. Examples:
  - a generator without its $Z$ part;
  - a double-counted edge parity;
  - swapped $X/Z$ roles;
  - a wrong Hadamard sign;
  - a tour without the double-occurrence condition;
  - a closed system without the identity.
- **Automated mutations.** A further automated run made 123 mutations across the nine `GraphStateRigidity` proof modules (every module except the definitions file `Model.lean`). 120 fail to check. The three that check change only an auxiliary counting helper inside `Circle.lean`, or drop an unused hypothesis of an internal lemma, and change no stated result.
- **Independent checks of the definitions.** A separate re-implementation by the lab confirmed the definitions on 60 random graphs of order at most 5: $K_x$ fixes the state with sign $(-1)^{e(x)}$ and not with the opposite sign, and the correlation-free count equals $c_0$.

## Licence

Apache-2.0. See [LICENSE](LICENSE).

---

## Manuscript & Fail-Closed Verification

- **Manuscript:** `latex/main.pdf` (sources in `latex/main.tex`, `latex/references.bib`, `latex/main.bbl`, Version `v2.0.0`, Apache-2.0)
- **Fail-Closed Verification:** `python3 -IB repro/verify_all.py` (add `--lake /path/to/lake` for live build and `leanchecker --fresh`)
