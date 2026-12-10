-- theorems.dm — rules/Policy.hp, judged by the prover as each scene runs: axiom D, what an obligation means at an
-- ideal, what flying does to time, and the norms the Moffatt case turns on.
dream "theorems"
library "MLambda.AI.Airline.Scenes.Asked"

scene "every seeded situation has an ideal"
  when  call status "Policy" "every_seeded_situation_has_an_ideal"
  then  value says "Proved"

scene "what a policy obliges holds wherever things are ideal"
  when  call status "Policy" "what_a_policy_obliges_holds_wherever_things_are_ideal"
  then  value says "Proved"

scene "doing what a policy forbids is a violation"
  when  call status "Policy" "doing_what_a_policy_forbids_is_a_violation"
  then  value says "Proved"

scene "two steps are later"
  when  call status "Policy" "two_steps_are_later"
  then  value says "Proved"

scene "flying leaves the trip flown two moments on"
  when  call status "Policy" "flying_leaves_the_trip_flown_two_moments_on"
  then  value says "Proved"

scene "a bereavement fare asked for after flying is forbidden"
  when  call status "Policy" "a_bereavement_fare_asked_for_after_flying_is_forbidden"
  then  value says "Proved"

scene "so granting it anyway is a violation"
  when  call status "Policy" "so_granting_it_anyway_is_a_violation"
  then  value says "Proved"

scene "a cancellation by the airline obliges a refund"
  when  call status "Policy" "a_cancellation_by_the_airline_obliges_a_refund"
  then  value says "Proved"

scene "and every theorem in the file has a scene here"
  when  call claims "Policy"
  then  value says "every_seeded_situation_has_an_ideal, what_a_policy_obliges_holds_wherever_things_are_ideal, doing_what_a_policy_forbids_is_a_violation, two_steps_are_later, flying_leaves_the_trip_flown_two_moments_on, a_bereavement_fare_asked_for_after_flying_is_forbidden, so_granting_it_anyway_is_a_violation, a_cancellation_by_the_airline_obliges_a_refund"
