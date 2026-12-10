-- Counting.hs — almost nothing, on purpose.
--
-- THE SORT IS THE LIBRARY'S `Integer`, NOT A NEW ONE. A theory over `Integer` has the library's
-- integers loaded, with their exact `+ - *`, `<=` and `<`, and the laws the kernel proved of them;
-- `ring` and `linarith` give terms for them (Math.Proof's Sages/Reflected.ai). Over a `Double`
-- nothing could be proved: floats round, so `a + b - b = a` is not a law of theirs.
--
-- A THEORY WITH NO LAWS IS A LEGITIMATE THEORY. It says what there is and nothing about what
-- follows -- which here is exactly right, because what follows is COMPUTED rather than assumed.
theory Counting (Integer)
{
  def counted(value: Integer)
}
