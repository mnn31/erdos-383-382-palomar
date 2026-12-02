module

public import Mathlib
public import Mathlib

@[expose] public section

namespace Erdos382

/-- The largest prime factor of $\prod_{u \leq m \leq v} m$ appears with exponent at least $2$
(copied from `FormalConjectures/ErdosProblems/382.lean`). -/
def LargestPrimeRepeated (u v : ℕ) : Prop :=
  1 ≤ u ∧ u ≤ v ∧ 2 ≤ v ∧
    Nat.maxPrimeFac (∏ m ∈ Finset.Icc u v, m) ^ 2 ∣ ∏ m ∈ Finset.Icc u v, m

end Erdos382
