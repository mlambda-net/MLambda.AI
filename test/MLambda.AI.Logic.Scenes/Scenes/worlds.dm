-- worlds.dm — the frame conditions T, 4, 5, B and D (rules/Worlds.hs), and the theorems of Worlds.hp.
dream "worlds"
library "MLambda.AI.Logic.Scenes.Asked"

scene "a declared world sees itself"
  when  call ask "Worlds" "Place(here)" "seen_from" "here" "to"
  then  value says "here"

scene "a world nobody declared sees nothing"
  when  call ask "Worlds" "Place(here)" "seen_from" "elsewhere" "to"
  then  value says "(nothing)"

scene "transitivity composes a chain"
  when  call ask "Worlds" "Sees(a, b); Sees(b, c)" "seen_from" "a" "to"
  then  value says "a, b, c"

scene "symmetry runs the other way"
  when  call ask "Worlds" "Sees(a, b)" "seen_from" "b" "to"
  then  value says "a, b"

scene "seriality holds only where something seeded it"
  when  call ask "Worlds" "Seed(w1, w2)" "seen_from" "w1" "to"
  then  value says "w1, w2"

scene "Worlds.hp has these theorems, in this order"
  when  call claims "Worlds"
  then  value says "t_gives_every_declared_world_itself, four_composes, five_relates_what_a_world_sees, b_reverses, b_from_t_and_5, four_from_t_and_5, s5_cluster"

scene "theorem t_gives_every_declared_world_itself"
  when  call status "Worlds" "t_gives_every_declared_world_itself"
  then  value says "Proved"

scene "theorem four_composes"
  when  call status "Worlds" "four_composes"
  then  value says "Proved"

scene "theorem five_relates_what_a_world_sees"
  when  call status "Worlds" "five_relates_what_a_world_sees"
  then  value says "Proved"

scene "theorem b_reverses"
  when  call status "Worlds" "b_reverses"
  then  value says "Proved"

scene "theorem b_from_t_and_5: S5 gets B without being handed it"
  when  call status "Worlds" "b_from_t_and_5"
  then  value says "Proved"

scene "theorem four_from_t_and_5: and 4"
  when  call status "Worlds" "four_from_t_and_5"
  then  value says "Proved"

scene "theorem s5_cluster"
  when  call status "Worlds" "s5_cluster"
  then  value says "Proved"
