/* file: sol5.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 5
*/

ghost function f(n: nat): int
{
  if n < 2 then n + 1
  else 2*f(n - 1) + f(n - 2)
}

ghost function fProd(n: nat): int
{
  if n <= 0 then 1 else f(n)*fProd(n - 1)
}

method problem5(n: nat) returns (x: int, p: int)
  ensures x == f(n) && p == fProd(n)
{
  var k, y: int;

  p, k, x, y := 1, 0, 1, 2;

  while k < n
    invariant 0 <= k <= n && x == f(k) && y == f(k+1)
              && p == fProd(k)
  {
    p := y*p;
    x, y := y, 2*y + x;
    k := k + 1;
  }
}
