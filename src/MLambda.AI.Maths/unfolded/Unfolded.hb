-- Unfolded.hb — the same sum as Algebra.hb's `energy`, in a library that opens nothing.
--
-- A LIBRARY OF ITS OWN, ON PURPOSE. The compiler reduces a library's formulas with the laws of all its files and of
-- what they open, so beside Algebra.hb (which opens `Prelude.Trigonometry`) this sum would fold too. Here, alone in
-- unfolded/, it has no law to fold with.
--
-- NO LAW, SO NO FOLD. Without `Prelude.Trigonometry` there is no `pythagorean` to remove the sine and the cosine, so
-- this one takes both and adds their squares, in doubles: at x = 0.009 that is 0.9999999999999999, not 1. Set beside
-- `energy`, it shows what the law did: it did not compute the sum faster, it removed the computation.
fn computed(x) ↦ sin(x)² + cos(x)²
