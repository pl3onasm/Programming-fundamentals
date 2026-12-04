/* file: sol2.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 2
*/

method problem2(a: int, b: int, ghost X: int, ghost Y: int)
  returns (x: int, y: int)
  requires 2*a + b == 5*X + 2*Y
  requires 3*a - b == 5*X - 2*Y
  ensures x == X && y == Y
{ 
    // P: 2*a + b = 5*X + 2*Y ∧ 3*a - b = 5*X - 2*Y
    //   ( add both equalities )
    // 5*a = 10*X  ∧ 3*a - b = 5*X - 2*Y
    // X = a/2 ∧ 3*a - b = 5*X - 2*Y
    //   ( substitute X = a/2 into 2nd equality )
    // X = a/2 ∧ 3*a - b = 5*(a/2) - 2*Y
    // X = a/2 ∧ 2*Y = b - a/2
    // X = a/2 ∧ Y = (b - a/2)/2
  y := (b - a/2)/2;
  x := a/2;
    // Q: x = X ∧ y = Y
}
