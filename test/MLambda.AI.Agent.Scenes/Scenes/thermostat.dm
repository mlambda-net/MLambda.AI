-- thermostat.dm — one belief, one goal, two plans (agents/Thermostat.ha). Its goal never changes; what it intends does.
dream "thermostat"
library "MLambda.AI.Agent.Scenes.Asked"

scene "cold means it intends to warm"
  when  call thermostat 10 "intends"
  then  value says "Warm"

scene "hot means it intends to cool"
  when  call thermostat 30 "intends"
  then  value says "Cool"

scene "and the intention names the goal it serves"
  when  call thermostat 10 "serves"
  then  value says "Warm Comfortable"

scene "comfortable means it intends nothing"
  when  call thermostat 20 "intends"
  then  value says "—"

scene "and at twenty the goal is met"
  when  call thermostat 20 "met"
  then  value says "Comfortable"

scene "but not at ten"
  when  call thermostat 10 "met"
  then  value says "—"

scene "the band is closed at eighteen"
  when  call thermostat 18 "met"
  then  value says "Comfortable"

scene "and at twenty-four"
  when  call thermostat 24 "met"
  then  value says "Comfortable"

scene "and open just outside it, at seventeen"
  when  call thermostat 17 "met"
  then  value says "—"

scene "and at twenty-five"
  when  call thermostat 25 "met"
  then  value says "—"

scene "it is minding what the host said it was minding"
  when  call thermostat 10 "minding"
  then  value says "Watching"

scene "one thermostat's beliefs never become another's"
  when  call twoThermostats 10 20
  then  value says "t1 Warm; t2 —"

scene "a belief that arrives changes what it intends: told thirty after ten, it intends to cool"
  when  call thermostatTold 10 30
  then  value contains "Cool"
