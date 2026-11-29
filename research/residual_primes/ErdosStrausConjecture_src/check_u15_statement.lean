import ErdosStrausConjecture.ResidualPrimes.U15Layer

/- Statement-shape pin for `ResidualPrimes.no_uniform_uDset_pigeon`
(E-086 review repair, PR #100). The axiom audit prints dependency
lists only, so a statement-shape slip passes it silently: the E-084
form `¬ ∀ (K M : ℕ), …` refuted only the `K = 1` instance and
survived one review round. This ascription fails to elaborate if the
theorem's statement changes shape. Run with:
`lake env lean research/residual_primes/ErdosStrausConjecture_src/check_u15_statement.lean`
(exit 0 and the type below printed when the statement stands as
corrected; a shape change is an elaboration error). -/
#check (ResidualPrimes.no_uniform_uDset_pigeon :
  ∀ (K : ℕ), ¬ ∀ (M : ℕ), (Nat.divisors M).card ≤ K * (ResidualPrimes.uDset 2 M).card)
