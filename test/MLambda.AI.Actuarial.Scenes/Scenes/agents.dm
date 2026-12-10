-- agents.dm — three agents, each judging its own number against its own lines (agents/*.ha), and what a risk judgement
-- means (rules/Risk.hs).
dream "agents"
library "MLambda.AI.Actuarial.Scenes.Asked"

scene "the valuation agent buys below its tolerance"
  when  call valuationIntends -50
  then  value says "Buy"

scene "and at it"
  when  call valuationIntends 100
  then  value says "Buy"

scene "it negotiates just past it"
  when  call valuationIntends 101
  then  value says "Negotiate"

scene "and up to its ceiling"
  when  call valuationIntends 300
  then  value says "Negotiate"

scene "and walks past the ceiling"
  when  call valuationIntends 301
  then  value says "Walk"

scene "it proposes exactly one verdict at a time"
  when  call oneVerdictEach "-50 to 400"
  then  value says "yes"

scene "a decision is not met before the host acts"
  when  call valuationMet "nothing"
  then  value says "—"

scene "nor when the host refused"
  when  call valuationMet "refused"
  then  value says "—"

scene "it is met once the host says it acted"
  when  call valuationMet "acted"
  then  value says "Decided"

scene "the condition agent judges repair exposure in thousands: buy"
  when  call conditionIntends 0
  then  value says "Buy"

scene "negotiate"
  when  call conditionIntends 20
  then  value says "Negotiate"

scene "walk"
  when  call conditionIntends 60
  then  value says "Walk"

scene "the credit agent judges the synthesised default chance in basis points: buy"
  when  call creditIntends 900
  then  value says "Buy"

scene "negotiate, in basis points"
  when  call creditIntends 1500
  then  value says "Negotiate"

scene "walk, in basis points"
  when  call creditIntends 2982
  then  value says "Walk"

scene "an assessed offer within tolerance is acceptable"
  when  call acceptable "Assessed(v, o1); Within(v, o1)"
  then  value says "o1"

scene "an agent calling one offer acceptable and ruinous is contradicted"
  when  call contradicted "Assessed(v, o1); Within(v, o1); Ruinous(v, o1)"
  then  value says "v"

scene "a coherent agent is not"
  when  call contradicted "Assessed(v, o1); Within(v, o1)"
  then  value says "(nothing)"
