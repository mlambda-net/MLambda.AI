-- deadlines.dm — three people, one report, and today is Thursday (rules/Deadlines.hs), and the theorems of Deadlines.hp.
-- ana's report was due Tuesday and she filed it Monday. ben's was due Tuesday; he was told on Monday and never filed.
-- cy's was due Wednesday; nobody told him, and he filed on Thursday, too late.
dream "deadlines"
library "MLambda.AI.Minds.Scenes.Asked"

scene "doing it before the deadline keeps it, and only ana did"
  when  call rows "Deadlines" "kept" "" "who; what; by"
  then  value says "ana report tue"

scene "a duty you were told of and missed is a knowing breach, and ana's is not one"
  when  call rows "Deadlines" "breaches_of" "" "who; what"
  then  value says "ben report"

scene "doing it late does not keep it, and not knowing excuses it"
  when  call rows "Deadlines" "excused_of" "" "who; what"
  then  value says "cy report"

scene "telling someone ends the excuse"
  when  call rowsAfter "Deadlines" "Informed(cy, report, tue)" "excused_of" "" "who; what"
  then  value says "(nothing)"

scene "and turns it into a breach"
  when  call rowsAfter "Deadlines" "Informed(cy, report, tue)" "breaches_of" "" "who; what"
  then  value says "ben report; cy report"

scene "Deadlines.hp has these theorems, in this order"
  when  call claims "Deadlines"
  then  value says "what_you_were_told_you_still_know_later, told_the_day_before_is_known_on_the_day, doing_it_in_time_fulfils_it"

scene "theorem what_you_were_told_you_still_know_later"
  when  call status "Deadlines" "what_you_were_told_you_still_know_later"
  then  value says "Proved"

scene "theorem told_the_day_before_is_known_on_the_day"
  when  call status "Deadlines" "told_the_day_before_is_known_on_the_day"
  then  value says "Proved"

scene "theorem doing_it_in_time_fulfils_it"
  when  call status "Deadlines" "doing_it_in_time_fulfils_it"
  then  value says "Proved"
