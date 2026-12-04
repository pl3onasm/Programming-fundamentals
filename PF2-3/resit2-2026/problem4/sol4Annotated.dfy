
/* file: sol4Annotated.dfy
   author: David De Potter
   description: 2-3rd resit 2026, solution to problem 4
                with annotations
*/

method problem4(a: nat, b: nat, c: nat)
{
  var x, y, z := a, b, c;

  /*
    Idea:
    We start from three natural numbers a, b, c. The loop
    continues as long as at least one of x, y and z is
    positive, and we want to show that it terminates.

    Unlike in the previous exam (problem 4, exam 2026), the 
    three branches are mutually exclusive: exactly one branch 
    is executed in each iteration. Thus, we need a variant 
    function that strictly decreases in each of the three 
    cases.

    Since decreasing one variable may cause other variables
    to increase, we cannot simply use x + y + z. Instead,
    we construct a weighted sum by considering the branches
    in reverse order, starting with the last one.

    (1) Last case: x = 0 ∧ y = 0

      Here only z changes, and it decreases by 1. We can
      therefore start with z as our variant function:
      decreases z

    (2) Second case: x = 0 ∧ y > 0

      The current variant z increases by 3. However, y
      decreases by 1. By multiplying y by 4, we can
      compensate for the increase in z and still obtain
      a strict decrease of the variant: decreases 4*y + z
      Adding 4*y does not affect the decrease in the last
      case, since y remains unchanged in that branch.

    (3) First case: x > 0 ∧ (x > 0 ∨ y > 0 ∨ z > 0)

      The current variant 4*y + z increases by: 4*2 + 1 = 9

      Since x decreases by 1, we multiply x by 10 to
      compensate for this increase and obtain a strict
      decrease of the entire variant. This gives us:
      decreases 10*x + 4*y + z
      Adding 10*x does not affect the decrease in the
      other two cases, since x remains unchanged there.

    Thus, by working backwards through the three branches,
    we arrive at the variant function 10*x + 4*y + z.

    Termination:
    Since x, y and z are of type nat, all three variables
    are non-negative. The variant is therefore bounded
    below by 0. No explicit invariant is needed for this.

    Every iteration executes exactly one of the branches,
    and in each case the variant decreases by exactly 1:

      - First case:  -10 + 8 + 1 = -1
      - Second case:      -4 + 3 = -1
      - Last case:            -1 = -1

    Hence the loop must terminate.
  */

  while x > 0 || y > 0 || z > 0
    decreases 10*x + 4*y + z
  {
    if x > 0
    {
        // Decrease x by 1, increase y by 2 and z by 1
        // The variant decreases by 10 - 8 - 1 = 1
      x := x - 1;
      y := y + 2;
      z := z + 1;
    }

    else if y > 0
    {
        // Decrease y by 1 and increase z by 3
        // The variant decreases by 4 - 3 = 1
      y := y - 1;
      z := z + 3;
    }

    else
    {
        // Since x = y = 0, the loop guard gives z > 0
        // Decreasing z by 1 decreases the variant by 1
      z := z - 1;
    }
  }

  /* At loop exit:
     The loop guard x > 0 ∨ y > 0 ∨ z > 0 is false.
     Since x, y and z are natural numbers, we have:

        x = 0 ∧ y = 0 ∧ z = 0

     There is no explicit postcondition to prove. 
  */
}
