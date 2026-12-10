-- knowledge.dm — alice glanced at the door; bob checked it (rules/Knowledge.hs), and the theorems of Knowledge.hp.
-- At `home` the door is unlocked; `locked_home` is the same with it locked. alice cannot tell them apart and settled on
-- locked; bob tried the handle.
dream "knowledge"
library "MLambda.AI.Minds.Scenes.Asked"

scene "alice believes the door is locked"
  when  call ask "Knowledge" "believed" "alice; home" "p"
  then  value says "locked"

scene "but she does not know it, because it is not so"
  when  call ask "Knowledge" "known" "alice; home" "p"
  then  value says "(nothing)"

scene "her belief is a false belief, and the engine can say so"
  when  call ask "Knowledge" "mistaken" "alice; home" "p"
  then  value says "locked"

scene "bob checked, so he believes the door is unlocked"
  when  call ask "Knowledge" "believed" "bob; home" "p"
  then  value says "unlocked"

scene "and knows it"
  when  call ask "Knowledge" "known" "bob; home" "p"
  then  value says "unlocked"

scene "and a true belief is not a mistake"
  when  call ask "Knowledge" "mistaken" "bob; home" "p"
  then  value says "(nothing)"

scene "looking properly is what turns a belief into knowledge"
  when  call askAfter "Knowledge" "Agent(carol); Guess(carol, home, home)" "known" "carol; home" "p"
  then  value says "unlocked"

scene "and leaves nothing to be mistaken about"
  when  call askAfter "Knowledge" "Agent(carol); Guess(carol, home, home)" "mistaken" "carol; home" "p"
  then  value says "(nothing)"

scene "Knowledge.hp has these theorems, in this order"
  when  call claims "Knowledge"
  then  value says "knowledge_is_factive, what_you_cannot_rule_out_you_cannot_rule_out, knowing_you_know, knowing_what_you_do_not_know, knowledge_is_symmetric, a_guess_is_believed, believing_you_believe, what_is_believed_is_within_what_is_known"

scene "theorem knowledge_is_factive"
  when  call status "Knowledge" "knowledge_is_factive"
  then  value says "Proved"

scene "theorem what_you_cannot_rule_out_you_cannot_rule_out"
  when  call status "Knowledge" "what_you_cannot_rule_out_you_cannot_rule_out"
  then  value says "Proved"

scene "theorem knowing_you_know"
  when  call status "Knowledge" "knowing_you_know"
  then  value says "Proved"

scene "theorem knowing_what_you_do_not_know"
  when  call status "Knowledge" "knowing_what_you_do_not_know"
  then  value says "Proved"

scene "theorem knowledge_is_symmetric"
  when  call status "Knowledge" "knowledge_is_symmetric"
  then  value says "Proved"

scene "theorem a_guess_is_believed"
  when  call status "Knowledge" "a_guess_is_believed"
  then  value says "Proved"

scene "theorem believing_you_believe"
  when  call status "Knowledge" "believing_you_believe"
  then  value says "Proved"

scene "theorem what_is_believed_is_within_what_is_known"
  when  call status "Knowledge" "what_is_believed_is_within_what_is_known"
  then  value says "Proved"
