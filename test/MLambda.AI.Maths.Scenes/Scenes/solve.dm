-- solve.dm — the CAS refuses rather than guesses, and then you teach it (formulas/Solve.hb).
-- A TERM LAW MOVES A SUB-TERM; AN EQUATION LAW MOVES AN EQUATION. Only a law written with ⇔ isolates x.
dream "solve"
library "MLambda.AI.Maths.Scenes.Asked"

scene "without an equation law nothing can move a whole equation"
  when  call solved "Algebra" "2 · x + 3 = 7" "x"
  then  value contains "unsolved"

scene "two transposition laws are enough to isolate a variable"
  when  call solved "Solve" "2 · x + 3 = 7" "x"
  then  value says "x = 2"
