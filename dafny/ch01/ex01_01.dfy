// NB. Dafny's "int has no upper bound"
// (https://dafny.org/latest/DafnyRef/DafnyRef#sec-newtypes).
method Triple(x: int) returns (r: int) {
  var y := 2 * x;
  r := x + y;
  assert r == 3 * x;
}