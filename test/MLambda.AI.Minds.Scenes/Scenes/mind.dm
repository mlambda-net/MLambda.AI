-- mind.dm — a kitchen robot's state of mind (rules/Mind.hs), and the theorems of Mind.hp.
-- NOW the kettle is on and the cup is dirty. The robot could not see the cup and assumed it clean; it wants tea and has
-- planned for a clean cup.
dream "mind"
library "MLambda.AI.Minds.Scenes.Asked"

scene "it knows only what is true in every world it cannot rule out"
  when  call ask "Mind" "known" "robot; now" "p"
  then  value says "kettle_on"

scene "it believes more than it knows, including something false"
  when  call ask "Mind" "believed" "robot; now" "p"
  then  value says "cup_clean, kettle_on"

scene "it desires what is not yet so"
  when  call ask "Mind" "desired" "robot; now" "p"
  then  value says "cup_clean, kettle_on, tea_made"

scene "and intends only what holds in every world it is committed to"
  when  call ask "Mind" "intended" "robot; now" "p"
  then  value says "cup_clean, kettle_on"

scene "Mind.hp has these theorems, in this order"
  when  call claims "Mind"
  then  value says "what_is_known_is_true_of_this_world, believing_stays_within_knowing, a_wish_is_desired, a_plan_is_intended, what_you_wish_for_you_intend"

scene "theorem what_is_known_is_true_of_this_world"
  when  call status "Mind" "what_is_known_is_true_of_this_world"
  then  value says "Proved"

scene "theorem believing_stays_within_knowing"
  when  call status "Mind" "believing_stays_within_knowing"
  then  value says "Proved"

scene "theorem a_wish_is_desired"
  when  call status "Mind" "a_wish_is_desired"
  then  value says "Proved"

scene "theorem a_plan_is_intended"
  when  call status "Mind" "a_plan_is_intended"
  then  value says "Proved"

scene "theorem what_you_wish_for_you_intend"
  when  call status "Mind" "what_you_wish_for_you_intend"
  then  value says "Proved"
