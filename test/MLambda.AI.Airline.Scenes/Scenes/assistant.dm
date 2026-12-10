-- assistant.dm — the kind of reply agents/Assistant.ha licenses, before any words are written.
dream "assistant"
library "MLambda.AI.Airline.Scenes.Asked"

scene "a covered question with a booking is answered"
  when  call assistant "in" "yes" "intends"
  then  value says "Answer"

scene "and is not given up"
  when  call assistant "in" "yes" "abandoned"
  then  value says "—"

scene "a covered question without a booking asks for one"
  when  call assistant "in" "no" "intends"
  then  value says "Clarify"

scene "and is not given up either"
  when  call assistant "in" "no" "abandoned"
  then  value says "—"

scene "a question no policy covers licenses no plan"
  when  call assistant "out" "yes" "intends"
  then  value says "—"

scene "it is given up"
  when  call assistant "out" "yes" "abandoned"
  then  value says "Answered"

scene "and says why"
  when  call assistant "out" "yes" "reasons"
  then  value contains "no written policy here covers it"

scene "before the reply the desire is not met"
  when  call assistant "in" "yes" "met"
  then  value says "—"

scene "once replied the desire is met"
  when  call assistant "in" "yes" "met once replied"
  then  value says "Answered"
