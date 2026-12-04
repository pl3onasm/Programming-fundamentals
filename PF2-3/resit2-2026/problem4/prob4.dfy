/* file: prob4.dfy
   author: your name
   description: 2-3rd resit 2026, problem 4
   NOTE: The expression in the DECREASES clause must be integer
   valued, so you are not allowed to make use of a lexicographic 
   ordering, like for example x, y, z
*/

method problem4(a: nat, b: nat, c: nat) 
{
  var x, y, z := a, b, c;

  while x > 0 || y > 0 || z > 0
    decreases ????
  {
    if x > 0 
    {
      x := x - 1;
      y := y + 2;
      z := z + 1;
    } 
    
    else if y > 0 
    {
      y := y - 1;
      z := z + 3;
    } 
    
    else 
    {
      z := z - 1;
    }
  }
}
