-- agency.dm — the theory the agents extend (rules/Agency.hs): belief is KD45, desire and intention KD, and what is
-- intended is desired. Each theorem of rules/Agency.hp is proved by the kernel as its scene runs.
dream "agency"
library "MLambda.AI.Agent.Scenes.Asked"

scene "Agency.hp has these theorems, in this order"
  when  call claims "Agency"
  then  value says "belief_composes, belief_is_euclidean, belief_reaches_three_deep, what_is_desired_is_intended, a_seeded_desire_is_intended, a_seeded_belief_is_accessible, an_intention_seeded_is_held"

scene "theorem belief_composes: an agent knows what it believes"
  when  call status "Agency" "belief_composes"
  then  value says "Proved"

scene "theorem belief_is_euclidean: and what it does not"
  when  call status "Agency" "belief_is_euclidean"
  then  value says "Proved"

scene "theorem belief_reaches_three_deep"
  when  call status "Agency" "belief_reaches_three_deep"
  then  value says "Proved"

scene "theorem what_is_desired_is_intended"
  when  call status "Agency" "what_is_desired_is_intended"
  then  value says "Proved"

scene "theorem a_seeded_desire_is_intended: in two steps"
  when  call status "Agency" "a_seeded_desire_is_intended"
  then  value says "Proved"

scene "theorem a_seeded_belief_is_accessible"
  when  call status "Agency" "a_seeded_belief_is_accessible"
  then  value says "Proved"

scene "theorem an_intention_seeded_is_held"
  when  call status "Agency" "an_intention_seeded_is_held"
  then  value says "Proved"
