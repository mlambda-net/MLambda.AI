-- theorems.dm — what the kernel proves of the panel (rules/Adjudicator.hp) and of a risk judgement (rules/Risk.hp), as
-- each scene runs.
dream "theorems"
library "MLambda.AI.Actuarial.Scenes.Asked"

scene "Adjudicator.hp has these theorems, in this order"
  when  call claims "Adjudicator"
  then  value says "one_walk_is_enough, a_haggle_is_a_vote, a_haggle_contests_the_purchase, a_buy_is_a_vote"

scene "theorem one_walk_is_enough"
  when  call status "Adjudicator" "one_walk_is_enough"
  then  value says "Proved"

scene "theorem a_haggle_is_a_vote"
  when  call status "Adjudicator" "a_haggle_is_a_vote"
  then  value says "Proved"

scene "theorem a_haggle_contests_the_purchase"
  when  call status "Adjudicator" "a_haggle_contests_the_purchase"
  then  value says "Proved"

scene "theorem a_buy_is_a_vote"
  when  call status "Adjudicator" "a_buy_is_a_vote"
  then  value says "Proved"

scene "Risk.hp has these theorems, in this order"
  when  call claims "Risk"
  then  value says "an_assessed_offer_within_tolerance_is_acceptable, an_acceptable_offer_is_not_also_ruinous, belief_composes, what_is_desired_is_intended, a_seeded_desire_is_intended"

scene "theorem an_assessed_offer_within_tolerance_is_acceptable"
  when  call status "Risk" "an_assessed_offer_within_tolerance_is_acceptable"
  then  value says "Proved"

scene "theorem an_acceptable_offer_is_not_also_ruinous"
  when  call status "Risk" "an_acceptable_offer_is_not_also_ruinous"
  then  value says "Proved"

scene "theorem belief_composes"
  when  call status "Risk" "belief_composes"
  then  value says "Proved"

scene "theorem what_is_desired_is_intended"
  when  call status "Risk" "what_is_desired_is_intended"
  then  value says "Proved"

scene "theorem a_seeded_desire_is_intended"
  when  call status "Risk" "a_seeded_desire_is_intended"
  then  value says "Proved"
