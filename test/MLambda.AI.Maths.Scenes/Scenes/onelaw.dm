-- onelaw.dm — a CAS that knows one thing, and the reason it knows no more (formulas/OneLaw.hb).
-- OneLaw.hb opens nothing and declares one law; Algebra.hb beside it opens Arithmetic and Trigonometry.
dream "onelaw"
library "MLambda.AI.Maths.Scenes.Asked"

scene "one law is enough to be a computer algebra system"
  when  call simplified "OneLaw" "x · 1"
  then  value says "x"

scene "and it names the one law"
  when  call stepsTaken "OneLaw" "x · 1"
  then  value says "only_unit"

scene "it cannot do the thing nobody told it"
  when  call simplified "OneLaw" "x + 0"
  then  value says "x + 0"

scene "and no law fired for it"
  when  call stepsTaken "OneLaw" "x + 0"
  then  value says "(none)"

scene "the file next door can do it and that is the point"
  when  call simplified "Algebra" "x + 0"
  then  value says "x"
