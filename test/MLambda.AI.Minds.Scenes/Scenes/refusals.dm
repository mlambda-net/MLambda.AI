-- refusals.dm — the claims these logics must NOT prove, asked of the kernel. A `.hp` can only say what proves: that belief
-- is not factive, and that what ought to be is not thereby so, are the absence of a proof, so each is attempted under the
-- axioms its logic allows and must come back refused. Each refusal is paired with a control that proves through the same
-- attempt, so a broken attempt cannot pass for a refusal.
dream "refusals"
library "MLambda.AI.Minds.Scenes.Asked"

scene "knowledge is factive, through this attempt"
  when  call attempt "Knowledge" "reflK" "∀ i w, agent(i) ⇒ world(w) ⇒ knows(i, w, w)" "intro i w a x; apply reflK [a, x]"
  then  value says "Proved"

scene "belief is not"
  when  call attempt "Knowledge" "serialB, transB, euclidB" "∀ i w, agent(i) ⇒ world(w) ⇒ believes(i, w, w)" "intro i w a x; auto"
  then  value contains "Rejected: "

scene "and borrowing knowledge's law for belief is refused by name"
  when  call attempt "Knowledge" "serialB, transB, euclidB, reflK" "∀ i w, agent(i) ⇒ world(w) ⇒ believes(i, w, w)" "intro i w a x; apply reflK [a, x]"
  then  value contains "knows"

scene "and it is refused, not proved"
  when  call attempt "Knowledge" "serialB, transB, euclidB, reflK" "∀ i w, agent(i) ⇒ world(w) ⇒ believes(i, w, w)" "intro i w a x; apply reflK [a, x]"
  then  value contains "Rejected: "

scene "desire is not factive either"
  when  call attempt "Mind" "serialD, realism" "∀ i w, agent(i) ⇒ world(w) ⇒ desires(i, w, w)" "intro i w a x; auto"
  then  value contains "Rejected: "

scene "duty has an ideal where one was seeded, through this attempt"
  when  call attempt "Duty" "serialO" "∀ w u, idealSeed(w, u) ⇒ ideal(w, u)" "intro w u seeded; apply serialO [seeded]"
  then  value says "Proved"

scene "but what ought to be is not thereby what is"
  when  call attempt "Duty" "serialO" "∀ w, situation(w) ⇒ ideal(w, w)" "intro w s; auto"
  then  value contains "Rejected: "
