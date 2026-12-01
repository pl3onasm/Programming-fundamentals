/*  file: prob19.dfy
    author: your name
    description: extra practice in Dafny, 2D-counting, prob19  
    This is exercise 9.21 from the PC reader
*/

include "../../Support/Monotonicity.dfy"
include "../../Support/Math.dfy"

import opened MonotonicityProps
import opened MathSupport          
    
method problem19(h:(nat,nat) -> int, n:nat, c:int)
returns (z:int)
requires Ordered2DNat(h, Asc, Incr)
requires c < h(n,0)
ensures z == ???
{
  /* 
    Given is a function h: ℕ × ℕ → ℤ which is ascending in its first
    argument and increasing in its second argument.
    
    Derive a command sequence T that satisfies the following 
    specification:
      
      const n : ℕ;
      const c : ℤ;
      var   z : ℤ;
      
        {P : c < h(n,0) ∧ Z = #{ (i,j) | h(i,j) = c }}
      T
        {Q : Z = z}
      
    Note that Z (uppercase) is a specification constant, not a program
    variable, whereas z (lowercase) is a program variable. Also note that
    the domain of i and j is not explicitly bounded in the specification.
    From c < h(n,0) and monotonicity in both arguments, it follows that
    all matching points must satisfy i < n. Thus the first coordinate is
    effectively bounded, whereas the second coordinate remains unbounded.

    Hint for termination: consider the remaining semi-infinite strip
    0 ≤ i < x and y ≤ j. A westward move decrements x; a northward move
    increments y. Although y is unbounded in the specification, we can
    construct a single natural-valued variant by measuring the gap to c
    at the fixed first coordinate 0, rather than at (x-1,y). This ensures
    that the variant function remains natural-valued and strictly 
    decreases at each loop iteration.

  */
}
