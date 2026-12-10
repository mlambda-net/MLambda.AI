-- cliff.dm — Q-learning and Sarsa trained 120 episodes on the same cliff (formulas/World.hb), on the GPU. Measured
-- first on seeds 1 to 4, and only what held on all four is a scene: both improve, Q-learning's greedy path is the eight
-- steps beside the cliff, Sarsa's goes round by the far row. Not asserted: how long Sarsa's path is (10 or 12 steps), or
-- that Sarsa earns more while learning -- the textbook's claim is an average over many runs, not one seed's.
dream "cliff"
library "MLambda.AI.Learning.Scenes.Gpu.Asked"

scene "Q-learning walks the edge, seed 1"
  when  call learned "Q-learning" 1
  then  value says "improved yes, goal in 8 steps, far row no"

scene "Q-learning walks the edge, seed 2"
  when  call learned "Q-learning" 2
  then  value says "improved yes, goal in 8 steps, far row no"

scene "Q-learning walks the edge, seed 3"
  when  call learned "Q-learning" 3
  then  value says "improved yes, goal in 8 steps, far row no"

scene "Q-learning walks the edge, seed 4"
  when  call learned "Q-learning" 4
  then  value says "improved yes, goal in 8 steps, far row no"

scene "Sarsa steps back from the edge, seed 1"
  when  call learned "Sarsa" 1
  then  value says "improved yes, reaches the goal, far row yes"

scene "Sarsa steps back from the edge, seed 2"
  when  call learned "Sarsa" 2
  then  value says "improved yes, reaches the goal, far row yes"

scene "Sarsa steps back from the edge, seed 3"
  when  call learned "Sarsa" 3
  then  value says "improved yes, reaches the goal, far row yes"

scene "Sarsa steps back from the edge, seed 4"
  when  call learned "Sarsa" 4
  then  value says "improved yes, reaches the goal, far row yes"
