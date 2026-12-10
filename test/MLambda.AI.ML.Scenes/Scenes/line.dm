-- line.dm — Line.hb's formulas over plain numbers: one `fn`, written once, read for reals here and for tensors on the GPU.
dream "line"
library "MLambda.AI.ML.Scenes.Asked"

scene "a slope is rise over run"
  when  call slopeOf 4.0 2.0
  then  value says "2"

scene "an exact prediction has no error"
  when  call errorOf 3.0 3.0
  then  value says "0"

scene "error is squared so missing by two above"
  when  call errorOf 5.0 3.0
  then  value says "4"

scene "is the same error as missing by two below"
  when  call errorOf 1.0 3.0
  then  value says "4"
