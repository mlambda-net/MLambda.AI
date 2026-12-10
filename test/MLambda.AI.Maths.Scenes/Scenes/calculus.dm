-- calculus.dm — the same thirteen laws of Prelude/Calculus.hb, at build time and at run time (formulas/Calculus.hb).
-- ∂ u / ∂ x IS AN ORDINARY TERM, and each law removes one. What the build leaves is arithmetic.
dream "calculus"
library "MLambda.AI.Maths.Scenes.Asked"

scene "a derivative taken at build time is ordinary arithmetic"
  when  call slope 3.0
  then  value says "6"

scene "and holds for a negative point"
  when  call slope -2.0
  then  value says "-4"

scene "the chain rule is one of the laws not a special case"
  when  call chain 3.0
  then  value says "-5.466781571308061"

scene "the same laws take the same derivative at run time"
  when  call derived "Calculus" "sin(x²)" "x"
  then  value says "cos(x²) · (2x)"

scene "and sine is among the laws that took it"
  when  call derivedBy "Calculus" "sin(x²)" "x"
  then  value contains "sine"

scene "a derivative no law can take hands back the residue"
  when  call derived "Calculus" "tan(x)" "x"
  then  value contains "∂"

scene "the gradient the ML subject descends is one the laws can derive"
  when  call derived "Calculus" "(w · x − y)²" "w"
  then  value says "2(w · x − y) · x"
