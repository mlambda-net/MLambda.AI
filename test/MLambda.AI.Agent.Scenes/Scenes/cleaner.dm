-- cleaner.dm — a plan library, shifting attention, and an honest failure (agents/Cleaner.ha).
dream "cleaner"
library "MLambda.AI.Agent.Scenes.Asked"

scene "a plan library offers every route and chooses none"
  when  call cleaner "reachable" "intends"
  then  value says "Mop, Sweep"

scene "dirt it cannot reach licenses nothing"
  when  call cleaner "blocked" "intends"
  then  value says "—"

scene "and it says the goal is out of reach rather than trying forever"
  when  call cleaner "blocked" "abandoned"
  then  value says "Spotless"

scene "a cleaner that can still act abandons nothing"
  when  call cleaner "reachable" "abandoned"
  then  value says "—"

scene "and it says why, in the words the agent was written with"
  when  call cleaner "blocked" "reasons"
  then  value says "Spotless there is dirt in a room I cannot get to"

scene "and gives no reason when it has given nothing up"
  when  call cleaner "reachable" "reasons"
  then  value says "—"

scene "attention moves when the way is shut"
  when  call cleaner "blocked" "minding"
  then  value says "Blocked, Cleaning"

scene "and stays put when it is not"
  when  call cleaner "reachable" "minding"
  then  value says "Cleaning"

scene "a cleaned room meets the goal"
  when  call cleaner "cleaned" "met"
  then  value says "Spotless"

scene "one cleaner's locked door is not another's"
  when  call twoCleaners "hall"
  then  value says "x intends Mop, Sweep, gave up —; y intends —, gave up Spotless"
