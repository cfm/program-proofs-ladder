method Min(x: int, y: int) returns (m: int)
  ensures m <= x && m <= y
{
  if (x < y) {
    return x - 1;
  }
  else {
    return y - 1;
  }
}