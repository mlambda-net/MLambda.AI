-- Checks.hb — what the scenes count and average over the corpus's columns, each one tensor law: an indicator
-- (`x = v` is 1 or 0) summed, or a mean over the rows an indicator keeps.
open Prelude.Statistics

-- How many entries equal a value, and how many lie below one.
fn countAt(x, v)    ↦ total(x = v)
fn countBelow(x, c) ↦ total(x < c)

-- How many rows lie below `c` in one column AND equal `v` in another.
fn countBelowAt(x, c, y, v) ↦ total((x < c) · (y = v))

-- How many entries are numbers at all: a gap read as NaN equals nothing, not even itself.
fn present(x) ↦ total(x = x)

-- How far a derived column is from what it should derive: zero when `age` is `sold − built` on every row.
fn ageGap(sold, built, age) ↦ total(abs(sold − built − age))

-- The mean of `x` over the rows whose `age` lies in [lo, hi).
fn meanInBand(x, age, lo, hi) ↦ total(x · (age ≥ lo) · (age < hi)) / total((age ≥ lo) · (age < hi))
