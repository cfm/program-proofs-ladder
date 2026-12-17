import Velvet

namespace Ch01.Ex01_07

structure MaxSum where
  s : Nat
  m : Nat
deriving Repr

method maxSum (x y : Nat) returns (r : MaxSum)
  requires True
  ensures r.s = x + y
  ensures x ≥ y → r.m = x
  ensures x < y → r.m = y
do
  return ⟨x + y, max x y⟩

prove_correct maxSum by
  velvet_vcgen [maxSum] with finish

end Ch01.Ex01_07
