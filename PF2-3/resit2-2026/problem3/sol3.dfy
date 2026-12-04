/* file: sol3.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 3
*/

method problem3(a: int, b: int, ghost X: int, ghost Y: int)
  returns (p: int, q: int)
  requires X <= 0 && (a == 2*X - 4 || a == 1 - X) && 3*a + b == Y
  ensures p == X && 3*p + q == Y
{
  if a > 0 
  {
      // X ≤ 0 ∧ a = 1 - X ∧ 3*a + b = Y
      // X ≤ 0 ∧ 1 - a = X ∧ 3*a + b = Y
    p := 1 - a;
      // X ≤ 0 ∧ p = X ∧ 3*a + b = Y
      // X ≤ 0 ∧ p = X ∧ 3*p + 3*a + b - 3*p = Y
    q := 3*a + b - 3*p;
      // p = X ∧ 3*p + q = Y
  }

  else 
  {
      // X ≤ 0 ∧ a = 2*X - 4 ∧ 3*a + b = Y
      // X ≤ 0 ∧ a/2 + 2 = X ∧ 3*a + b = Y
    p := a/2 + 2;
      // X ≤ 0 ∧ p = X ∧ 3*a + b = Y
      // X ≤ 0 ∧ p = X ∧ 3*p + 3*a + b - 3*p = Y
    q := 3*a + b - 3*p;
      // p = X ∧ 3*p + q = Y
  }

    // Collect branches
    // Q: p = X ∧ 3*p + q = Y
  
}
