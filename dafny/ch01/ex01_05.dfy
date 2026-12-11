method Triple(x: int) returns (r: int)
  requires x % 10 == 0
  ensures r == 3 * x
{
  var y := x / 2;
  return 6 * y;
}