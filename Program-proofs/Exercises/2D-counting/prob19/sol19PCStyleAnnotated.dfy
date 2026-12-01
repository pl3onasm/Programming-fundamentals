/*  file: sol19PCStyleAnnotated.dfy
    author: David De Potter
    description: extra practice in Dafny, 2D-counting,
    solution to prob19, with annotations
    This is exercise 9.21 from the PC reader

    NOTE: This solution follows the PC-style proof method described
    in the general note on proof styles (see the README in the
    Exercises folder)
    Assuming constant time per evaluation of h, the running time is
    O(n + maximum(0, c - h(0,0))).
*/

include "../../Support/Monotonicity.dfy"
include "../../Support/Math.dfy"

import opened MonotonicityProps
import opened MathSupport 

ghost function F(h:(nat,nat) -> int, x:nat, y:nat, n:nat, c:int): nat
requires Ordered2DNat(h, Asc, Incr)
requires x <= n
decreases x + maximum(0, c - h(0,y))
{
    // We want to find a recursive definition of F that we can use to
    // derive T. We define F as follows:
    //   F(h,x,y,n,c) = #{ (i,j) | 0 ≤ i < x ∧ y ≤ j ∧ h(i,j) = c }
    //
    // That is, F(h,x,y,n,c) counts the number of points satisfying 
    // h(i,j) = c in the current semi-infinite strip with horizontal range 
    // [0,x) and vertical range [y,∞). When this function is initially 
    // called as F(h,n,0,n,c), it counts the number of matching points in 
    // the full semi-infinite strip given by: 0 ≤ i < n ∧ 0 ≤ j.

    // Base case: if x = 0, then the semi-infinite strip is empty and there  
    // are no points to count.
    //
    // Recursive case: in this case, we want to reduce the search space by
    //   - incrementing y (moving north)
    //   - decrementing x (moving west)

    // What happens if we decrement x? 
    //   F(h,x,y,n,c) 
    //   = #{ (i,j) | 0 ≤ i < x ∧ y ≤ j ∧ h(i,j) = c }
    //      ( split the set into two disjoint subsets: i = x-1 and i < x-1 )
    //   = #{ (i,j) | 0 ≤ i < x-1 ∧ y ≤ j ∧ h(i,j) = c } 
    //      + #{ (x-1,j) | y ≤ j ∧ h(x-1,j) = c }
    //      ( apply definition of F to the first subset )
    //   = F(h,x-1,y,n,c) + #{ (x-1,j) | y ≤ j ∧ h(x-1,j) = c }
    //      ( h is increasing in its second argument, so (x-1,y) is minimal 
    //        in its column. If we assume h(x-1,y) ≥ c, then the only  
    //        possible matching point in this column is (x-1,y) itself.
    //        So we count it if it matches, and otherwise we discard the 
    //        entire column, as h(x-1,j) > c for all j > y. )
    //   = F(h,x-1,y,n,c) + ord(h(x-1,y) == c)

    // What happens if we increment y?
    //   F(h,x,y,n,c)
    //   = #{ (i,j) | 0 ≤ i < x ∧ y ≤ j ∧ h(i,j) = c }
    //      ( split the set into two disjoint subsets: j = y and j > y )
    //   = #{ (i,y) | 0 ≤ i < x ∧ h(i,y) = c } 
    //      + #{ (i,j) | 0 ≤ i < x ∧ y < j ∧ h(i,j) = c }
    //      ( rewrite the second subset to match the definition of F )
    //   = #{ (i,y) | 0 ≤ i < x ∧ h(i,y) = c } 
    //      + #{ (i,j) | 0 ≤ i < x ∧ y+1 ≤ j ∧ h(i,j) = c }
    //   = #{ (i,y) | 0 ≤ i < x ∧ h(i,y) = c } + F(h,x,y+1,n,c)
    //      ( h is ascending in its first argument, so (x-1,y) is maximal 
    //        in its row. If we assume h(x-1,y) < c, then there can be no 
    //        matching point in this row, as h(i,y) ≤ h(x-1,y) < c for all  
    //        i < x. Hence we can discard the entire row and move north. )
    //   = F(h,x,y+1,n,c)
  if x == 0 then
    0
  else if h(x-1,y) < c then
    F(h,x,y+1,n,c)
  else
    ord(h(x-1,y) == c) + F(h,x-1,y,n,c)
}

