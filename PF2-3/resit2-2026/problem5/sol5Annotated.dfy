/* file: sol5Annotated.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 5
                with annotations
*/

ghost function f(n: nat): int
{
    // Returns the nth value of the sequence f
  if n < 2 then n + 1
  else 2*f(n - 1) + f(n - 2)
}

ghost function fProd(n: nat): int
{
    // Returns the product of f(1), ..., f(n):
    //   fProd(n) = Π_{i=1}^{n} f(i)
  if n <= 0 then 1 else f(n)*fProd(n - 1)
}

method problem5(n: nat) returns (x: int, p: int)
  ensures x == f(n) && p == fProd(n)
{
  var k, y: int;

  /*  Idea:
      The function f is defined by a linear recurrence
      of order 2:
        f(n) = 2*f(n-1) + f(n-2) for n ≥ 2
        with base cases f(0) = 1 and f(1) = 2

      We want to compute both f(n) and the product
      of f(1), ..., f(n) in an efficient, non-recursive
      way. That is, we want to compute:
        x = f(n) and p = fProd(n) = Π_{i=1}^{n} f(i)

      For this, we iterate with a counter k, maintaining
      at the **start of each loop iteration**:
          • k = how many terms we have already
                multiplied into p
          • p = product of f(1), ..., f(k),
                i.e. p = fProd(k)
          • x = f(k), y = f(k+1)

      Thus, at each loop entry we have:
          (p, x, y, k) = (fProd(k), f(k), f(k+1), k)

      Inside the loop body, we perform these steps:
          (1) multiply p by f(k+1) (which is y), so that
              p becomes fProd(k+1)
          (2) shift (x, y) forward by 1 using
              the recurrence for f, turning
                (f(k), f(k+1)) into (f(k+1), f(k+2))
              using f(k+2) = 2*f(k+1) + f(k)
          (3) increment k, so that at the end of the
              iteration the invariant holds again for
              this new k

      When k reaches n, x will equal f(n) and p will
      equal fProd(n).

      We initialize as follows:
          k = 0
          x = f(0) = 1
          y = f(1) = 2
          p = fProd(0) = 1

      So the invariant holds at the start.
  */

  p, k, x, y := 1, 0, 1, 2;

  while k < n
    invariant 0 <= k <= n && x == f(k) && y == f(k+1)
              && p == fProd(k)
  {
      // Step (1) : multiply p by f(k+1) (which is y) to
      //   incorporate f(k+1) into the running product p
    p := y*p;

      // Step (2) : shift (x,y) forward by 1
      //   using f's recurrence
    x, y := y, 2*y + x;

      // Step (3) : increment k
    k := k + 1;
  }

  /* Loop exit: k ≥ n and 0 ≤ k ≤ n ⇒ k = n

     The invariant gives:
       x = f(k) = f(n)
       p = fProd(k) = fProd(n)

     Hence, the postcondition holds.
  */
}
