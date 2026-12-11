method MaxSum(x: int, y: int) returns (s: int, m: int)
  ensures s == x + y
  ensures x >= y ==> m == x
  ensures x < y ==> m == y
{
  s := x + y;
  if (x >= y) {
    m := x;
  } else {
    m := y;
  }
}