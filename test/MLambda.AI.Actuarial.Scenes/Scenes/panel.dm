-- panel.dm — the adjudicator (rules/Adjudicator.hs): a veto, not a vote. Each scene names what the valuation, condition
-- and credit agents intend, in that order; the panel derives the ruling.
dream "panel"
library "MLambda.AI.Actuarial.Scenes.Asked"

scene "all three agents buying is a buy"
  when  call ruled "Buy Buy Buy"
  then  value says "Buy"

scene "one negotiation among buys is a negotiation"
  when  call ruled "Buy Negotiate Buy"
  then  value says "Negotiate"

scene "one agent seeing ruin outranks two seeing a bargain"
  when  call ruled "Buy Buy Walk"
  then  value says "Walk"

scene "and a walk outranks a negotiation too"
  when  call ruled "Negotiate Walk Buy"
  then  value says "Walk"

scene "the three agents can disagree about the same house"
  when  call ruled "Buy Negotiate Walk"
  then  value says "Walk"

scene "a purchase nobody voted on has no verdict"
  when  call ruledApart "Buy Buy Buy" "— — —"
  then  value says "h1 Buy; h2 —"

scene "two purchases are judged separately"
  when  call ruledApart "Buy Buy Buy" "Buy Buy Walk"
  then  value says "h1 Buy; h2 Walk"
