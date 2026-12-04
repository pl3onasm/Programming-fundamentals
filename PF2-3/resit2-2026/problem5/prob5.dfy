/* file: prob5.dfy
   author: your name
   description: 2-3rd resit 2026, problem 5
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
  // Implement yourself.
  // You are required to use a while loop with an invariant!
}
