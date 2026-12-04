/* file: sol6.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 6
*/

ghost function f(n: int, k: int): int
  requires k >= 2
  decreases n + k
{
  if n < 2 then n + k
  else if n%3 == 0 then k*f(k, n - 1) + n*k
  else f(k - 1, n)
}

method problem6(a: int, b: int) returns (r: int)
  requires b >= 2
  ensures r == f(a, b)
{
  var n, k, x, y := a, b, 1, 0;

  while n >= 2
    invariant 2 <= k && x*f(n, k) + y == f(a,b)
    decreases n + k
  {
    if n % 3 == 0
    {
      n, k, x, y := k, n-1, x*k, y + x*n*k;
    }

    else
    {
      n, k := k-1, n;
    }
  }

  r := x*(n + k) + y;
}
