/* file: sol4.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 4
*/

method problem4(a: nat, b: nat, c: nat) 
{
  var x, y, z := a, b, c;

  while x > 0 || y > 0 || z > 0
    decreases 10*x + 4*y + z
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
