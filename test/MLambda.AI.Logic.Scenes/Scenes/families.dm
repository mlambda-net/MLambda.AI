-- families.dm — ancestors as a fixpoint, siblings behind a guard (rules/Families.hs), and the theorems of Families.hp.
dream "families"
library "MLambda.AI.Logic.Scenes.Asked"

scene "a parent is an ancestor, and recursion reaches the grandchild"
  when  call ask "Families" "Person(alice); Person(bob); Person(carol); Person(dave); Parent(alice, bob); Parent(alice, carol); Parent(bob, dave)" "ancestors" "alice" "descendant"
  then  value says "bob, carol, dave"

scene "ancestry does not run backwards"
  when  call ask "Families" "Person(alice); Person(bob); Person(carol); Person(dave); Parent(alice, bob); Parent(alice, carol); Parent(bob, dave)" "ancestors" "dave" "descendant"
  then  value says "(nothing)"

scene "two children of one parent are siblings"
  when  call ask "Families" "Person(alice); Person(bob); Person(carol); Person(dave); Parent(alice, bob); Parent(alice, carol); Parent(bob, dave)" "siblings_of" "bob" "other"
  then  value says "carol"

scene "from either of them"
  when  call ask "Families" "Person(alice); Person(bob); Person(carol); Person(dave); Parent(alice, bob); Parent(alice, carol); Parent(bob, dave)" "siblings_of" "carol" "other"
  then  value says "bob"

scene "and the guard stops a child being its own sibling"
  when  call ask "Families" "Parent(alice, bob); Parent(alice, carol)" "siblings_of" "bob" "other"
  then  value says "carol"

scene "an only child has no siblings"
  when  call ask "Families" "Person(alice); Person(bob); Person(carol); Person(dave); Parent(alice, bob); Parent(alice, carol); Parent(bob, dave)" "siblings_of" "dave" "other"
  then  value says "(nothing)"

scene "Families.hp has these theorems, in this order"
  when  call claims "Families"
  then  value says "a_parent_is_an_ancestor, a_grandparent_is_an_ancestor, three_generations_compose, a_parent_of_an_ancestor_is_an_ancestor"

scene "theorem a_parent_is_an_ancestor"
  when  call status "Families" "a_parent_is_an_ancestor"
  then  value says "Proved"

scene "theorem a_grandparent_is_an_ancestor"
  when  call status "Families" "a_grandparent_is_an_ancestor"
  then  value says "Proved"

scene "theorem three_generations_compose"
  when  call status "Families" "three_generations_compose"
  then  value says "Proved"

scene "theorem a_parent_of_an_ancestor_is_an_ancestor"
  when  call status "Families" "a_parent_of_an_ancestor_is_an_ancestor"
  then  value says "Proved"
