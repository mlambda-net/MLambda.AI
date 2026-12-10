-- fits.dm — what the corpus says a house is worth (formulas/Valuation.hb) and what a condition point costs
-- (formulas/Condition.hb), fitted on the GPU over the 2 930 sales.
dream "fits"
library "MLambda.AI.Actuarial.Scenes.Gpu.Asked"

scene "the fit matches an exact solve of the normal equations"
  when  call fairFit "quality, living, age, 1"
  then  value says "26009.12 63.07 -495.41 -54266.41"

scene "quality and space raise the price and age lowers it"
  when  call signsOfFit "quality, living, age"
  then  value says "quality raises, living raises, age lowers"

scene "the spread is the sample standard deviation of the residuals"
  when  call spread "residuals"
  then  value says "39602.14"

scene "a house has a fair value from what houses like it sold for"
  when  call fairValue 7 1800 20
  then  value says "231420"

scene "an offer above fair value is measured in spreads, not dollars"
  when  call offerInSpreads 280000 7 1800 20
  then  value says "1.227"

scene "within the young band a condition point is worth about 8 600 dollars"
  when  call perPoint -1000 30
  then  value says "8613.54"

scene "and within the old band about 8 800"
  when  call perPoint 30 1000
  then  value says "8761.56"

scene "the one house sold before it was built moves the young band by 630 dollars"
  when  call perPoint 0 30
  then  value says "9243.34"

scene "pooled across all ages it looks like barely half that"
  when  call perPoint -1000 1000
  then  value says "5029.80"
