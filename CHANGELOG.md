# Changelog

## 3.0.0
- Adds the StabilizerRigidity package (26 declarations) as `packages/stabilizer-rigidity/`.
- Adds the StabilizerHalfLaw package (9 declarations) as `packages/stabilizer-half-law/`.
- The version 2.0.0 tree (InterlaceDesert and GraphStateRigidity, 67 declarations) is included byte-identically as `packages/graph-state-rigidity/`.
- Adds the companion project CircleSharp (2 declarations) as `packages/circle-sharp/`: equality in the 5/16 circle-graph bound at seven vertices and at every larger order, requiring `packages/graph-state-rigidity/` unmodified.
- Adds the companion project ChainCeiling (6 declarations) as `packages/chain-ceiling/`: a parametric chain ceiling for graphs with a principal nullity at least four, requiring the StabilizerRigidity package unmodified.
- Adds the companion project NineCeiling (7 declarations) as `packages/nine-ceiling/`: the nine-site bound 9432/19683 for every n ≥ 9, requiring the StabilizerHalfLaw package unmodified.
- Includes the Extras target of StabilizerHalfLaw (3 declarations; F_3 principal-determinant counts) as `packages/stabilizer-half-law/Extras/`, checked on its own.
- Adds `repro/verify_all.py`, which checks all 120 declarations, building and replaying each project and the Extras target separately.

## 2.0.0
- doi:10.5281/zenodo.25394269. See `packages/graph-state-rigidity/CHANGELOG.md`.

## 1.0.0
- doi:10.5281/zenodo.25393743.
