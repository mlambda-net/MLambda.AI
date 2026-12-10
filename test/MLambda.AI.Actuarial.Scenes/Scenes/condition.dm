-- condition.dm — what a house below typical condition will cost (formulas/Condition.hb). Five is the mode and the
-- median rating, so it is what "usually" means; a house rated above five owes nothing.
dream "condition"
library "MLambda.AI.Actuarial.Scenes.Asked"

scene "a house rated three is two points below typical"
  when  call pointsBelow 3
  then  value says "2"

scene "rated four, one"
  when  call pointsBelow 4
  then  value says "1"

scene "rated five, none"
  when  call pointsBelow 5
  then  value says "0"

scene "and rated above typical, still none"
  when  call pointsBelow 8
  then  value says "0"

scene "exposure is points below typical times what a point is worth"
  when  call exposureAt 3 9000
  then  value says "18000"

scene "and a house above typical owes nothing"
  when  call exposureAt 7 9000
  then  value says "0"
