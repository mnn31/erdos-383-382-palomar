module

public import Erdos383382

@[expose] public section

namespace Erdos382

theorem erdos_382.variants.width_17 :
    LargestPrimeRepeated 12339873448110272 12339873448110289 :=
  ErdosLean.Erdos382.erdos_382.variants.width_17

end Erdos382

namespace Erdos383

theorem erdos_383.variants.k_eq_13 :
    {p : ℕ | p.Prime ∧ Nat.maxPrimeFac (∏ i ∈ Finset.Icc 0 13, (p ^ 2 + i)) = p}.Nonempty :=
  ErdosLean.Erdos383K13.erdos_383.variants.k_eq_13

end Erdos383
