-- Identities.hs — almost nothing, for the same reason `Counting.hs` is almost nothing.
--
-- `ring` DECIDES AN IDENTITY FROM THE POLYNOMIAL ALGEBRA ALONE and `linarith` reads the hypotheses
-- in scope; neither consults a law. So this declares the sort the corpus quantifies over and one
-- predicate to hang a name on, and every claim in `Identities.hp` carries its own certificate.
--
-- NO ENGINE COMES FROM THIS, AND NONE IS WANTED: the package embeds it for the prover and generates
-- nothing from it. OVER Integer, so the prover reads + − · ≤ and whole numbers as Integer's and decides
-- them exactly (Identities.hp says why the fractions are cleared).
theory Identities (Integer)
{
  def valued(q: Integer)
}
