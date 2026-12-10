-- reserve.dm — how much to hold back, and when that has no answer (formulas/Reserve.hb): 12 000 a year against claims of
-- 18 000 arriving half a year. The bound answers "ever", which no simulation can.
dream "reserve"
library "MLambda.AI.Actuarial.Scenes.Asked"

scene "a premium that beats the expected claims has a positive loading"
  when  call loading 12000 0.5 18000
  then  value says "0.333333"

scene "and a positive adjustment coefficient"
  when  call adjustment 12000 0.5 18000
  then  value says "0.00001388889"

scene "the reserve for a five percent chance of ever being ruined"
  when  call reserve 12000 0.5 18000 0.05
  then  value says "215692.72"

scene "fed back into the bound, that reserve gives five percent"
  when  call boundAtReserve 12000 0.5 18000 0.05
  then  value says "0.050000"

scene "more reserve means a smaller chance of ruin"
  when  call moreHeldIsSafer 100000 200000
  then  value says "yes"

scene "below the expected claims the loading is negative"
  when  call loading 8000 0.5 18000
  then  value says "-0.111111"

scene "at them it is zero"
  when  call loading 9000 0.5 18000
  then  value says "0.000000"

scene "and ruin is certain: the adjustment is zero"
  when  call adjustment 8000 0.5 18000
  then  value says "0.00000000000"

scene "and the reserve formula answers no finite number, which is why nobody may print it"
  when  call reserveFinite 8000 0.5 18000
  then  value says "no"

scene "one year of the fund is premium in and claim out"
  when  call afterYear 20000 12000 7000
  then  value says "25000"
