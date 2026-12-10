-- linear.dm — one contraction underneath, and a solve that takes numbers (formulas/Linear.hb), on the GPU.
dream "linear"
library "MLambda.AI.Maths.Scenes.Gpu.Asked"

scene "a matrix product is a contraction over one index"
  when  call multiplied "small by identity"
  then  value says "[1 2; 3 4]"

scene "squaring the small matrix by its prelude name"
  when  call multiplied "small by small"
  then  value says "[7 10; 15 22]"

scene "and naming it changed nothing at all"
  when  call contracted "small by small"
  then  value says "[7 10; 15 22]"

scene "the numeric solve answers a linear system with numbers"
  when  call solvedDiagonal "2x = 4, 3y = 9"
  then  value says "[2 3]"
