-- counting.dm — arithmetic of the integers, computed by the kernel: Counting.hp, with `axioms []`. There is no engine.
dream "counting"
library "MLambda.AI.Logic.Scenes.Asked"

scene "Counting.hp has these theorems, in this order"
  when  call claims "Counting"
  then  value says "adding_then_taking_away, doubling_is_adding_twice, the_square_of_a_sum, halfway_between, at_most_composes, a_strict_step_survives, four_steps_compose"

scene "theorem adding_then_taking_away"
  when  call status "Counting" "adding_then_taking_away"
  then  value says "Proved"

scene "theorem doubling_is_adding_twice"
  when  call status "Counting" "doubling_is_adding_twice"
  then  value says "Proved"

scene "theorem the_square_of_a_sum"
  when  call status "Counting" "the_square_of_a_sum"
  then  value says "Proved"

scene "theorem halfway_between"
  when  call status "Counting" "halfway_between"
  then  value says "Proved"

scene "theorem at_most_composes"
  when  call status "Counting" "at_most_composes"
  then  value says "Proved"

scene "theorem a_strict_step_survives"
  when  call status "Counting" "a_strict_step_survives"
  then  value says "Proved"

scene "theorem four_steps_compose"
  when  call status "Counting" "four_steps_compose"
  then  value says "Proved"
