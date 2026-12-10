-- sorts.dm — classification that individuates (rules/Sorts.hs), and the theorems of Sorts.hp.
dream "sorts"
library "MLambda.AI.Logic.Scenes.Asked"

scene "classification climbs the whole order"
  when  call ask "Sorts" "Kind(tabby); Kind(cat); Kind(mammal); Kind(bird); Sub(tabby, cat); Sub(cat, mammal); Disjoint(cat, bird); Inst(fluffy, tabby)" "sorts_of" "fluffy" "sort"
  then  value says "cat, mammal, tabby"

scene "a thing in two disjoint sorts is a contradiction"
  when  call ask "Sorts" "Kind(cat); Kind(bird); Disjoint(cat, bird); Inst(chimera, cat); Inst(chimera, bird)" "impossible" "" "witness"
  then  value says "chimera"

scene "and disjointness reaches down into subsorts"
  when  call askAfter "Sorts" "Kind(tabby); Kind(cat); Kind(mammal); Kind(bird); Sub(tabby, cat); Sub(cat, mammal); Disjoint(cat, bird); Inst(fluffy, tabby)" "Inst(oddity, tabby); Inst(oddity, bird)" "impossible" "" "witness"
  then  value says "oddity"

scene "a consistent world reports no contradictions"
  when  call ask "Sorts" "Kind(tabby); Kind(cat); Kind(mammal); Kind(bird); Sub(tabby, cat); Sub(cat, mammal); Disjoint(cat, bird); Inst(fluffy, tabby)" "impossible" "" "witness"
  then  value says "(nothing)"

scene "sameness climbs the sort hierarchy"
  when  call ask "Sorts" "Kind(passenger); Kind(traveller); Sub(passenger, traveller); Same(alice, bob, passenger)" "sorts_sharing" "alice; bob" "under"
  then  value says "passenger, traveller"

scene "but it does not descend"
  when  call ask "Sorts" "Kind(person); Kind(passenger); Sub(person, passenger); Same(alice, bob, passenger)" "sorts_sharing" "alice; bob" "under"
  then  value says "passenger"

scene "theorem a_declared_kind_falls_under_itself"
  when  call status "Sorts" "a_declared_kind_falls_under_itself"
  then  value says "Proved"

scene "theorem subsumption_composes"
  when  call status "Sorts" "subsumption_composes"
  then  value says "Proved"

scene "theorem an_instance_climbs"
  when  call status "Sorts" "an_instance_climbs"
  then  value says "Proved"

scene "theorem an_instance_climbs_twice"
  when  call status "Sorts" "an_instance_climbs_twice"
  then  value says "Proved"

scene "theorem nothing_is_both"
  when  call status "Sorts" "nothing_is_both"
  then  value says "Proved"

scene "theorem disjointness_inherits"
  when  call status "Sorts" "disjointness_inherits"
  then  value says "Proved"

scene "theorem a_subsort_still_excludes"
  when  call status "Sorts" "a_subsort_still_excludes"
  then  value says "Proved"

scene "theorem sameness_climbs"
  when  call status "Sorts" "sameness_climbs"
  then  value says "Proved"

scene "theorem sameness_is_symmetric"
  when  call status "Sorts" "sameness_is_symmetric"
  then  value says "Proved"

scene "theorem sameness_composes"
  when  call status "Sorts" "sameness_composes"
  then  value says "Proved"

scene "Sorts.hp has these theorems, in this order"
  when  call claims "Sorts"
  then  value says "a_declared_kind_falls_under_itself, subsumption_composes, an_instance_climbs, an_instance_climbs_twice, nothing_is_both, disjointness_inherits, a_subsort_still_excludes, sameness_climbs, sameness_is_symmetric, sameness_composes"
