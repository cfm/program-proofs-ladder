import Velvet

namespace Ch01.Ex01_06

method _min (x y : Nat) returns (r : Nat)
  ensures r ≤ x
  ensures r ≤ y
do
  return min x y

prove_correct _min by
  velvet_vcgen [_min] with finish

end Ch01.Ex01_06
