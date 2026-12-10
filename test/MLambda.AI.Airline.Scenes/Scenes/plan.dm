-- plan.dm — plans/Reply.hk alone: the order of its steps, whatever the host answers.
dream "plan"
library "MLambda.AI.Airline.Scenes.Asked"

scene "an upheld draft well phrased goes review, format, print"
  when  call plan "AnswerSteps" "review=upheld format=formatted" "steps"
  then  value says "review format print"

scene "and the plan believes it was upheld, then replied"
  when  call plan "AnswerSteps" "review=upheld format=formatted" "beliefs"
  then  value says "reviewed(upheld) replied(1)"

scene "an overruled draft is still formatted, and a rejected phrasing falls back"
  when  call plan "AnswerSteps" "review=overruled format=overruled" "steps"
  then  value says "review format fallback print"

scene "and the plan believes it was overruled"
  when  call plan "AnswerSteps" "review=overruled format=overruled" "beliefs"
  then  value says "reviewed(overruled) replied(1)"

scene "any answer but formatted falls back, including one the plan has never heard"
  when  call plan "AnswerSteps" "review=upheld format=banana" "steps"
  then  value says "review format fallback print"

scene "clarifying asks, then prints"
  when  call plan "ClarifySteps" "" "steps"
  then  value says "ask print"

scene "and reviews nothing"
  when  call plan "ClarifySteps" "" "beliefs"
  then  value says "replied(1)"

scene "a host that fails aborts the plan and the failure surfaces"
  when  call failingPlan "AnswerSteps" "host down"
  then  value says "host down"
