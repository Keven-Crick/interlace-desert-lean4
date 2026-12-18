# Changelog

## 2.0.0 (18 December 2026)

Concept doi:10.5281/zenodo.25393742. This version supersedes 1.0.0 (doi:10.5281/zenodo.25393743).

- **Contains v1.0.0 unchanged.** The library `InterlaceDesert/` is the complete v1.0.0 development: all 18 modules are byte-identical to v1.0.0, and the 19 v1.0.0 theorems remain in `InterlaceDesert.Solution`.
- **New library `GraphStateRigidity/`.** It has 10 modules and 48 main declarations.
  - A Pauli and stabilizer model of the graph state of a simple graph.
  - Local X/Z measurement settings, their deterministic parities and the identification of the checks of a setting with a binary principal kernel.
  - The count of correlation-free settings as $q_N(G;1)$, in substance due to Riera and Parker (doi:10.1007/11779360_31; see also arXiv:0804.2576).
  - The 41/128 ceiling, now under the hypothesis that some principal nullity is at least three. In 1.0.0 the hypothesis was $c_3>0$.
  - The multiplicity bound for every threshold.
  - The classification of the band below one third, with the count $\lfloor d/2\rfloor-2$ now formal (`exact_desert`).
  - The 5/16 ceiling for circle graphs and a non-circle graph attaining 41/128 at every order $d\ge7$. Sharpness of 5/16 is computational at $n=7$ only.
  - Parity and modulo-4 rules for the nonsingular principal submatrices of $A+I$.
- **Unchanged.** The licence (Apache-2.0), the toolchain (Lean 4.37.0, core library only) and the author.

## 1.0.0 (18 December 2026)

doi:10.5281/zenodo.25393743. *A sharp 41/128 threshold for the vertex-nullity interlace polynomial*: 18 modules, 19 main theorems.
