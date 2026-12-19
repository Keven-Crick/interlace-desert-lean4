# CircleSharp

Computer-checked witnesses for the sharpness of the 5/16 bound for circle graphs, at seven vertices and at every larger order.

The package `graph-state-rigidity` (version 2.0.0) proves `GraphStateRigidity.circle_separation`: for every graph `G` with `Circle G` and `High G 3`, `16 * c G 0 ≤ 5 * 2^n G`. This project depends on that package unmodified (`lakefile.toml`, `[[require]] path = "../graph-state-rigidity"`), uses only its definitions, and proves

```lean
theorem CircleSharp.circle_sharp_seven :
    ∃ G : Graph, n G = 7 ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G

theorem CircleSharp.circle_sharp_all (m : Nat) (hm : 7 ≤ m) :
    ∃ G : Graph, n G = m ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G
```

that is, equality in `circle_separation` under exactly its hypotheses, at seven vertices (`CircleSharp/Witness.lean`) and at every order m ≥ 7 (`CircleSharp/All.lean`).

The seven-vertex graph is the interlace graph of the chord diagram with chords (0,3), (1,5), (2,9), (4,11), (6,10), (7,12), (8,13) on fourteen points. Circle membership is witnessed by the explicit double-occurrence word `CircleSharp.word` through the package's own `Tour` and `Interlaces`. The count `c G 0 = 40` and the principal nullity 3 at the vertex set {0, 3, 4} are evaluated by `decide +kernel`.

The larger orders use true twins. By `InterlaceDesert.true_twin_double` of the package, adding a true twin of a vertex doubles `c G 0` and keeps every principal nullity. `CircleSharp.circle_twin` shows that a true twin of a vertex u of a circle graph is again a circle graph: in a double-occurrence word, place an endpoint of the new vertex directly after each endpoint of u (`CircleSharp.twinWord`), and check `Tour` and `Interlaces` for the new word. Repeated twins of vertex 0 of the seven-vertex graph give the graphs of `circle_sharp_all`.

The development uses only Init and the required package; it contains no `sorry`, `axiom` or `native_decide`.

To build, place this directory next to `graph-state-rigidity` and run `lake build` and `lake env leanchecker --fresh CircleSharp.All`.
