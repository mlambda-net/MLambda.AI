-- line.dm — Line.hb over tensors, on the GPU: one `fn` run over a whole vector, and least squares borrowed from the
-- Prelude. THE DESIGN MATRIX CARRIES A COLUMN OF ONES, so the coefficients come back as [slope intercept].
dream "line"
library "MLambda.AI.ML.Scenes.Gpu.Asked"

scene "the same formula runs over a whole vector at once"
  when  call errorsOf "two vectors"
  then  value says "0 4 9"

scene "and a number broadcasts across one"
  when  call errorsOf "a number across a vector"
  then  value says "4 1 0"

scene "a fit recovers a line it was given"
  when  call fittedLine "y = 3x + 1"
  then  value says "3 1"

scene "and predicts where the line goes next"
  when  call predictedAt 10.0
  then  value says "31"

scene "a line with nothing left over has no spread"
  when  call spreadExact "y = 3x + 1"
  then  value says "0"

scene "and data that disagrees with itself has some"
  when  call spreadsNoisy "4 8 9 13"
  then  value says "yes"

scene "the fitted values are the line read back at the inputs"
  when  call fittedValues "y = 3x + 1"
  then  value says "4 7 10 13"
