import Velvet

namespace Ch01.Ex01_01

method triple (x : Nat) returns (r : Nat)
  requires True
do
  let y : Nat := 2 * x
  let r : Nat := x + y
  assert h : r = x * 3
  return r

prove_correct triple by
  velvet_vcgen [triple] with finish

end Ch01.Ex01_01
