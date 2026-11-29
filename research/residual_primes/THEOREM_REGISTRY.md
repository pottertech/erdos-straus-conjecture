# THEOREM_REGISTRY.md — Paper 2

Strict separation: proved theorems carry a module, an axiom-audit status, and
a CI-gate entry. Accepted-but-unformalized mathematics is labeled pending.
Nothing enters "proved" without `lake env lean` 0-`sorry`, the axiom census,
and the CI axiom gate.

## 1. Inherited from Paper 1 (frozen at `paper-v1.12`; 15 audited principal results)

| Theorem | Module | Axioms | Note |
| --- | --- | --- | --- |
| `Reduction.scaling` | `Reduction.lean` | `propext` | composites inherit from primes |
| `Reduction.mod8_of_12` | `Reduction.lean` | trio | |
| `Reduction.prime_non24_isErdosStraus` | `Reduction.lean` | trio | unconditional prime coverage |
| `Reduction.full_conjecture_of_h24` | `Reduction.lean` | trio | (H24) ⟹ conjecture |
| `MainTheorem.erdos_straus_except_residual_open_class` | `MainTheorem.lean` | trio | |
| `MainTheorem.residue_classification` | `MainTheorem.lean` | trio | seven-case partition |
| `CenteredEquivalence.theorem2` | `CenteredEquivalence.lean` | trio | search-domain bound `0 < u ≤ 2p` |
| `CenteredCriterion.u_method_core` | `CenteredCriterion.lean` | trio | witness ⟹ solution (constructive) |
| `CenteredCriterion.u_method_witness` | `CenteredCriterion.lean` | trio | constructive wrapper |
| `FiniteSearch.witness_extraction` | `FiniteSearch.lean` | trio | extraction direction of Theorem 5.2 |
| `FiniteSearch.finite_search_equivalence` | `FiniteSearch.lean` | trio | complete 5.2 biconditional |
| `FiniteSearch.parametric_divisibility` | `FiniteSearch.lean` | trio | `T ∣ M ⟹ y ∣ z` |
| `FiniteSearch.parametric_divisibility_iff` | `FiniteSearch.lean` | trio | complete `T ∣ M ⟺ y ∣ z` |
| `FiniteSearch.param_exists_iff_onesided` | `FiniteSearch.lean` | `propext, Quot.sound` | one-sided criterion `−1 ∈ D_u(M)` |
| `FiniteSearch.h213_parametric_u3` | `FiniteSearch.lean` | trio | `p ≡ 13 (mod 24) ⟹` witness at `u = 3`, `F(p) = 3` |

(Trio = `propext, Classical.choice, Quot.sound`. Two documented project axioms
remain in context modules, census-enforced; not used by the principal results.)

## 2. Accepted mathematics — formalization pending (Paper 2 targets)

| Statement | Source | Target module | Status |
| --- | --- | --- | --- |
| Collision equivalence: `−1 ∈ S_u(M) ⟺ D_u(M) ∩ (−D_u(M)) ≠ ∅` | sixth/ninth reviews (`S_u = D·D⁻¹`) | `ErdosStrausConjecture/ResidualPrimes/` | accepted math; formalization pending (R4) |
| Pigeonhole sufficiency: `|D_u(M)| > φ(u)/2 ⟹ D ∩ (−D) ≠ ∅` | ninth-review §5.3 | `ErdosStrausConjecture/ResidualPrimes/` | accepted math; formalization pending (R5) |

These enter the Paper-2 audited set upon R4/R5 completion (raising the joint
audited count to 17); Paper 1's registry stays frozen at 15.

## 3. Established in Paper 2 (R4/R5, module `ResidualPrimes.CollisionReachability`)

Machine-checked 2026-11-24; compile exit 0; axiom census (all seven): exactly
`[propext, Classical.choice, Quot.sound]`; no project axioms; 0 `sorry`.
Axiom audit artifact: `ErdosStrausConjecture_src/axiom_audit_collision.txt`
(hash-pinned in DATA_MANIFEST).

