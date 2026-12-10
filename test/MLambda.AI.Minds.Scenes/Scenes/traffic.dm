-- traffic.dm — a light's run read with F, G and U (rules/Traffic.hs), and the theorems of Traffic.hp.
-- THE RUN: red, red, green, green, amber, red — six moments, m0 to m5.
dream "traffic"
library "MLambda.AI.Minds.Scenes.Asked"

scene "eventually sees every colour still to come"
  when  call ask "Traffic" "eventually_shows" "m0" "c"
  then  value says "amber, green, red"

scene "but not a colour that has already gone"
  when  call ask "Traffic" "eventually_shows" "m4" "c"
  then  value says "amber, red"

scene "always holds only where nothing later breaks it"
  when  call ask "Traffic" "always_shows" "m5" "c"
  then  value says "red"

scene "and from the start no colour is always on"
  when  call ask "Traffic" "always_shows" "m0" "c"
  then  value says "(nothing)"

scene "red waits until green"
  when  call holds "Traffic" "waits_until" "m0; red; green"
  then  value says "yes"

scene "green waits until amber"
  when  call holds "Traffic" "waits_until" "m2; green; amber"
  then  value says "yes"

scene "but green does not wait until red when amber comes between"
  when  call holds "Traffic" "waits_until" "m2; green; red"
  then  value says "no"

scene "every moment of the run is later than the first"
  when  call ask "Traffic" "moments_after" "m0" "to"
  then  value says "m0, m1, m2, m3, m4, m5"

scene "the light never shows two colours at once"
  when  call rows "Traffic" "clashing" "" "at"
  then  value says "(nothing)"

scene "and a broken light is caught"
  when  call rowsAfter "Traffic" "Shows(m3, red)" "clashing" "" "at"
  then  value says "m3"

scene "Traffic.hp has these theorems, in this order"
  when  call claims "Traffic"
  then  value says "a_step_is_later, later_composes, two_steps_are_later, waiting_ends_when_the_awaited_colour_shows, one_more_moment_of_waiting"

scene "theorem a_step_is_later"
  when  call status "Traffic" "a_step_is_later"
  then  value says "Proved"

scene "theorem later_composes"
  when  call status "Traffic" "later_composes"
  then  value says "Proved"

scene "theorem two_steps_are_later"
  when  call status "Traffic" "two_steps_are_later"
  then  value says "Proved"

scene "theorem waiting_ends_when_the_awaited_colour_shows"
  when  call status "Traffic" "waiting_ends_when_the_awaited_colour_shows"
  then  value says "Proved"

scene "theorem one_more_moment_of_waiting"
  when  call status "Traffic" "one_more_moment_of_waiting"
  then  value says "Proved"
