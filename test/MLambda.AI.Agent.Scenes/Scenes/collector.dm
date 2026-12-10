-- collector.dm — the whole cycle, and a commitment that finishes things (agents/Collector.ha): counting to five.
dream "collector"
library "MLambda.AI.Agent.Scenes.Asked"

scene "below five it intends to collect"
  when  call collector 1 "intends"
  then  value says "Collect"

scene "and it keeps intending from nothing"
  when  call collector 0 "intends"
  then  value says "Collect"

scene "all the way up to four"
  when  call collector 4 "intends"
  then  value says "Collect"

scene "at five it intends nothing further"
  when  call collector 5 "intends"
  then  value says "—"

scene "the goal is met at five"
  when  call collector 5 "met"
  then  value says "Enough"

scene "and not before"
  when  call collector 4 "met"
  then  value says "—"

scene "the plan that got there earns credit"
  when  call collector 5 "credit"
  then  value says "Collect positive"

scene "and credit is only earned once the goal is reached"
  when  call collector 3 "credit"
  then  value says "—"

scene "the cycle runs as beliefs arrive"
  when  call collectorTold 2 5
  then  value says "before —; after Enough"

scene "one collector's facts never become another's"
  when  call twoCollectors 5 1
  then  value says "a met Enough, intends —; b met —, intends Collect"
