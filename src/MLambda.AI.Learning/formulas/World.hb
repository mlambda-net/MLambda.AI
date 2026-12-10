-- World.hb — the cliff walk (Sutton & Barto §6.5), made smaller: three rows by seven.
--
--     row 0   .  .  .  .  .  .  .
--     row 1   .  .  .  .  .  .  .
--     row 2   S  C  C  C  C  C  G
--
-- Every step costs −1. Stepping onto C costs −100 and sends you back to S (state 14). Reaching G
-- (state 20) ends it. A state is row · 7 + column; the actions are up, right, down and left (0 to 3).
--
-- A WORLD IS RULES ABOUT WHERE YOU END UP, written here as arithmetic the way the learners are: an
-- indicator (`a = 2` is 1 or 0) in place of every branch, and a clamp in place of every wall. The
-- host only asks it, one step at a time.
--
-- THREE ROWS BY SEVEN, NOT THE TEXTBOOK'S FOUR BY TWELVE: the lesson needs a safe row and a row
-- beside the cliff, and nothing more.

fn rowOf(s)    ↦ floor(s / 7)
fn columnOf(s) ↦ s − 7 · floor(s / 7)

-- Down is one row more, up one less; right one column more, left one less.
fn riseOf(a) ↦ (a = 2) − (a = 0)
fn runOf(a)  ↦ (a = 1) − (a = 3)

-- THE WALLS ARE A CLAMP: a step off the grid leaves you where you were.
fn landedRow(s, a)    ↦ min(max(rowOf(s) + riseOf(a), 0), 2)
fn landedColumn(s, a) ↦ min(max(columnOf(s) + runOf(a), 0), 6)

-- The cliff is the bottom row between S and G.
fn cliffAt(r, c) ↦ (r = 2) · (c > 0) · (c < 6)
fn fellOff(s, a) ↦ cliffAt(landedRow(s, a), landedColumn(s, a))
fn landed(s, a)  ↦ 7 · landedRow(s, a) + landedColumn(s, a)

-- WHERE YOU ARE AFTER THE STEP, what it cost, and whether it ended the episode (1 or 0).
fn nextOf(s, a)   ↦ fellOff(s, a) · 14 + (1 − fellOff(s, a)) · landed(s, a)
fn rewardOf(s, a) ↦ −1 − 99 · fellOff(s, a)
fn doneOf(s, a)   ↦ (1 − fellOff(s, a)) · (landed(s, a) = 20)
