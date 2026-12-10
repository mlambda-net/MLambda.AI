-- identities.dm — the algebra the learners rely on (rules/Identities.hp), each theorem proved by the kernel as its
-- scene runs. Over the integers, so the halves and the ε/4 are written with their denominators cleared: the theories
-- have no rationals, and over Double the deciding sages would only wait.
dream "identities"
library "MLambda.AI.Learning.Scenes.Asked"

scene "Identities.hp has these theorems, in this order"
  when  call claims "Identities"
  then  value says "the_td_error_is_the_backup_less_the_estimate, a_full_step_replaces_the_estimate, a_null_step_changes_nothing, a_half_step_lands_halfway, a_two_step_return_unrolls, an_epsilon_greedy_row_sums_to_one, a_half_step_does_not_pass_its_target"

scene "theorem the_td_error_is_the_backup_less_the_estimate"
  when  call status "Identities" "the_td_error_is_the_backup_less_the_estimate"
  then  value says "Proved"

scene "theorem a_full_step_replaces_the_estimate"
  when  call status "Identities" "a_full_step_replaces_the_estimate"
  then  value says "Proved"

scene "theorem a_null_step_changes_nothing"
  when  call status "Identities" "a_null_step_changes_nothing"
  then  value says "Proved"

scene "theorem a_half_step_lands_halfway: the rate the cliff trains at moves an entry halfway"
  when  call status "Identities" "a_half_step_lands_halfway"
  then  value says "Proved"

scene "theorem a_two_step_return_unrolls"
  when  call status "Identities" "a_two_step_return_unrolls"
  then  value says "Proved"

scene "theorem an_epsilon_greedy_row_sums_to_one"
  when  call status "Identities" "an_epsilon_greedy_row_sums_to_one"
  then  value says "Proved"

scene "theorem a_half_step_does_not_pass_its_target: and never past its target"
  when  call status "Identities" "a_half_step_does_not_pass_its_target"
  then  value says "Proved"
