-- corpus.dm — the Ames corpus as formulas/House.hb's frame reads it, on the GPU: every sale, the columns spanning what
-- the raw file does, the fill and the derived columns, and the two quirks of the data pinned so nobody builds on them.
dream "corpus"
library "MLambda.AI.Actuarial.Scenes.Gpu.Asked"

scene "the corpus has every sale"
  when  call sales "houses.csv"
  then  value says "2930"

scene "prices span what the raw file does"
  when  call spanOf "price"
  then  value says "12789 to 755000"

scene "and so do the years built"
  when  call spanOf "built"
  then  value says "1872 to 2010"

scene "and quality"
  when  call spanOf "quality"
  then  value says "1 to 10"

scene "every missing frontage was filled"
  when  call presentIn "frontage"
  then  value says "2930"

scene "house age is derived by the frame: sold less built on every row"
  when  call ageGap "age"
  then  value says "0"

scene "zoning is coded, and commercial is the rarest named zone"
  when  call zones "zone"
  then  value says "0: 143, 1: 2273, 2: 489, 3: 25"

scene "the remodel year is floored at 1950"
  when  call spanOf "remodel"
  then  value says "1950 to 2010"

scene "and 339 of the 632 houses built before it record exactly 1950"
  when  call builtBefore 1950 1950
  then  value says "632 built before, 339 of them remodelled in it"

scene "older houses are rated in better condition: under ten years"
  when  call meanCondition 0 10
  then  value says "5.01"

scene "and sixty and over, which is why age is not used for condition"
  when  call meanCondition 60 1000
  then  value says "6.15"

scene "one house was sold the year before it was built"
  when  call soldBeforeBuilt "the outlier"
  then  value says "built 2008, sold 2007, 5095 sq ft, $183850"
