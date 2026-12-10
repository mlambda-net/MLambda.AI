-- steps.dm — one TD step of each learner (formulas/QTable.hb, formulas/Sarsa.hb), on the GPU, no episode at all. The
-- whole difference between the two files is one number each.
dream "steps"
library "MLambda.AI.Learning.Scenes.Gpu.Asked"

scene "a single Q-learning step moves the entry it should and no other"
  when  call oneStep "Q-learning"
  then  value says "entry -0.5, not zero 1"

scene "a single Sarsa step moves the entry it should and no other"
  when  call oneStep "Sarsa"
  then  value says "entry -0.5, not zero 1"

scene "off policy aims at the best next action"
  when  call aimedAt "Q-learning"
  then  value says "5"

scene "on policy aims at the action taken"
  when  call aimedAt "Sarsa"
  then  value says "0"
