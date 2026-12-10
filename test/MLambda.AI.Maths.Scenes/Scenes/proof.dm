-- proof.dm — the laws the CAS spent, proved rather than assumed (rules/Maths.hp).
-- THREE GRADES OF CERTAINTY: Demonstrate searches and may not find; Proof checks the steps it is handed; the kernel judges
-- the .hp's theorems as the scene runs.
dream "proof"
library "MLambda.AI.Maths.Scenes.Asked"

scene "the derivative of x squared is two x by the product rule"
  when  call kernelSays "deriv_of_x_squared"
  then  value says "Proved"

scene "the product rule is usable on its own"
  when  call kernelSays "the_product_rule_is_usable"
  then  value says "Proved"

scene "a constant has no slope"
  when  call kernelSays "a_constant_has_no_slope"
  then  value says "Proved"

scene "demonstrate searches for the steps"
  when  call demonstrated "Algebra" "theorem t : x · 1 + 0 = x"
  then  value says "theorem t : x · 1 + 0 = x by rw [unit, zero]"

scene "and the proof checker accepts what the search wrote"
  when  call checkedAfterSearch "Algebra" "theorem t : x · 1 + 0 = x"
  then  value says "[unit, zero]"

scene "a search that runs out of room says so instead of answering"
  when  call demonstrated "Algebra" "theorem t : tan(x) = x"
  then  value contains "not found"
