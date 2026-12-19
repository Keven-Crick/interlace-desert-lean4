# ChainCeiling

**Keven Crick** · Lean 4.37.0 · core library only (`Init`) · Apache-2.0 · version 1.0.0

A short companion to the `StabilizerRigidity` package. Its definitions and statements are those of `InterlaceDesert` and `StabilizerRigidity`. It uses that package unmodified, as a path dependency.

## Result

For a simple graph $G$ on $n$ vertices, $c_0(G)$ is the number of vertex subsets whose principal adjacency submatrix over $\mathbb F_2$ is nonsingular. `High G 4` says that some principal nullity is at least four.

**Parametric chain ceiling (`chain_ceiling`).** Suppose
- $7 \le n_0 \le 15$, $0 \le M$ and $128M \le 41\cdot 2^{n_0}$;
- every graph of order $n_0$ with `High G 4` has $c_0 \le M$.

Then every graph $G$ with `High G 4`, of any order, satisfies

$$32768\,c_0(G) \le b(n_0,M,15)\cdot 2^{n}.$$

Here $b(n_0,M,\cdot)$ starts at $M$ at order $n_0$ and adds $41\cdot 2^{k-7}$ from order $k$ to order $k+1$, up to order $15$.

The proof combines four theorems from `StabilizerRigidity` and `InterlaceDesert`:
- `one_step_four` for orders $n_0 < k \le 15$;
- `split_above_fifteen` for orders above $15$;
- `true_twin_double` for orders below $n_0$;
- `empty_face_cliff` for the empty vertex set.

**Instances.**
- `ceiling_from_seven`: the base $M_4(7)\le 32$ is `seven_maximum`, proved in `StabilizerRigidity`. It gives $32768\,c_0 \le 10487\cdot2^n$ at every order. This matches the constant of `second_cliff_c4`.
- `ceiling_from_eleven`: under the hypothesis that every order-$11$ graph with `High G 4` has $c_0 \le 604$, every graph with `High G 4` has $32768\,c_0 \le 10444\cdot 2^n$.
- `ceiling_from_twelve`: under the hypothesis that every order-$12$ graph with `High G 4` has $c_0 \le 1208$, every graph with `High G 4` has $32768\,c_0 \le 10392\cdot 2^n$.

**Anti-vacuity.** `base_eleven_tight`: the order-$11$ base cannot be lowered to $603$, because `witness_604` attains $604$. `witness_in_bracket`: `witness_604` satisfies $9664\cdot2^{n}\le 32768\,c_0\le 10444\cdot 2^{n}$.

The order-$11$ and order-$12$ bases are hypotheses, not proved here. Each is a finite statement about graphs of a fixed order. The order-$11$ value $604$ is attained by `witness_604`.

## Build and check

Place this directory next to an unmodified `StabilizerRigidity-Lean437` directory.

```bash
lake build ChainCeiling
lake env leanchecker --fresh ChainCeiling
```

## Licence

Apache-2.0. See [LICENSE](LICENSE).
