-- algebra.dm — the laws did it, and the arithmetic can prove they did (formulas/Algebra.hb).
-- THE ASSERTION IS EXACT ON PURPOSE. sin(x)² + cos(x)² computed in doubles is not 1; folded by `pythagorean` it is the
-- literal 1, because no sine is ever taken. An approximate assertion would pass either way and test nothing.
dream "algebra"
library "MLambda.AI.Maths.Scenes.Asked"

scene "a pythagorean identity folds to one before the program runs"
  when  call energy 0.009
  then  value says "1"

scene "and folds to one at another angle too"
  when  call energy 0.017
  then  value says "1"

scene "the arithmetic it replaced would not have given one"
  when  call computed 0.009
  then  value says "0.9999999999999999"

scene "nor at the other angle"
  when  call computed 0.017
  then  value says "1.0000000000000002"

scene "simplifying gives the term the laws leave"
  when  call simplified "Algebra" "x · 1 + 0"
  then  value says "x"

scene "and names the laws that did it"
  when  call stepsTaken "Algebra" "x · 1 + 0"
  then  value says "unit, zero"

scene "substitution replaces a free name and then simplifies"
  when  call substituted "Algebra" "x · 1" "x" "a + 1"
  then  value says "a + 1"

scene "two expressions are equivalent when the open laws can meet them"
  when  call equivalent "Algebra" "x · 1 + 0" "x"
  then  value says "yes"

scene "and not when they cannot"
  when  call equivalent "Algebra" "x + 1" "x"
  then  value says "no"
