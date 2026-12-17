import Velvet

namespace Ch01.Ex01_03

method triple (x : Nat) returns (r : Nat)
  requires True
  ensures r = 3 * x
do
  let y : Nat := 2 * x
  return x + y

prove_correct triple by
  velvet_vcgen [triple] with finish

method caller returns (t : Nat)
do
  let t ← triple 18
  assert h : t < 100
  return t

prove_correct caller by
  velvet_vcgen [caller] with finish

end Ch01.Ex01_03
