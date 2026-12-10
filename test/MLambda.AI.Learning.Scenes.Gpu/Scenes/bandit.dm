-- bandit.dm — explore versus exploit with the machinery taken away (formulas/Bandit.hb), on the GPU. Three arms that
-- pay the same every time, 0.1, 0.5 and 0.9: deterministic payouts make every estimate checkable by hand, so a failure
-- is the learner's and not the dice's.
dream "bandit"
library "MLambda.AI.Learning.Scenes.Gpu.Asked"

scene "with optimism high an untried arm looks best"
  when  call meansAfter 10 1 1
  then  value says "10 0.5 10"

scene "a pulled arm is believed worth what it pays"
  when  call meansAfter 0 2 20
  then  value says "0 0 0.9"

scene "and it is counted"
  when  call countsAfter 0 2 20
  then  value says "0 0 20"

scene "choosing answers a distribution, not an arm"
  when  call distributionAfter 5 0.3
  then  value says "yes"

scene "the greedy arm is chosen with one minus epsilon plus epsilon over the arms"
  when  call chancesAfter 5 0.3
  then  value says "0.1 0.1 0.8"

scene "with no exploration the best arm gets everything"
  when  call chancesAfter 5 0
  then  value says "0 0 1"

scene "ties split rather than being broken"
  when  call freshChances 0
  then  value says "0.333333 0.333333 0.333333"

scene "the beliefs rank the arms as they pay"
  when  call rankedAfter 10
  then  value says "yes"
