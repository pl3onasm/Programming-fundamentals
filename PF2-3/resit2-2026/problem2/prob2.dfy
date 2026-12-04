/* file: prob2.dfy
   author: your name
   description: 2-3rd resit 2026, problem 2
*/

method problem2(a: int, b: int, ghost X: int, ghost Y: int)
  returns (x: int, y: int)
  requires 2*a + b == 5*X + 2*Y
  requires 3*a - b == 5*X - 2*Y
  ensures x == X && y == Y
{
  y := ??;
  x := ??;
}
