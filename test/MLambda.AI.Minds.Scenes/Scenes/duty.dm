-- duty.dm — a small office rulebook (rules/Duty.hs), and the theorems of Duty.hp.
-- ana is the keyholder and staff; ben is staff. Keyholders must lock up; staff may not smoke.
dream "duty"
library "MLambda.AI.Minds.Scenes.Asked"

scene "a role passes its obligations to whoever plays it"
  when  call ask "Duty" "obligations" "ana" "what"
  then  value says "lock_up"

scene "and to nobody who does not play it"
  when  call ask "Duty" "obligations" "ben" "what"
  then  value says "(nothing)"

scene "what is not forbidden is permitted"
  when  call ask "Duty" "permissions" "ben" "what"
  then  value says "lock_up, sweep"

scene "an obligation does not make itself true"
  when  call rows "Duty" "violations" "" "who; what"
  then  value says "ana lock_up"

scene "doing it discharges it, even when the deed is reported later"
  when  call rowsAfter "Duty" "Did(ana, lock_up)" "violations" "" "who; what"
  then  value says "(nothing)"

scene "and the obligation still stands once it is met"
  when  call askAfter "Duty" "Did(ana, lock_up)" "obligations" "ana" "what"
  then  value says "lock_up"

scene "a rulebook as written has no conflict"
  when  call rows "Duty" "conflicts" "" "who; what"
  then  value says "(nothing)"

scene "but one that obliges and forbids the same act is caught"
  when  call rowsAfter "Duty" "Obliges(staff, smoke)" "conflicts" "" "who; what"
  then  value says "ana smoke; ben smoke"

scene "Duty.hp has these theorems, in this order"
  when  call claims "Duty"
  then  value says "every_seeded_situation_has_an_ideal, a_role_passes_its_obligations_to_whoever_plays_it, and_its_prohibitions_too"

scene "theorem every_seeded_situation_has_an_ideal"
  when  call status "Duty" "every_seeded_situation_has_an_ideal"
  then  value says "Proved"

scene "theorem a_role_passes_its_obligations_to_whoever_plays_it"
  when  call status "Duty" "a_role_passes_its_obligations_to_whoever_plays_it"
  then  value says "Proved"

scene "theorem and_its_prohibitions_too"
  when  call status "Duty" "and_its_prohibitions_too"
  then  value says "Proved"
