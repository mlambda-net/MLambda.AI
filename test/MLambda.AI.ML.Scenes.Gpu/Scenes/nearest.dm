-- nearest.dm — the models that do not train, on two clusters nobody could confuse (Nearest.hb), on the GPU.
-- CLASS A sits near the origin and CLASS B near (10, 10); the answers are one-hot per asked point.
dream "nearest"
library "MLambda.AI.ML.Scenes.Gpu.Asked"

scene "a point near the origin is class A and one near ten is class B"
  when  call classifiedNear 2.0
  then  value says "1 0 0 1"

scene "the vote shares are unanimous when the clusters are this far apart"
  when  call sharedNear 3.0
  then  value says "1 0 0 1"

scene "nearest centroid agrees while keeping one point per class"
  when  call centred "two clusters"
  then  value says "1 0 0 1"

scene "regression averages the nearest known values"
  when  call regressedNear 3.0
  then  value says "10"
