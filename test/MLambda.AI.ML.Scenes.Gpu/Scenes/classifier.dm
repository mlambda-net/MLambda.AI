-- classifier.dm — a class is one more index (Classifier.hb), on the GPU. THE THIRD INPUT COLUMN IS A CONSTANT ONE: no
-- layer carries a bias (Prelude/Networks.hb), so a caller who wants one augments x. SEED 1 reaches every row; seed 7
-- loses five of its eight hidden units and its loss stops at 0.25, and that is a scene of its own, not a seed hidden away.
dream "classifier"
library "MLambda.AI.ML.Scenes.Gpu.Asked"

scene "every row of shares is a distribution"
  when  call sharesAreDistributions 7
  then  value says "yes"

scene "the softmax never changes which class wins"
  when  call softmaxKeepsWinner 7
  then  value says "yes"

scene "training reduces the error"
  when  call classifierHalved 1 500
  then  value says "yes"

scene "and once trained it picks the right class for every row"
  when  call winners 1 500
  then  value says "1 0 0 1 0 1 1 0"

scene "bias free networks are stuck at zero on the origin"
  when  call originScores 7 500
  then  value says "0 0"

scene "a bad start is not rescued by more training"
  when  call stuckFor 7.0 500.0 1000.0
  then  value says "yes"

scene "its weights only wobble in place"
  when  call wobblesInPlace 7.0 500.0 1000.0
  then  value says "yes"

scene "while a good start is still moving at the same point"
  when  call stillFalling 1.0 500.0
  then  value says "yes"
