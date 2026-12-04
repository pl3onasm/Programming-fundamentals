/* file: sol6Annotated.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 6
                with annotations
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
  /*
    Idea:
    We want to evaluate f(a,b) iteratively. We start with
    n = a and k = b and update both arguments according to
    the recurrence until we reach the base case n < 2.

    The supplied loop invariant is:

        2 ≤ k ∧ x*f(n, k) + y = f(a,b)

    Intuitively:
      - x is a scaling factor for the remaining call f(n,k)
      - y accumulates all the terms added by the recurrence

    Initially, (n,k,x,y) = (a,b,1,0), so the invariant
    holds at the start, since b >= 2 and:

        1*f(a,b) + 0 = f(a,b)

    To preserve the invariant when we update n and k, we
    need to update the coefficients x and y accordingly.
    Since the loop guard gives n >= 2, we distinguish
    between the two recursive cases of f.

    CASE 1: n % 3 = 0
      Then: f(n,k) = k*f(k,n-1) + n*k

      Plugging this into the invariant gives:
      x*f(n,k) + y
        = x*(k*f(k,n-1) + n*k) + y
        = (x*k)*f(k,n-1) + (y + x*n*k)

      So the new arguments and coefficients become:
      n' = k,    k' = n-1,
      x' = x*k,  y' = y + x*n*k

      We also need to preserve k ≥ 2. Since n ≥ 2 and
      n is divisible by 3, we have n ≥ 3, so k' ≥ 2.

    CASE 2: n % 3 ≠ 0
      Then: f(n,k) = f(k-1,n)

      Plugging this into the invariant gives:
      x*f(n,k) + y
        = x*f(k-1,n) + y

      So the new arguments and coefficients become:
      n' = k-1,  k' = n,
      x' = x,    y' = y

      In this case only n and k need to be updated.
      Since n ≥ 2, we again have k' ≥ 2.

    In both cases we use a parallel assignment, so that
    all right-hand sides refer to the old values of the
    variables.

    Termination:
      We use the same variant as in the definition of f,
      namely n + k. The invariant gives k ≥ 2, and the
      guard gives n ≥ 2, so the variant is non-negative
      whenever the loop body is entered.

      In the first case, the new value of the variant is:
        k + (n-1) = n + k - 1

      In the second case, the new value of the variant is:
        (k-1) + n = n + k - 1

      Thus, the variant decreases by 1 in every iteration.
      Therefore, the loop must terminate.
  */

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

  /*
    At loop exit, we have n < 2, so f(n,k) = n + k.
    Substituting this into the invariant yields:

      f(a,b) = x*f(n,k) + y
             = x*(n + k) + y

    Thus, by using active finalization we obtain the
    required postcondition.
  */

  r := x*(n + k) + y;
}
