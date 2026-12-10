-- chains.dm — modus ponens chained to the end (rules/Chains.hs), and the theorems of Chains.hp.
dream "chains"
library "MLambda.AI.Logic.Scenes.Asked"

scene "what a claim leads to directly"
  when  call ask "Chains" "Holds(raining); Says(raining, wet_ground); Says(wet_ground, slippery); Says(slippery, be_careful)" "follows" "raining" "reached"
  then  value says "wet_ground"

scene "one assertion and the rule reaches the end of the chain"
  when  call ask "Chains" "Holds(raining); Says(raining, wet_ground); Says(wet_ground, slippery); Says(slippery, be_careful)" "truths" "" "what"
  then  value says "be_careful, raining, slippery, wet_ground"

scene "a chain with no true start concludes nothing"
  when  call ask "Chains" "Says(raining, wet_ground); Says(wet_ground, slippery)" "truths" "" "what"
  then  value says "(nothing)"

scene "and the chain does not run backwards"
  when  call ask "Chains" "Holds(raining); Says(raining, wet_ground); Says(wet_ground, slippery); Says(slippery, be_careful)" "follows" "be_careful" "reached"
  then  value says "(nothing)"

scene "a claim added later is chained from"
  when  call askAfter "Chains" "Holds(raining); Says(raining, wet_ground); Says(wet_ground, slippery); Says(slippery, be_careful)" "Says(be_careful, stay_home)" "truths" "" "what"
  then  value says "be_careful, raining, slippery, stay_home, wet_ground"

scene "Chains.hp has these theorems, in this order"
  when  call claims "Chains"
  then  value says "one_step, two_steps, three_steps, two_steps_found_automatically"

scene "theorem one_step"
  when  call status "Chains" "one_step"
  then  value says "Proved"

scene "theorem two_steps"
  when  call status "Chains" "two_steps"
  then  value says "Proved"

scene "theorem three_steps: the chain is proved for any links at all"
  when  call status "Chains" "three_steps"
  then  value says "Proved"

scene "theorem two_steps_found_automatically"
  when  call status "Chains" "two_steps_found_automatically"
  then  value says "Proved"
