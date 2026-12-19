# NineCeiling

**Keven Crick** · Lean 4.37.0 · core library only (`Init`) · Apache-2.0 · version 1.0.0

A companion to the `StabilizerHalfLaw` package, which it uses unmodified as a path dependency. The definitions are those of that package: a pure binary stabilizer frame `F` on `n` sites, and `Q0 F`, the number of the `3^n` local `X`, `Y`, `Z` settings with no readable nonidentity stabilizer element.

## Result

- **`nine_law`:** for every frame on `n ≥ 9` sites, `19683 * Q0 F ≤ 9432 * 3^n`, equivalently `2187 * Q0 F ≤ 1048 * 3^n`.
- **`nine_sharp`:** every 9-site frame has `Q0 F ≤ 9432`, and some 9-site frame has `Q0 F = 9432`.
- **`nine_not_lower`:** the 9-site bound cannot be lowered to 9431.
- **`graph_nine`:** every 9-vertex graph frame has `Q0 ≤ 9432`.
- **`scaled_nine`:** `Q0 F ≤ 9432 * 3^(n-9)` for every frame on `n ≥ 9` sites.
- **`graph_eight_again`:** a consistency instance. The package's own order-8 table gives `Q0 ≤ 3256` for 8-vertex graph frames, the eight-site bound of `StabilizerHalfLaw`.

The value 9432 for nine variables appears in C. Riera, G. Petrides and M. G. Parker, arXiv:cs/0502050, Table II. Here it is certified inside Lean, and it is propagated to every `n ≥ 9` by the reduction `shrink` of the required package.

## Proof

The proof follows the method of `StabilizerHalfLaw` one order higher. The cutoffs at orders `0, …, 9` are `c_d = ⌊9432 / 3^(9-d)⌋`. A face above its cutoff has a slice above the previous cutoff. The package's `Search` and `Moves` lemmas reduce every case to finitely many neighbourhood extensions of the representatives that lie above the cutoffs. Along the way the counts are 1, 1, 1, 2, 2, 3, 5 and 7 representatives at orders 1 to 8. There are 1,792 extensions at order 9, and none of them exceeds 9432.

Each extension, path, relabelling and count is a separate theorem checked by `decide +kernel`. The certificate modules in `NineCeiling/Nine/` and `NineCeiling/Eight/` were emitted by `untrusted/generate_nine.py`. That script is a parametrized copy of the generator of `StabilizerHalfLaw`, and at order 8 it reproduces that package's `Table.lean` byte for byte. **The script is not part of the proof:** Lean checks every emitted row, and nothing in the build imports or runs it.

## Build and check

Place this directory next to an unmodified `StabilizerHalfLaw` directory, then:

```bash
lake build NineCeiling
lake env leanchecker --fresh NineCeiling.Main
```

## Licence

Apache-2.0. See [LICENSE](LICENSE).
