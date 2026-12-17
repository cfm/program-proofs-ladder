import Velvet

namespace Ch01.Ex01_05

method triple (x : Nat) returns (r : Nat)
  requires x % 10 = 0
  ensures r = 3 * x
do
  let y : Nat := x / 2
  return 6 * y

prove_correct triple by
  velvet_vcgen [triple] with finish

end Ch01.Ex01_05
