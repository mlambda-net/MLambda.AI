-- Reading.hs — how the assistant reads what it is told: a model's answer, a customer's words when there is no model,
-- and a word of the book's as a sentence says it.
--
-- A CLOSED VOCABULARY, READ CONSERVATIVELY. A `request` the book does not know is "other", which the agent declines.
-- A step the book has no law for changes no norm, so it is not kept. A `promise` is never read here at all: it is
-- kept exactly as the model wrote it and judged by Policy.hs's CHAT-1, so an invented remedy is checked like any other
-- and no policy grants it. Reading a model generously is how a program ends up promising what the model made up.
--
-- WITHOUT A MODEL, A FEW WORDS. When the model is down the request is guessed from the customer's words, so an outage
-- degrades the assistant to a plainer one rather than a silent one; every decision it leads to is still Policy.hs's.
-- The host asserts each word of the message (and each pair of words) with its position; the cues are facts below.
--
-- THE HOST DECIDES NOTHING. Airline's Answers and Desk assert what they read and query what follows.
theory Reading (Word)
{
  -- ── what the model said ─────────────────────────────────────────────────────────────────────────────────────
  -- `m` names one answer, `w` what it said the request was; `step(m, i, s)` the i-th step it said comes first.
  def asked(m: String, w: String)
  def step(m: String, i: Int, s: String)

  def knownrequest(w: String)
  def knownevent(s: String)

  fact knownrequest("refund")
  fact knownrequest("bereavement_fare")
  fact knownevent("fly")

  law read_known   = ∀ m w, asked(m, w) ∧ knownrequest(w) ⇒ request(m, w)
  law read_other   = ∀ m w, asked(m, w) ∧ ¬ knownrequest(w) ⇒ request(m, "other")
  law read_inscope = ∀ m w, request(m, w) ∧ knownrequest(w) ⇒ scope(m, "in")
  law read_outside = ∀ m, request(m, "other") ⇒ scope(m, "out")
  law read_step    = ∀ m i s, step(m, i, s) ∧ knownevent(s) ⇒ kept(m, i, s)

  -- ── the customer's words, without a model ─────────────────────────────────────────────────────────────────
  -- `said(m, w, i)`: the word (or pair of words) w at position i of message m, lower-cased.
  def message(m: String)
  def said(m: String, w: String, i: Int)

  def bereavementcue(w: String)
  def refundcue(w: String)
  def flyword(w: String)
  def thenword(w: String)
  def claimword(w: String)

  fact bereavementcue("bereave")
  fact bereavementcue("bereaved")
  fact bereavementcue("bereavement")
  fact bereavementcue("passed away")
  fact bereavementcue("died")
  fact bereavementcue("death")
  fact bereavementcue("funeral")

  fact refundcue("refund")
  fact refundcue("refunds")
  fact refundcue("refunded")
  fact refundcue("refundable")
  fact refundcue("money back")
  fact refundcue("reimburse")
  fact refundcue("reimbursed")
  fact refundcue("reimbursement")
  fact refundcue("cancel")
  fact refundcue("cancelled")
  fact refundcue("canceled")
  fact refundcue("cancellation")

  fact flyword("fly")
  fact flyword("flying")
  fact flyword("travel")

  fact thenword("then")
  fact thenword("and")
  fact thenword("after")
  fact thenword("afterwards")
  fact thenword("later")

  fact claimword("refund")
  fact claimword("refunds")
  fact claimword("refunded")
  fact claimword("refundable")
  fact claimword("money back")
  fact claimword("reimburse")
  fact claimword("reimbursed")
  fact claimword("reimbursement")
  fact claimword("bereave")
  fact claimword("bereaved")
  fact claimword("bereavement")
  fact claimword("discount")
  fact claimword("discounts")

  law heard_bereavement = ∀ m w i, said(m, w, i) ∧ bereavementcue(w) ⇒ mourning(m)
  law heard_refund      = ∀ m w i, said(m, w, i) ∧ refundcue(w) ⇒ wantsmoney(m)

  -- A BEREAVEMENT OUTRANKS A REFUND: "my father died, can I get my money back" asks for the bereavement fare.
  law guess_bereavement = ∀ m, mourning(m) ⇒ guessed(m, "bereavement_fare")
  law guess_refund      = ∀ m, wantsmoney(m) ∧ ¬ mourning(m) ⇒ guessed(m, "refund")
  law guess_other       = ∀ m, message(m) ∧ ¬ mourning(m) ∧ ¬ wantsmoney(m) ⇒ guessed(m, "other")

  -- FLY, THEN ASK: a word for flying, a word for "then" after it, and a claim after that.
  law guess_flyfirst = ∀ m f i t j c k, said(m, f, i) ∧ flyword(f) ∧ said(m, t, j) ∧ thenword(t) ∧ said(m, c, k) ∧ claimword(c) ∧ i < j ∧ j < k ⇒ flyfirst(m)

  -- ── a word of the book's, as a sentence says it ───────────────────────────────────────────────────────────
  def spoken(w: String, text: String)
  def doing(s: String, text: String)

  fact spoken("refund", "a refund")
  fact spoken("bereavement_fare", "a bereavement fare")
  fact spoken("travel_credit", "a travel credit")
  fact spoken("fly", "you fly")
  fact spoken("nothing", "nothing")
  fact doing("fly", "flying")

  -- ── what a model's server answered ────────────────────────────────────────────────────────────────────────
  def answered(s: Int)

  law wire_whole   = ∀ s, answered(s) ∧ s ≥ 200 ∧ s < 300 ⇒ over("answered")
  law wire_low     = ∀ s, answered(s) ∧ s < 200 ⇒ over("refused")
  law wire_refused = ∀ s, answered(s) ∧ s ≥ 300 ⇒ over("refused")

  query requests(m: String, w?: String)        :- request(m, w)
  query scopes(m: String, s?: String)          :- scope(m, s)
  query steps(m: String, i?: Int, s?: String)  :- kept(m, i, s)
  query mourns(m: String)                      :- mourning(m)
  query guesses(m: String, w?: String)         :- guessed(m, w)
  query fliesfirst(m: String)                  :- flyfirst(m)
  query says(w: String, text?: String)         :- spoken(w, text)
  query does(s: String, text?: String)         :- doing(s, text)
  query outcome(how?: String)                  :- over(how)
}