method problem19(h:(nat,nat) -> int, n:nat, c:int)
returns (z:int)
requires Ordered2DNat(h, Asc, Incr)
requires c < h(n,0)
ensures z == F(h,n,0,n,c)
{
    // Initialization to establish J before the loop.
    // P: F(h,n,0,n,c) = Z
    //    ( arithmetic )
    // 0 + F(h,n,0,n,c) = Z
  var x:nat := n;
  var y:nat := 0;
  z := 0;
    // J: z + F(h,x,y,n,c) = Z

  while x > 0
    invariant x <= n
    invariant z + F(h,x,y,n,c) == F(h,n,0,n,c)
    decreases x + maximum(0, c - h(0,y))
  /*
    * From c < h(n,0), monotonicity in the first argument, and
    monotonicity in the second argument, it follows that all matching
    points must satisfy i < n. Indeed, if n ≤ i, then

      c < h(n,0) ≤ h(i,0) ≤ h(i,j),

    and so h(i,j) ≠ c. The search can thus use n as the initial right
    boundary. This is reflected in the invariant x ≤ n.

    * The second coordinate is unbounded, so we cannot simply count
    down from a fixed upper bound on y supplied by the specification.
    However, we can use the strict increase of h in its second
    argument to obtain a single arithmetic variant.

    * If we measure the gap to c at (x-1,y), moving west may increase
    that gap by more than 1. Adding it to x therefore need not yield
    a decreasing expression. Instead, we measure the gap at the
    south-western corner (0,y), whose first coordinate is fixed.
    The remaining gap to c at the south-western corner is given by
    maximum(0, c - h(0,y)).

    So we choose as variant function: vf = x + maximum(0, c - h(0,y)).

    Both summands are nonnegative integers, so vf is bounded below by 0.
    To show that vf decreases, distinguish the two possible moves:

      - Moving west: x decreases by 1 and y remains unchanged.
        Since the gap does not depend on x, vf decreases by exactly 1.

      - Moving north: x remains unchanged and y increases by 1.
        This move is made only if h(x-1,y) < c. Since h is ascending
        in its first argument, h(0,y) ≤ h(x-1,y) < c. Thus the old
        gap (c - h(0,y)) is positive. Since h is increasing in its 
        second argument, h(0,y) < h(0,y+1), and hence the new gap is 
        strictly smaller (possibly 0). Therefore vf strictly decreases.
  */
  {
      // J ∧ B ∧ vf = V
      // z + F(h,x,y,n,c) = Z ∧ x > 0
      //   ∧ x + maximum(0, c - h(0,y)) = V
      //   ( V is a specification constant denoting the old value
      //     of the variant. To apply the recursive definition of F,
      //     we distinguish the two cases based on h(x-1,y). )

    if h(x-1,y) < c
    {
        // z + F(h,x,y,n,c) = Z ∧ x > 0 ∧ h(x-1,y) < c
        //   ∧ x + maximum(0, c - h(0,y)) = V
        //   ( apply definition of F )
        // z + F(h,x,y+1,n,c) = Z
        //   ∧ x + maximum(0, c - h(0,y)) = V
        //   ( h is ascending in its first argument, so
        //     h(0,y) ≤ h(x-1,y) < c. Thus the old gap,
        //     maximum(0, c - h(0,y)), is positive.
        //     Since h is increasing in its second argument,
        //     h(0,y) < h(0,y+1). The new gap is therefore
        //     strictly smaller, even if it becomes 0. )
      assert h(0,y) <= h(x-1,y);
      assert h(0,y) < h(0,y+1);
      assert maximum(0, c - h(0,y+1)) < maximum(0, c - h(0,y));
        // z + F(h,x,y+1,n,c) = Z ∧ x + maximum(0, c - h(0,y+1)) < V
        //   ( increment y; x remains unchanged )
      y := y + 1;
        // z + F(h,x,y,n,c) = Z
        //   ∧ x + maximum(0, c - h(0,y)) < V
    }

    else
    {
        // z + F(h,x,y,n,c) = Z ∧ x > 0 ∧ h(x-1,y) ≥ c
        //   ∧ x + maximum(0, c - h(0,y)) = V
        //   ( apply definition of F )
        // z + ord(h(x-1,y) == c) + F(h,x-1,y,n,c) = Z
        //   ∧ x + maximum(0, c - h(0,y)) = V
      z := z + ord(h(x-1,y) == c);
        // z + F(h,x-1,y,n,c) = Z
        //   ∧ x + maximum(0, c - h(0,y)) = V
        //   ( prepare for decrementing x; y stays unchanged,
        //     so the gap stays unchanged as well. Since x > 0,
        //     x-1 is nonnegative and the variant decreases by 1. )
        // z + F(h,x-1,y,n,c) = Z ∧ x-1 + maximum(0, c - h(0,y)) < V
      x := x - 1;
        // z + F(h,x,y,n,c) = Z
        //   ∧ x + maximum(0, c - h(0,y)) < V
    }

      // Collect branches:
      // z + F(h,x,y,n,c) = Z ∧ x + maximum(0, c - h(0,y)) < V
      // J ∧ vf < V
      //   ( J is preserved, and the variant function decreases )
  }

    // J ∧ ¬B
    // z + F(h,x,y,n,c) = Z ∧ x = 0
    //   ( apply base case of F )
    // z + 0 = Z 
    // Q: z = Z
}
