-- Adjudicator.hs — three agents disagree; one verdict comes out, and it is a veto, not a vote.
--
-- THE RULE, IN ORDER OF STRENGTH:
--
--   any agent walks      → walk
--   else any negotiates  → negotiate
--   else (someone voted) → buy
--
-- A VETO BECAUSE THE COSTS ARE NOT SYMMETRIC. A wrong "walk" costs a missed house. A wrong "buy" can cost
-- a default, a repair bill the buyer cannot meet, or both -- unbounded, where the other is bounded. So one
-- agent seeing ruin outranks two seeing a bargain, and a majority vote would be the wrong shape.
--
-- "EVERYONE SAID BUY" CANNOT BE WRITTEN IN HORN, which has no universal in a body. So it is written as
-- what it amounts to when every agent votes exactly once: somebody voted, nobody walked, nobody haggled.
-- The two negations are stratified -- `walked` and `haggled` depend on nothing that depends on them --
-- which is the same shape as `only_child` in the Kinship theory every rule language is first shown as.
theory Adjudicator (Agent, Case)
{
  def walks  (who: Agent, purchase: Case)
  def haggles(who: Agent, purchase: Case)
  def buys   (who: Agent, purchase: Case)

  law vetoed    = ∀ a p, walks(a, p)   ⇒ walked(p)
  law contested = ∀ a p, haggles(a, p) ⇒ haggled(p)
  law heard     = ∀ a p, buys(a, p)    ⇒ voted(p)
  law heard_too = ∀ a p, haggles(a, p) ⇒ voted(p)

  def verdict_walk     (purchase: Case) :- walked(purchase)
  def verdict_negotiate(purchase: Case) :- haggled(purchase) ∧ ¬ walked(purchase)
  def verdict_buy      (purchase: Case) :- voted(purchase) ∧ ¬ walked(purchase) ∧ ¬ haggled(purchase)

  -- WHAT EACH AGENT INTENDS, AS THE PANEL HEARS IT. The host records the plan an agent intends (`says`), and the
  -- plan's name is what makes it a walk, a haggle or a purchase: the host never translates one into the other.
  def says(who: Agent, purchase: Case, plan: String)

  law said_walk      = ∀ a p, says(a, p, "Walk")      ⇒ walks(a, p)
  law said_negotiate = ∀ a p, says(a, p, "Negotiate") ⇒ haggles(a, p)
  law said_buy       = ∀ a p, says(a, p, "Buy")       ⇒ buys(a, p)

  -- THE RULING, ONE ANSWER: at most one verdict holds of a purchase (the three are exclusive by construction), and
  -- it is read under the plan's own name.
  law ruled_walk      = ∀ p, verdict_walk(p)      ⇒ ruling(p, "Walk")
  law ruled_negotiate = ∀ p, verdict_negotiate(p) ⇒ ruling(p, "Negotiate")
  law ruled_buy       = ∀ p, verdict_buy(p)       ⇒ ruling(p, "Buy")

  query rulings(purchase: Case, how?: String) :- ruling(purchase, how)

  query walk_verdicts(purchase?: Case)      :- verdict_walk(purchase)
  query negotiate_verdicts(purchase?: Case) :- verdict_negotiate(purchase)
  query buy_verdicts(purchase?: Case)       :- verdict_buy(purchase)
}
