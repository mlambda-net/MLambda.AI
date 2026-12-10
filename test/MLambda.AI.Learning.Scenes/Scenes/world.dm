-- world.dm — the cliff's rules (formulas/World.hb), asked one step at a time over plain numbers. Three rows by seven:
-- S at 14, G at 20, the cliff between them on row 2. Every step costs 1, the cliff 100 and a return to S.
dream "world"
library "MLambda.AI.Learning.Scenes.Asked"

scene "a state is its row and its column"
  when  call placeOf 13
  then  value says "row 1, column 6"

scene "up from the start is the row beside the cliff"
  when  call step 14 0
  then  value says "lands on 7, costs 1, goes on"

scene "right from the start is the cliff, and back to the start"
  when  call step 14 1
  then  value says "lands on 14, costs 100, goes on"

scene "down onto the goal ends the episode"
  when  call step 13 2
  then  value says "lands on 20, costs 1, over"

scene "a wall leaves you where you were: up from the far row"
  when  call step 3 0
  then  value says "lands on 3, costs 1, goes on"

scene "and left from the start"
  when  call step 14 3
  then  value says "lands on 14, costs 1, goes on"

scene "and right from the far row's end"
  when  call step 6 1
  then  value says "lands on 6, costs 1, goes on"

scene "along the row beside the cliff costs only the step"
  when  call step 9 1
  then  value says "lands on 10, costs 1, goes on"

scene "down from beside the cliff falls"
  when  call step 10 2
  then  value says "lands on 14, costs 100, goes on"