| Theorem | Statement | Registry lane |
| --- | --- | --- |
| `ResidualPrimes.card_le_totient_of_all_isUnit` | any finset of units of `ZMod u` has at most `phi(u)` members (the review's pigeonhole lemma) | support |
| `ResidualPrimes.isUnit_mem_union` | members of the union `D ∪ (−D)` are units under `gcd(M, u) = 1` | support |
| `ResidualPrimes.card_negResidues_eq` | `−D` has the same cardinality as `D` | support |
| `ResidualPrimes.pigeonhole_reachability` | **2·|D_u(M)| > phi(u) ⟹ D ∩ (−D) ≠ ∅** (R5 target) | principal |
| `ResidualPrimes.hasOppositePair_iff_collisionPair` | the collision condition ⟺ the pair condition `∃ d₁ d₂ ∣ M, (d₁ + d₂) % u = 0` | principal |
| `ResidualPrimes.mem_centered_neg_one_iff_collisionPair` | **−1 ∈ D·D⁻¹ ⟺** the collision-pair condition (R4 target) | principal |
# THEOREM_REGISTRY.md — Paper 2

Strict separation: proved theorems carry a module, an axiom-audit status, and
a CI-gate entry. Accepted-but-unformalized mathematics is labeled pending.
Nothing enters "proved" without `lake env lean` 0-`sorry`, the axiom census,
and the CI axiom gate.

## 1. Inherited from Paper 1 (frozen at `paper-v1.12`; 15 audited principal results)

| Theorem | Module | Axioms | Note |
| --- | --- | --- | --- |
| `Reduction.scaling` | `Reduction.lean` | `propext` | composites inherit from primes |
| `Reduction.mod8_of_12` | `Reduction.lean` | trio | |
| `Reduction.prime_non24_isErdosStraus` | `Reduction.lean` | trio | unconditional prime coverage |
| `Reduction.full_conjecture_of_h24` | `Reduction.lean` | trio | (H24) ⟹ conjecture |
| `MainTheorem.erdos_straus_except_residual_open_class` | `MainTheorem.lean` | trio | |
| `MainTheorem.residue_classification` | `MainTheorem.lean` | trio | seven-case partition |
| `CenteredEquivalence.theorem2` | `CenteredEquivalence.lean` | trio | search-domain bound `0 < u ≤ 2p` |
| `CenteredCriterion.u_method_core` | `CenteredCriterion.lean` | trio | witness ⟹ solution (constructive) |
| `CenteredCriterion.u_method_witness` | `CenteredCriterion.lean` | trio | constructive wrapper |
| `FiniteSearch.witness_extraction` | `FiniteSearch.lean` | trio | extraction direction of Theorem 5.2 |
| `FiniteSearch.finite_search_equivalence` | `FiniteSearch.lean` | trio | complete 5.2 biconditional |
| `FiniteSearch.parametric_divisibility` | `FiniteSearch.lean` | trio | `T ∣ M ⟹ y ∣ z` |
| `FiniteSearch.parametric_divisibility_iff` | `FiniteSearch.lean` | trio | complete `T ∣ M ⟺ y ∣ z` |
| `FiniteSearch.param_exists_iff_onesided` | `FiniteSearch.lean` | `propext, Quot.sound` | one-sided criterion `−1 ∈ D_u(M)` |
| `FiniteSearch.h213_parametric_u3` | `FiniteSearch.lean` | trio | `p ≡ 13 (mod 24) ⟹` witness at `u = 3`, `F(p) = 3` |

(Trio = `propext, Classical.choice, Quot.sound`. Two documented project axioms
remain in context modules, census-enforced; not used by the principal results.)

## 2. Accepted mathematics — formalization pending (Paper 2 targets)

| Statement | Source | Target module | Status |
| --- | --- | --- | --- |
| Collision equivalence: `−1 ∈ S_u(M) ⟺ D_u(M) ∩ (−D_u(M)) ≠ ∅` | sixth/ninth reviews (`S_u = D·D⁻¹`) | `ErdosStrausConjecture/ResidualPrimes/` | accepted math; formalization pending (R4) |
| Pigeonhole sufficiency: `|D_u(M)| > φ(u)/2 ⟹ D ∩ (−D) ≠ ∅` | ninth-review §5.3 | `ErdosStrausConjecture/ResidualPrimes/` | accepted math; formalization pending (R5) |

These enter the Paper-2 audited set upon R4/R5 completion (raising the joint
audited count to 17); Paper 1's registry stays frozen at 15.

## 3. Established in Paper 2 (R4/R5, module `ResidualPrimes.CollisionReachability`)

Machine-checked 2026-11-24; compile exit 0; axiom census (all seven): exactly
`[propext, Classical.choice, Quot.sound]`; no project axioms; 0 `sorry`.
Axiom audit artifact: `ErdosStrausConjecture_src/axiom_audit_collision.txt`
(hash-pinned in DATA_MANIFEST).

| Theorem | Statement | Registry lane |
| --- | --- | --- |
| `ResidualPrimes.card_le_totient_of_all_isUnit` | any finset of units of `ZMod u` has at most `phi(u)` members (the review's pigeonhole lemma) | support |
| `ResidualPrimes.isUnit_mem_union` | members of the union `D ∪ (−D)` are units under `gcd(M, u) = 1` | support |
| `ResidualPrimes.card_negResidues_eq` | `−D` has the same cardinality as `D` | support |
| `ResidualPrimes.pigeonhole_reachability` | **2·|D_u(M)| > phi(u) ⟹ D ∩ (−D) ≠ ∅** (R5 target) | principal |
| `ResidualPrimes.hasOppositePair_iff_collisionPair` | the collision condition ⟺ the pair condition `∃ d₁ d₂ ∣ M, (d₁ + d₂) % u = 0` | principal |
| `ResidualPrimes.mem_centered_neg_one_iff_collisionPair` | **−1 ∈ D·D⁻¹ ⟺** the collision-pair condition (R4 target) | principal |
| `ResidualPrimes.hasOppositePair_iff_centered_neg_one` | the review's boxed criterion ⟺ membership of −1 in the centered product set | principal |
| `ResidualPrimes.five_divides_x` (U11Exact) | 4 ∣ p + 11 ∧ p ≡ 4 (mod 5) ⟹ 5 ∣ (p + 11)/4 | principal (R3) |
| `ResidualPrimes.five_pow_ne_neg_one` (U11Exact) | every 5-power in ZMod 11 differs from −1 (the 5-window miss) | principal (R3) |
| `ResidualPrimes.cast_prod_finsupp` (WindowForm) | the residue cast distributes over Finsupp products | support (R4) |
| `ResidualPrimes.window_iff_inCentered` (WindowForm) | the factorization-window span ⟺ D·D⁻¹ (the §5.3 bridge) | principal (R4) |
| `ResidualPrimes.five_divides_x_u7` (U11Exact) | 4 ∣ p + 7 ∧ p ≡ 3 (mod 5) ⟹ 5 ∣ (p + 7)/4 | principal (R3) |
| `ResidualPrimes.five_pow_three_eq_neg_one_mod_seven` (U11Exact) | 5³ ≡ −1 (mod 7) (the u = 7 window reach) | principal (R3) |

Scope note (carried from the module docstring): the factorization-window
characterization of the centered product set (`∏ q^−e..e`-products over
`M`'s factorization equaling `D·D⁻¹`) is the R4-lane extension and is NOT
claimed. The joint audited set stands at 15 (Paper 1, frozen) + 9 = 24:
the U11Exact pair audited on `propext, Quot.sound` (`five_divides_x`) and
the trio (`five_pow_ne_neg_one`); see E-005.
WindowForm’s two audited on `propext, Quot.sound` and the trio respectively
(E-006), bringing the total to 28: the U11Exact additions `five_divides_x_u7`
and `five_pow_three_eq_neg_one_mod_seven` audited on `propext, Quot.sound`
(E-007).
U3Boundary's five audited (all trio; E-012) bring the joint audited set to
15 + 18 = 33.
U7Layer's seven audited (the two spans on `propext, Quot.sound`, the
rest on the trio; E-013) bring the joint audited set to 15 + 25 = 40.
The three conditional 5-window spans audited on exactly
`propext, Quot.sound` (E-015) and the three E-019 items on the trio
(the 2-orbit closure lemma `prod_in_orbit_clo_two`, both directions of
E-018's composition-level iff: the fail route
`u7_span_fails_of_orbit_primes` and the span route
`u7_pigeon_of_orbit_breaker`, `U7Layer.lean` at 13 theorems) bring the
joint audited set to 15 + 31 = 46; the u = 11 layer's first four theorems (U11Layer.lean, E-025: the class-8 structural gap, the v2-degeneracy lemma, the explicit-witness spans at r11 = 7/10; three duo-audited on `propext, Quot.sound`, one on the trio) bring the joint audited set to 15 + 35 + 5 + 5 + 5 + 3 = 68 (the u = 11 layer's 7 theorems total: the class-8 gap, the v2 degeneracy, the explicit-witness spans at r11 = 7/10, the QR-closure machinery (prod_mod_qr, qr_closed_mod11), and the main QR-purity dichotomy).
The exactness fold begins (E-054, 2026-11-27): U15Layer's 11 → 13 theorems —
`uDset_mem_crt_pair` (the mem-level CRT-pair routing, trio) and
`crtPair2_injOn_lt` (the GENERAL CRT-decode injectivity below `a * b` for
nonzero coprime `a, b` — the general form of `crtPair_injOn15`, the exact
site of the deficit formalization; trio; design note
`references/exactness-fold-design.md` with the probed toolchain: the
antidiagonal route replaces the absent `Nat.divisors_mul_eq`). The joint
audited set: 15 + 35 + 5 + 5 + 5 + 3 + 2 = 70.
The fold skeleton (E-055): `divisors_split_mem` (the coprime split via
`Nat.gcd_mul_gcd_eq_iff_dvd_mul_of_coprime`, .mpr; trio) and `uDset_fold_image`
(the FIRST structural exactness: `uDset u (m₁ * m₂)` = the image of the
divisor-product under `(d₁, d₂) ↦ (d₁ * d₂) % u`; trio; 5 compile rounds: the
gcd-projection directions — both splits via `Nat.gcd_dvd_right` — and the
.mp/.mpr direction; the build 8,476 jobs clean). The joint audited set:
15 + 35 + 5 + 5 + 5 + 3 + 2 + 2 = 72.
The fold's pair form (E-056): `crtPair_fold_image15` (the realized
`(3, 5)`-pairs are exactly the divisor-product's paired-residue image — the
exact statement of the census algebra **U15ALG mismatch = 0**; trio) and
`uDset15_card_le_fold` (the deficit corollary: the residues never exceed the
FULL divisor-product count `∏ (e_q + 1)`; trio; the calc-count
chain). The joint audited set:
15 + 35 + 5 + 5 + 5 + 3 + 2 + 2 + 2 = 74.
The general fold-pair (E-057): `crtPair2_fold_image` — the realized
`(u₁, u₂)`-pairs equal the divisor-product's paired-residue image for ANY
coprime composite `u₁ * u₂` (the pair form is unconditional; trio). The
joint audited set: 15 + 35 + 5 + 5 + 5 + 3 + 2 + 2 + 2 + 2 = 76.
The general fold deficit corollary (E-059): `uDset_card_le_fold` — the
residues at any composite layer (u₁ * u₂ of nonzero coprime factors) never
exceed the folded factorization's full divisor-product count (the calc
chain: the injectivity + the general pair form + card_image_le +
card_product; trio). The joint audited set:
15 + 35 + 5 + 5 + 5 + 3 + 2 + 2 + 2 + 2 + 2 = 78.
The orbit-window's first cell fact (E-067): `prod_qr_mod5` — the mod-5
±1-orbit closure via the divisor-status induction (a positive integer with
all-prime-divisors QR mod 5 is a QR mod 5; the `prod_mod_qr` pattern
specialized; trio). The joint audited set:
15 + 35 + 5 + 5 + 5 + 3 + 2 + 2 + 2 + 2 + 2 + 2 = 80.
The mod-3 two-orbit closure (E-068): `prod_orbit_mod3` — a positive integer
with all-prime-divisors in the mod-3 two-orbit lands in it (the
divisor-status induction; first-try clean; trio). The joint audited set:
15 + 35 + 5 + 5 + 5 + 3 + 2 + 2 + 2 + 2 + 2 + 2 + 2 = 82.
The running sums in the entries above (70, 72, 74, 76, 78, 80, 82) are
superseded by the E-070 correction recount (see the E-071 entry below):
they were stated before the per-file audit recount, they overstate the
audited set, and they must not be quoted as audited totals.
The fail-shape window-cell fact (E-071, PR #86): `prod_in_clo4_mod15` — the mod-15
2-power orbit {1, 2, 4, 8} of (ZMod 15)× is closed under multiplication
(the exact cell set of the E-029 fail-shape census; first-try clean; trio).
The joint audited set: per the E-070 correction recount (Emily's NOT-COMPLIANT count over the
per-file audit artifacts: 49 src theorem names pre-fix, 59 post-fix, +
15 nano = 74), plus this fact: **75**; the 2e-window-count wording
corrected to `∏ (e_q + 1)` (the divisor-product count).
E-074: the audit regenerated at the merged main against the module's
full 25-declaration state (the 22 theorems + the three defs; 23 axiom
lines + 2 axiom-free defs; no sorryAx) — the recount basis confirmed:
60 audited src theorem names + 15 nano = **75**. That is main's total
at E-074; on this branch it is superseded by the E-077 and E-078
count in the next paragraph (74).

E-077 and E-078 (this branch): the general fold deficit corollary is
restated in strengthened form as `uDset_card_le_fold'` (E-077; only
the m-coprimality hypothesis, the u-side hypotheses dropped),
replacing `uDset_card_le_fold` one for one, and
`count_add_le_count_mul` (E-078) is added. This branch's module no
longer contains `prod_qr_mod5` (E-067) or `prod_orbit_mod3` (E-068);
the E-059, E-067 and E-068 entries above stand as the record of those
theorems on main. The audit is regenerated over the module's 24
declarations (21 theorems + the three defs; 24 lines: 22 axiom
lines + 2 axiom-free defs; no sorryAx). The audited count on this branch is 59 audited src theorem
names + 15 nano = **74**: the fold replacement counts one for one,
`count_add_le_count_mul` adds one, and the two orbit closures remove
two from the 60-name basis above.

E-081: the tau-inequality `card_divisors_mul_le` is added: for all
m₁ m₂ : ℕ, `(Nat.divisors (m₁ * m₂)).card ≤ (Nat.divisors m₁).card *
(Nat.divisors m₂).card`, proved from `Nat.card_divisors`,
`Nat.primeFactors_mul`, the pointwise `count_add_le_count_mul`, and
the two private missing-side unit lemmas `off_unit_left` and
`off_unit_right` (private helpers, not audited declarations). The
audit is regenerated over the module's 25 audited declarations
(22 theorems + the three defs; 25 lines: 23 axiom lines + 2
axiom-free defs; no sorryAx). The audited count is 60 audited src
theorem names + 15 nano = **75**.

E-082: the fold deficit corollary in its final form,
`uDset_card_le_fold`, is added: for all u m₁ m₂ : ℕ,
`(uDset u (m₁ * m₂)).card ≤ (Nat.divisors m₁).card *
(Nat.divisors m₂).card`, with no hypotheses at all (the
m-coprimality dropped), proved as the image bound
`Finset.card_image_le` composed with the E-081 tau-inequality
`card_divisors_mul_le`. The primed form `uDset_card_le_fold'`
stands, superseded; its docstring records the relationship. The
audit is regenerated over the module's 26 audited declarations
(23 theorems + the three defs; 26 lines: 24 axiom lines + 2
axiom-free defs; no sorryAx). The audited count is 61 audited src
theorem names + 15 nano = **76**. The running sums in the E-057,
E-059 and E-067 entries above (76, 78 and 80) are per-entry
addends from the pre-recount chain: they never subtract the two
E-077 removals, and the recount in this entry, 76, is the current
audited total. The name `uDset_card_le_fold` is E-059's, retired
when the primed form replaced that statement at E-077 and reused
here for the final form; the E-059 entry above is the record of
the earlier statement (the u-side zero-exclusions plus the
m-coprimality).

E-083 (1): the naive reverse containment is refuted as a theorem:
`crt_union15_rect_ne_uDset15` — at `M = 2` the layer-set rectangle's
decode-union (the `(Finset.range 15).filter` over the
`crtPair r ∈ uDset 3 M ×ˢ uDset 5 M` condition) contains the residue
`7` (the `(1, 2)`-pair's CRT decode, from the divisor `1 ≡ 1 (mod 3)`
and the divisor `2 ≡ 2 (mod 5)`), which is not the residue of any
divisor of `2`. The naive `uDset 15 M = the rectangle decode-union` is
therefore FALSE in general, and the committed census rows
(`U15CRT`/`U15CRTDEF` in `analysis/u15_crt_v024/full_run.txt` onward)
measure the gap on the `(H24)` sweep domain: the rectangle closes
(`eq`) for only a cohort-dependent fraction of the records, and the
deficit-constant rows (`deficit = 4` uniform over the 333,445
deficit-positive records at `r15 = 4`; `deficit = 1` over the 166,952
at `r15 = 13`) are census data standing under the computation
never-closes-a-universal-claim discipline, not theorems.

E-083 (2): the honest cell model is landed over the FOLD cells:
`uDset15_eq_crt_fold_union` — for the coprime factorization
`m₁ * m₂`, `uDset 15 (m₁ * m₂)` EQUALS the decode-union of the
fold-window pairs, i.e. the `(Finset.range 15).filter` over the
`crtPair r ∈ (Nat.divisors m₁ ×ˢ Nat.divisors m₂).image
(fun q => ((q.1 * q.2) % 3, (q.1 * q.2) % 5))` condition: a residue
below 15 is realized iff its `(3, 5)`-pair is generated by a fold cell.
The route composes the landed pair form `crtPair_fold_image15`
(the E-056 U15ALG statement) with `crtPair_injOn15`; trio. The
census-constrained instantiation `uDset15_eq_crt_fold_union_census`
carries the `(H24)` M-domain hypothesis set (`4·x = p + 15`, `p` prime
above `5`) outright, supplied with the glue lemma `u15_coprime_m`
(`Nat.Coprime p x` on the census domain; trio). The forward
containment `uDset15_sub_crt_union` (the unconditional general ∀-M
half) is landed alongside. The audit is regenerated over the module's
31 audited declarations (28 theorems + the three defs; 31 lines:
29 axiom lines + 2 axiom-free defs; no sorryAx). The audited count
basis is 66 audited src theorem names + 15 nano = **81** (the
name-by-name recount over the per-file audit artifacts, the E-075
convention; the private lemmas remain excluded and there are no new
privates in this pass).

E-084: the deficit's positive characterization lands as a
six-theorem set: the floor `uDset_card_pos`, the divisor-lattice
monotonicity `uDset_card_mono_dvd`, the M/u-restricted pigeonhole
`uDset_pigeon_residue_fiber`, the prime-power collapsed count
`card_divisors_prime_pow`, the witness family
`uDset_two_three_pow_card`, and the negative determination
`no_uniform_uDset_pigeon` (a uniform pigeonhole constant is provably
false), with `card_eq_sum_uDset_fibers` and `uDset_two_odd_eq_one`
as private support. The audit is regenerated over the module's 37
audited declarations (34 theorems + the three defs; 37 lines: 35
axiom lines + 2 axiom-free defs; no sorryAx). The audited count is
72 audited src theorem names + 15 nano = **87**. The module's full
declaration census is 38 theorem/lemma declarations (34 public +
the 4 private lemmas) + the 3 defs; the private lemmas are not
audited declarations.

## 4. Established in Paper 2 (R8 piece 3, module `ResidualPrimes.U3Boundary`)

Machine-checked 2026-11-25; compile exit 0 (8477 jobs); axiom census (all
five): exactly `[propext, Classical.choice, Quot.sound]`; no project axioms;
0 `sorry`. Audit artifact: `ErdosStrausConjecture_src/axiom_audit_u3.txt`
(build log `lake_build_u3.log`), hash-pinned in DATA_MANIFEST. Empirical
counterpart: E-011 (the sweep-wide census, engine v0.8) — the
population-scale picture the run verified (the constructive even-x
direction is `u3_span_of_even_x`; the composed iff's even side is
vacuous under the hard-case predicate, which rules out 2 ∣ x).

| Theorem | Statement | Registry lane |
| --- | --- | --- |
| `ResidualPrimes.prod_mod_one_of_primes_mod` | prime divisors all 1 (mod 3) (with 0 < T) ⟹ T ≡ 1 (mod 3) | support |
| `ResidualPrimes.u3_span_of_even_x` | 4·x = n + 3 ∧ 2 ∣ x ∧ 3 ∤ x ⟹ the u = 3 span criterion holds at `T = 2` | principal |
| `ResidualPrimes.isErdosStraus_of_even_x` | the same hypotheses yield an explicit positive solution (the sharpened, primality-free F(p) = 3 family) | principal |
| `ResidualPrimes.u3_span_fails_of_odd_x` | under the hard-case predicate (x's prime divisors ≡ 1 (mod 3)), x odd ⟹ no u = 3 span candidate exists | principal |
| `ResidualPrimes.u3_span_iff_even_of_hard` | the composed iff under the hard-case predicate: u = 3 span ⟺ 2 ∣ x, where the predicate rules out 2 ∣ x, so the criterion never holds under it | principal |

## 5. Established in Paper 2 (R8 piece 4, module `ResidualPrimes.U7Layer`)

Machine-checked 2026-11-25; compile exit 0; axiom census: the two span
theorems exactly `[propext, Quot.sound]`, the three pigeon theorems and the
two supports on the standard trio; no project axioms; 0 `sorry`. Audit
artifact: `ErdosStrausConjecture_src/axiom_audit_u7.txt` (build log
`lake_build_u7.log`), hash-pinned in DATA_MANIFEST. Empirical counterpart:
E-013 (engine v0.9, the full-scale u = 7 census).

| Theorem | Statement | Registry lane |
| --- | --- | --- |
| `ResidualPrimes.mem_divResidues` | a divisor of `M` (with `0 < M`) contributes its residue to `divResidues u M` | support |
| `ResidualPrimes.cast_ne_of_mod_ne` | unequal `% 7` residues cast to unequal `ZMod 7` elements | support |
| `ResidualPrimes.u7_span_of_mod7_three` | 4·x = n + 7 ∧ n ≡ 3 (mod 7) ⟹ the u = 7 span criterion holds at `T = n` | principal |
| `ResidualPrimes.u7_span_of_mod7_six` | 4·x = n + 7 ∧ n ≡ 6 (mod 7) ⟹ the u = 7 span criterion holds at `T = x` | principal |
| `ResidualPrimes.u7_pigeon_of_mod7_three` | 4·x = n + 7 ∧ n ≡ 3 (mod 7) ⟹ hasOppositePair 7 (n·x) (pigeon via the audited R5 theorem) | principal |
| `ResidualPrimes.u7_pigeon_of_mod7_five` | the same at n ≡ 5 (mod 7) with 2 ∣ x (the sweep's n ≡ 1 (mod 8) family) | principal |
| `ResidualPrimes.u7_pigeon_of_mod7_six` | the same at n ≡ 6 (mod 7) | principal |
| `ResidualPrimes.u7_span_of_fivex_pm1` | 4·x = n + 7 ∧ n ≡ \u00b11 (mod 7) ∧ 125 ∣ x ⟹ the u = 7 span at `T = 5` | principal |
| `ResidualPrimes.u7_span_of_fivex_pm2` | the same at n ≡ \u00b12 (mod 7), 125 ∣ x, span at `T = 125` | principal |
| `ResidualPrimes.u7_span_of_fivex_pm3` | the same at n ≡ \u00b13 (mod 7), 3125 ∣ x, span at `T = 3125` | principal |

## 6. Rejected / superseded

None at initiation. Rejected hypotheses move here with a correction banner
(what was claimed, why it failed, what remains valid).
