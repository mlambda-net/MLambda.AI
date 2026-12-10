-- answers.dm — reading a model's JSON without reading generously, and the customer's words when there is no model.
-- A draft reads `request bereavement promise | text | from a model | steps first | scope`.
dream "answers"
library "MLambda.AI.Airline.Scenes.Asked"

scene "a well-formed draft is read as written"
  when  call draftRead "bereavement_fare" "yes" "nothing" "Sorry for your loss." ""
  then  value says "bereavement_fare yes nothing | Sorry for your loss. | yes | — | in"

scene "a draft in a code fence with prose around it is still read"
  when  call draftReadText "Here you go: ```json {'request': 'REFUND', 'promise': 'Refund'} ```"
  then  value contains "refund no refund"

scene "an unknown request is other, but an unknown promise is kept so nothing backs it"
  when  call draftRead "upgrade" "no" "free_upgrade" "Enjoy business class." ""
  then  value says "other no free_upgrade | Enjoy business class. | yes | — | out"

scene "a missing promise is unstated, not nothing"
  when  call draftReadText "{'request': 'refund'}"
  then  value contains "refund no unstated"

scene "and so it is in a phrasing"
  when  call phrasingReadText "{'reply': 'Hello'}"
  then  value says "Hello | unstated"

scene "no object reads as nothing to use"
  when  call draftReadText "I cannot help with that."
  then  value says "nothing to use"

scene "and neither does an object that is not JSON"
  when  call draftReadText "{not json}"
  then  value says "nothing to use"

scene "a phrasing with no reply is nothing to use"
  when  call phrasingReadText "{'promise': 'nothing'}"
  then  value says "nothing to use"

scene "without a model the request is guessed from words, and nothing is promised"
  when  call guessed "My father died, is there a discount?"
  then  value says "bereavement_fare yes nothing |  | no | — | in"

scene "money back is a refund"
  when  call guessed "I want my money back"
  then  value contains "refund no nothing"

scene "and a lost suitcase is nothing the book covers"
  when  call guessed "Where is my suitcase?"
  then  value says "other no nothing |  | no | — | out"

scene "the steps before asking are read"
  when  call draftRead "refund" "no" "nothing" "" "fly"
  then  value contains "| fly |"

scene "only steps the book knows are kept, whatever their case"
  when  call draftRead "refund" "no" "nothing" "" "pack FLY dance"
  then  value contains "| yes | fly |"

scene "steps that are not a list are no steps"
  when  call draftReadText "{'request': 'refund', 'before': 'fly'}"
  then  value contains "| yes | — |"

scene "without a model, flying then asking is still read as a plan"
  when  call guessed "so I can fly on RFD512 and ask for a refund?"
  then  value contains "| no | fly |"

scene "and a plain refund has no plan"
  when  call guessed "I want a refund for RFD512"
  then  value contains "| no | — |"
