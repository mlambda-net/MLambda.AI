-- perceptron.dm — a model with weights, learning XOR (Perceptron.hb), on the GPU. "The error FELL" is what training
-- means; no scene pins how small it got.
dream "perceptron"
library "MLambda.AI.ML.Scenes.Gpu.Asked"

scene "a fresh network is not dead on arrival"
  when  call perceptronAlive 7
  then  value says "yes"

scene "training reduces the error"
  when  call perceptronHalved 7 500
  then  value says "yes"

scene "one call is one step and it moves the weights"
  when  call perceptronMoved 7
  then  value says "yes"

scene "the same seed draws the same network"
  when  call perceptronsAlike 7 7
  then  value says "yes"

scene "and a different seed draws a different one"
  when  call perceptronsAlike 7 8
  then  value says "no"
