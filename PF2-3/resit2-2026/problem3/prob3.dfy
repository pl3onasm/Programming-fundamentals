/* file: prob3.dfy
   author: your name
   description: 2-3rd resit 2026, problem 3
*/

method problem3(a: int, b: int, ghost X: int, ghost Y: int)
  returns (p: int, q: int)
  requires X <= 0 && (a == 2*X - 4 || a == 1 - X) && 3*a + b == Y
  ensures p == X && 3*p + q == Y
{
  // implement yourself
}
