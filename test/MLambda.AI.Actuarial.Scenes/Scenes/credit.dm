-- credit.dm — the synthesised loan and what a default costs (formulas/Credit.hb). EVERY INPUT HERE IS INVENTED: houses.csv
-- has no mortgages, so these scenes check that the synthesis is the arithmetic it declares, not that it measures anything.
dream "credit"
library "MLambda.AI.Actuarial.Scenes.Asked"

scene "the synthesis is the arithmetic it declares, at 200 000"
  when  call loanAt 200000
  then  value says "loan-to-value 0.607000, rate 0.061500"

scene "at the fair value of a typical house"
  when  call loanAt 231420.47
  then  value says "loan-to-value 0.663895, rate 0.069628"

scene "and at 280 000"
  when  call loanAt 280000
  then  value says "loan-to-value 0.943000, rate 0.059500"

scene "the synthesised loan is reproducible"
  when  call loansDiffer 231420.47 231420.47
  then  value says "no"

scene "and it depends on the price"
  when  call loansDiffer 200000 280000
  then  value says "yes"

scene "every synthesised loan stays inside its declared range"
  when  call loansInRange "50 000 to 500 000"
  then  value says "yes"

scene "the chance of a default is the Poisson complement of the hazard"
  when  call chanceAt 0.096135
  then  value says "0.09166"

scene "and at a higher hazard"
  when  call chanceAt 0.354162
  then  value says "0.29824"

scene "nothing is lost until the loan exceeds the declared recovery"
  when  call lossAt 200000 0.607
  then  value says "0.00"

scene "past it, the loan less three quarters of the price"
  when  call lossAt 280000 0.943
  then  value says "54040.00"
