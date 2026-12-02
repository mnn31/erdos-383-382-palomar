module

public import Mathlib

/-!
# Erdős Problems 383 and 382: two explicit witnesses

* Problem 383, `k = 13`: there is a prime `p` such that the largest prime factor of
  `∏_{0 ≤ i ≤ 13} (p² + i)` is `p` itself (witness `p = 169638367`).
* Problem 382(ii), width 17: the largest prime factor of `∏_{u ≤ m ≤ v} m` with
  `u = 12339873448110272`, `v = 12339873448110289` appears with exponent at least 2.

The statements are those proposed for `FormalConjectures/ErdosProblems/383.lean` and `382.lean` in
google-deepmind/formal-conjectures (PRs #8239 and #8241). `Nat.maxPrimeFac` is Mathlib's; it agrees
with the formal-conjectures definition on every natural number.
-/

@[expose] public section

namespace Erdos382

/-- The largest prime factor of `∏_{u ≤ m ≤ v} m` appears with exponent at least `2`. -/
def LargestPrimeRepeated (u v : ℕ) : Prop :=
  1 ≤ u ∧ u ≤ v ∧ 2 ≤ v ∧
    Nat.maxPrimeFac (∏ m ∈ Finset.Icc u v, m) ^ 2 ∣ ∏ m ∈ Finset.Icc u v, m

/-- An interval of width `17` whose largest prime factor is repeated. -/
theorem erdos_382.variants.width_17 :
    LargestPrimeRepeated 12339873448110272 12339873448110289 := by
  sorry

end Erdos382

namespace Erdos383

/-- A prime `p` such that `p` is the largest prime factor of `∏_{0 ≤ i ≤ 13} (p² + i)`. -/
theorem erdos_383.variants.k_eq_13 :
    {p : ℕ | p.Prime ∧ Nat.maxPrimeFac (∏ i ∈ Finset.Icc 0 13, (p ^ 2 + i)) = p}.Nonempty := by
  sorry

end Erdos383
