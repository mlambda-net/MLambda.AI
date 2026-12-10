-- hazard.dm — Cox's proportional hazards on the DECLARED coefficients (formulas/Credit.hb), on the GPU. A real method on
-- invented inputs: the coefficients were not fitted, there are no defaults to fit them to.
dream "hazard"
library "MLambda.AI.Actuarial.Scenes.Gpu.Asked"

scene "the hazard of a modest loan"
  when  call hazard 0.607 0.0615
  then  value says "0.096135"

scene "and of a loan of nearly the whole price"
  when  call hazard 0.943 0.0595
  then  value says "0.354162"

scene "a higher loan-to-value carries a higher hazard"
  when  call higherLtvRiskier 0.60 0.95
  then  value says "yes"
