# Erdős Problems 383 and 382: two explicit witnesses

- [Erdős Problem 383](https://www.erdosproblems.com/383), `k = 13`: the prime `p = 169638367` is the
  largest prime factor of `∏_{0 ≤ i ≤ 13} (p² + i)`.
- [Erdős Problem 382](https://www.erdosproblems.com/382)(ii), width 17: the largest prime factor
  `111084983` of `∏_{u ≤ m ≤ v} m`, `u = 12339873448110272`, `v = 12339873448110289`, divides the
  product at least twice.

`Challenge.lean` has the statements, `Solution.lean` the proofs (from explicit factorizations, no
`native_decide`). Statements follow
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures).

Proofs and Lean formalization assisted with Claude (Anthropic).

```bash
lake exe cache get
lake build
```

Apache 2.0, see `LICENSE`.
