# Paper 2 — Residual Prime Structure and Opposite-Residue Reachability in the Erdős–Straus Conjecture

**Subtitle:** A Structural Investigation of the Classical Modulo-840 Residual Classes

**Author:** Brodie Foxworth
**Status:** open research (living manuscript — grows as results are established)
**Post-freeze patch (unreleased):** v1.26.9-claim-accuracy (2026-12-15) — two text
corrections only, no mathematical content changed: (1) the `|D| ≤ 11` "pigeonhole-insufficient"
bound at :616 replaced by the measured E-095 distribution (`analysis/u31_rescue_v031/e095_d31_distribution.py`:
median 25, range 6–30, 2,423/2,613 ≥ φ(31)/2); (2) the undefined `n̄` notation at :407/:977 replaced
by its referent (`p ≡ QR (mod 11)` / "the p-QR classes"). v1.26.8 remains the frozen release at tag
`paper2-v1.26.8`; this patch needs an explicit release decision before any tag.

**Version:** v1.26.8 (2026-11-30, the FREEZE RELEASE per the v1.26.7 review's mathematical PASS ("we are done with the mathematical remediation cycle"): R-01-R8 the appendix release references synchronized to this final tag (no published tag overwritten; a fresh immutable tag paper2-v1.26.8 is cut); E-01-R8 the consolidated-ladder heading reads "per-layer population shares"; E-02-R8 the witness-scan's P ≤ M restriction stated in the absence descriptions; the remediation cycle is CLOSED — Paper 2 now frozen as the living research record of the census program, with the universal reachability obligation correctly open under the standing banner, the Lean follow-ups and the journal restructure recorded as separate future activities; the count basis 87 = 72 audited src theorem names + 15 nano unchanged; the tag paper2-v1.26.8 points here)
**Relationship to Paper 1:** Paper 1 (`ROUTE2_CONDITIONAL_REDUCTION.md`, frozen at
`paper-v1.12`) establishes the conditional reduction and the constructive
framework; this paper investigates whether that framework can resolve the
conjecture.

> **Standing banner.** The Erdős–Straus conjecture is open and is not proved by
> this program. Nothing in this manuscript states or implies otherwise.
> Computational results are reported as exactly that, with the bound named
> (`[10^7, 10^9)`). Computation never closes a universal claim.

## 1. Introduction

**Research objective.** For every prime `p ≡ 1 (mod 24)` (the residual class of
the hypothesis (H24) left open by Paper 1's reduction), establish the existence
of an admissible parameter

> `u ∈ {3, 7, …, 2p−3}`, `gcd(M, u) = 1`, `M = p(p+u)/4`,

such that the divisor-residue set

> `D_u(M) = { d mod u : d ∣ M }`

contains two opposite residues:

> **`D_u(M) ∩ (−D_u(M)) ≠ ∅`.**

The three established layers, inherited from Paper 1 (all machine-checked or
review-accepted there; see `THEOREM_REGISTRY.md`):

| Layer | Criterion | Meaning | Status |
| --- | --- | --- | --- |
| One-sided reachability | `−1 ∈ D_u(M)` | a parametric witness exists | machine-checked |
| Centered reachability | `D ∩ (−D) ≠ ∅` | an admissible divisor-span witness exists | accepted math; the collision-pair equivalence machine-checked (R4); the window equivalence + the constructive chain established mathematically; full Lean formalization pending (R4) |
| Erdős–Straus representation | `4/p = 1/x + 1/y + 1/z` | explicit constructive solution | machine-checked |

**The five notions this paper distinguishes** (the M-01 glossary; applied at
every occurrence of the word span below):

- **Opposite-residue collision**: `D_u(M) ∩ (−D_u(M)) ≠ ∅` — the centered
  pair condition at layer u.
- **Centered divisor-span witness**: the same pair condition read as a
  reachability statement; the implication One-sided ⟹ Centered ⟹
  Representation above is about this notion.
- **Census span criterion (the centered-span window)**: the predicate
  the census engines evaluate at a fixed layer — ∃ P ∣ M² with
  P ≡ −M (mod u) (Q = M²/P exact, both ≡ −M). By the collision-span
  equivalence below this is **equivalent** to centered reachability
  under the admissibility hypotheses — not merely implied by it. It is
  distinct from the z = my parametric construction, which is the
  one-sided criterion's route (M-01-R2/M-01-R3).
- **One-sided criterion**: ∃ d ∣ M with d ≡ −1 (mod u); it constructs a
  parametric solution (z = my) AND satisfies the census's centered-span
  window (P = M/d) — the E-088 bridge.
- **First-working-parameter (fw) classification**: the least admissible
  parameter at which the centered census span criterion succeeds.

**The collision–span equivalence (M-01-R3; verified numerically and by
the reviewer's derivations).** Under `M > 0`, `u > 1`, `gcd(M, u) = 1`
(the admissibility hypotheses):

```
D_u(M) ∩ (−D_u(M)) ≠ ∅  ⟺  ∃ P ∣ M² : P ≡ −M (mod u)
```

Collision ⟹ span: a collision pair `a, b ∣ M` with `a + b ≡ 0 (mod u)`
gives `P = a·(M/b)`, `Q = b·(M/a)` — both divide `M²` (valuations:
`α + e − β ≤ 2e`), `PQ = M²`, and `P ≡ a·M·b⁻¹ ≡ −M (mod u)` (and the
same for Q, using the inverses). Span ⟹ collision: given `P ∣ M²` with
`P ≡ −M`, set `g = gcd(P, M)`, `a = P/g`, `b = M/g` — valuations give
`a, b ∣ M` — and `g(a+b) ≡ 0 (mod u)` with `gcd(g, u) = 1` (as `g ∣ M`)
cancels to `a + b ≡ 0 (mod u)`. Two failure-side invariants follow immediately (C-02-R4), for every
admissible parameter u: **F(p) > u ⟹ D_u(M) ∩ (−D_u(M)) = ∅** (by the
definition of the first-working parameter and the equivalence — the
absence of collisions among genuine failures is a mathematical
invariant, not an empirical pattern), and **F(p) > u ⟹ 2|D_u(M)| ≤
φ(u)** (the contrapositive of the pigeonhole sufficiency). Proposed engine regression assertions for every layer — stated
mathematically here; they are NOT yet asserted in any census engine
(implementing them is the recorded engine-lane follow-up, and they would
have flagged the E-039 fate-gate defect automatically). With `F(p)` as defined below, the absent case is handled explicitly (`F(p) = +∞`, so
the guard below is simply true there):

```python
# Preconditions: u is admissible for p; collision_present and
# centered_span are independently evaluated (the two legs of the
# equivalence).
assert collision_present == centered_span          # the equivalence, always
if first_working_parameter > u:                    # the invariant: F(p) > u
    assert not collision_present                   # the no-collision invariant
    assert 2 * divisor_residue_count <= phi_u      # the pigeonhole contrapositive
if first_working_parameter == u:                   # F(p) = u: the span holds HERE
    assert collision_present                       # by definition of F(p)
```

The research framework then reads:

> One-sided reachability (−1 ∈ D_u(M)) ⟹ centered reachability
> (D_u(M) ∩ (−D_u(M)) ≠ ∅) ⟺ the census span criterion
> (∃ P ∣ M²: P ≡ −M (mod u)) — each constructively implying an
> Erdős–Straus representation.

**The constructive chain, completed (M-03-R4).** Given a span witness
`PQ = M²` with `P ≡ Q ≡ −M (mod u)`, define
`y = (M+P)/u` and `z = (M+Q)/u` — positive integers by the congruences —
and then `1/y + 1/z = u/(M+P) + u/(M+Q) = u(2M+P+Q)/(M² + M(P+Q) + PQ) =
u(2M+P+Q)/(M(2M+P+Q)) = u/M`, since `PQ = M²`. With
`x = (p+u)/4` and `M = px` this yields
`4/p = 1/x + 1/y + 1/z` — verified numerically (u = 11: the witness
constructions produce exact identities). The chain is self-contained:
one-sided ⟹ centered ⟺ census-span ⟹ a representation.

(A mathematical clarification, not a proof of universal reachability.
The Lean formalization `collision_iff_centered_span` — and
`centered_span_constructs_representation` for the chain just given —
remain the recorded formalization follow-ups; the existing
`CollisionReachability.lean` proves the pigeonhole ⟹ collision direction
and the centered equivalences, not yet the window form.) Each census
count below states which predicate it evaluates.

One-sided ⟹ centered; centered ⟹ representation (constructive). The open
problem is establishing the middle layer universally.

**Notation.** `D(m)` unqualified denotes the ordinary positive-divisor set
`{d : d ∣ m}`; `D_u(M)` (also `uDset u M`) denotes the divisor-residue set
`{d mod u : d ∣ M}`; `τ(M)` is the number of positive divisors of M. `x = (p+u)/4` with `M = p·x`; `x'` in the census records denotes `x`
itself (the census-labelling convention — see the u = 7 section's
restored semantics: the engines' v₂ buckets read v₂(x)). `T` is the span
candidate in the constructive span criterion `T ∣ M², T ≡ −M (mod u)`
(`u7Span` in the Lean). `F(p)` is the first-working parameter: for `A(p) = {3, 7, …, 2p−3}` the
admissible set and `S(p) = {u ∈ A(p) : D_u(M) ∩ (−D_u(M)) ≠ ∅}` the
successful set (the tested predicate: the census span criterion
∃ P ∣ M², P ≡ −M (mod u), stated exactly in the framework above —
equivalent to opposite-residue reachability by the collision–span
equivalence, and a more general condition than the one-sided divisor
criterion, which implies it rather than the reverse).

The first-working parameter of the prime `p` is then
`F(p) = min S(p)` when `S(p) ≠ ∅` and **`F(p) = +∞` when `S(p) = ∅`**,
where `M_u = p(p+u)/4` records the parameter dependency:
`S(p) = {u ∈ A(p) : D_u(M_u) ∩ (−D_u(M_u)) ≠ ∅}` (M-01-R5/M-03-R6:
universal reachability — `S(p) ≠ ∅` for every residual prime — is the
open question, so the ∞ case must be explicit for the failure-side invariants stated
above to hold without assuming the existence of a successful parameter; the admissibility and domain hypotheses still apply). `fw` in the census records denotes
the same first-working quantity. Overlined residues (M̄, x̄) are residues
modulo the layer u in context; where two layers' `x` values co-occur,
subscripts (x₃, x₇, x₁₁) read as each layer's own `(p+u)/4`. `pres` in the census rows is the record's residue-signature label — the
residue class whose span-side target realizes, e.g. `pres = 7` at
`r11 = 1` reading `7 = −4 (mod 11)` on the span-e targets; where a
per-residue signature LIST is meant, the rows say so. `U15ALG` is the
E-031 fold identity: the realized CRT-pair set at u = 15 = 3·5 equals
the divisor-product's paired-residue image (engine-verified 0-mismatch;
machine-checked under coprimality). H24 = the hard-case class: p ≡ 1
(mod 24), 5 ∤ p, and every odd prime factor of (p+3)/4 is 1 (mod 3)
(factor 2 exempt).

**Known sufficient condition.** `|D_u(M)| > φ(u)/2` implies the collision
(pigeonhole; `−D` is the image of `D` under a bijection of the unit group).
Neither universal reachability nor a universal cardinality guarantee has been
established. Empirically (Lane L1, Paper-1 release `7cb5360`), the pigeonhole
condition already concludes **99.48%** of first-working-parameter collisions
over the verified sweep population (3,177,642 of 3,194,231); the **delicate
class — collision present, `|D| ≤ φ(u)/2` — counts 16,589 primes (0.52%)** and
is the principal structural object of this paper.

## 2. Mathematical foundation

Inherited from Paper 1 without re-proof: the conditional reduction
(`Reduction.lean`), the constructive divisor criterion (`CenteredCriterion.lean`),
the finite-search equivalence (`FiniteSearch.lean`), the parametric
divisibility biconditional, the one-sided criterion, and the qualified Mordell
obstruction. Full registry: `THEOREM_REGISTRY.md`.

## 3. Residual prime classification

The classical mod-840 reduction restricts the unresolved prime classes to
`p ≡ 1, 121, 169, 289, 361, 529 (mod 840)`. Each class reduces mod 5
(`1, 1, 4, 4, 1, 4` respectively) — the two groups {1, 121, 361} and
{169, 289, 529} are separated by the prime's residue **mod 5** (`+1` vs `−1`),
which is the structure investigated in §5.

## 4. Computational research population

| Population | Size | Provenance |
| --- | --- | --- |
| Hard-case sweep `[10^7, 10^9)` | 3,194,231 | verified sweep (three independent engines agree) |
| (H24) hard cases | 2,364,031 | sweep artifact `h24_hard_cases` |
| Mod-840 hard cases | 795,913 | ninth-review engine, re-executed, byte-verified |
| Mod-840 nonparametric-only cohort | 22,222 | third-party engine `cls = 2` rows (per-class sums 5,502+5,028+1,939+1,916+5,737+2,100) |
| Pigeonhole-conclusive (Lane L1) | 3,177,642 (99.48%) | `analysis/collision_v01/` |
| Delicate class | 16,589 (0.52%) | fingerprinted sample committed |
| Delicate rescue census (E-011) | 16,589 / 16,589 pigeon-certified off-parameter (bound u ≤ 255) | `analysis/rescue_r8_v08/` |
| u = 11 3-fate census (E-024) | 1,949,770 fw=7 / 279,515 fw=11 / 134,746 fw>11 = 2,364,031 exact | `analysis/u11_gate_v021/` |
| u = 15 layer census (E-029) | 3 populated classes 788,009/787,457/788,565 = 2,364,031 exact; the spans 59,759 + the still-failers 74,987 = 134,746 exact | `analysis/u15_class_v023/` |
| u = 19 layer census (E-036) | all 18 classes populated; the spans 42,804 + the residual 32,183 = 74,987 exact | `analysis/u19_class_v027/` |
| u = 23 layer census (E-037) | all 22 classes populated; the spans 21,626 + the residual 10,557 = 32,183 exact | `analysis/u23_class_v028/` |
| u = 31 layer census (E-039) | all 30 classes populated (u = 29 structurally empty); the spans 4,668 + the residual 5,889 = 10,557 exact (superseded, E-072) | `analysis/u29_class_v029/` |
| u = 31 delicate rescue (E-041) | 2,613/2,613 off-parameter pigeon-rescued, zero no-sites | `analysis/u31_rescue_v031/` |
| u = 35 layer census (E-043) | the chain-critical cells; the spans 691 + the residual 5,198 = 5,889 exact (the rescue 11.73%) (superseded, E-072) | `analysis/u35_class_v032/` |
| u = 39 layer census (E-044) | the chain-critical cells; the spans 733 + the residual 4,465 = 5,198 exact (the rescue 14.10%) (superseded, E-072) | `analysis/u39_class_v033/` |
| u = 43 layer census (E-046) | the chain-critical cells; the spans 192 + the residual 4,273 = 4,465 exact (the rescue 4.30%) (superseded, E-072) | `analysis/u43_class_v034/` |
| u = 47 layer census (E-048) | the chain-critical cells; the spans 303 + the residual 3,970 = 4,273 exact (the rescue 7.09%) (superseded, E-072) | `analysis/u47_class_v035/` |
| u = 51 layer census (E-050) | the chain-critical cells; the spans 36 + the residual 3,934 = 3,970 exact (the rescue 0.90%) (superseded, E-072) | `analysis/u51_class_v036/` |
| u = 55 layer census (E-052) | the chain-critical cells; the spans 49 + the residual 3,885 = 3,934 exact (the rescue 1.24%) (superseded, E-072) | `analysis/u55_class_v037/` |
| the exactness program (E-054–E-057) | the fold skeleton, the CRT-pair form (U15ALG = 0 as a theorem), the general fold-pair form, the deficit corollary; U15Layer at 18 theorems + 3 defs | `ErdosStrausConjecture/ResidualPrimes/U15Layer.lean` |
| the general deficit corollary (E-059) | the general exactness family complete: the exact divisor-product fold (over the coprime factorization, as stated) + the CRT pair encoding (under its own applicability hypotheses) + the general deficit corollary — the final cardinality upper bound requires no coprimality hypothesis, but that freedom does not transfer to the exact fold equality, whose domain remains the coprime factorization; U15Layer at 19 theorems + 3 defs | `ErdosStrausConjecture/ResidualPrimes/U15Layer.lean` |
| u = 59 layer census (E-061) | the chain-critical cells; the spans 44 + the residual 3,841 = 3,885 exact (the rescue 1.13%) (superseded, E-072) | `analysis/u59_class_v038/` |
| u = 63 layer census (E-063) | the chain-critical cells; the spans 10 + the residual 3,831 = 3,841 exact (the rescue 0.26%) (superseded, E-072) | `analysis/u63_class_v039/` |
| u = 67 layer census (E-065) | the chain-critical cells; the spans 2 + the residual 3,829 = 3,831 exact (the rescue 0.05%, the floor); the census program closed (superseded, E-072) | `analysis/u67_class_v040/` |
| the orbit-window cell facts (E-067/E-068) | the (mod 3, mod 5) pair-orbit closures (the mod-5 QR pair {1,4}, the mod-3 two-orbit), landed as theorems at E-067/E-068 and removed from U15Layer at E-077 | `ErdosStrausConjecture/ResidualPrimes/U15Layer.lean` |

The layer-census rows from E-039 on print the residuals and rescue rates as
reported at the time; the 10 table rows marked (superseded, E-072) carry the
fate-list artifact's inflated residuals. The corrected chain is stated in
the CORRECTED (E-072) note at the manuscript's close.

**Scope guard and the cohort's precise definition (M-05-R5).** The
"nonparametric-only" classification is PER-FIRST-WORKING-PARAMETER: the
third-party engine partitions each record at its own `F(p)` by the
span-witness scan bounded by M (the M²-divisor window, `d ≤ M`, target
`d ≡ −M (mod u)`): cls 0 = every
qualifying witness ≤ M divides M (a parametric witness exists — i.e. a
one-sided witness at this layer — AND no nonparametric witness);
cls 1 = both witness classes exist ≤ M (the source's precedence picks
this over cls 0 whenever a nonparametric witness exists — verify:
`cls = par ? (non ? 1 : 0) : 2`, read directly from
`third_party_independent_mod840.cpp`); cls 2 = **no qualifying witness
≤ M divides M** — every witness of the
centered-span criterion at the first-working layer is nonparametric (all
qualifying witnesses ≤ M — the canonical smaller member of each
complementary divisor pair). The cls-2 condition is exactly the
absence of a one-sided witness at that layer, by the reversible identity
`P ∣ M, P ≡ −M (mod u)` ⟺ `M/P ≡ −1 (mod u)` (P = M/d with d ≡ −1; both
directions hold since M is a unit mod u). The classification is
per-first-working-layer and says nothing about other admissible
parameters — not a "no one-sided witness in range" claim. The 22,222-prime cohort is
a research starting point, not the complete unresolved domain: every
cohort prime already has a valid representation; the eventual universal
proof addresses all residual primes.

## 5. Modulo-5 structural separation

The twelfth review's observation: nonparametric-only rates group by the
prime's residue modulo 5 — `p ≡ 1 (mod 5)` at 4.09% vs `p ≡ 4 (mod 5)` at
1.50% (2.73×). Registry entry: `HYPOTHESIS_REGISTRY.md` (H-1, status:
empirical association, mechanism open). R2 quantifies: delicate rates by
mod-5 group, first-working-parameter distributions by mod-5 group, and
candidate explanations.

## 6. Divisor-residue set growth

Cardinality and subgroup structure of `D_u(M)`; the margin distribution
`2|D| − φ(u)` (Lane L1 histogram) and lower bounds on `|D|` from the distinct
prime factors of `M`.

## 7. Opposite-residue collisions

Structural sufficient conditions beyond the cardinality bound; the delicate
class's small-residue collision mechanism.

## 8. Parameter-layer analysis

Exact structural classifications for individual parameter layers (the
`MOD31_EXACT_REDUCTION.md` pattern from Paper 1's repository).

## 9. Universal reachability

Candidate lemmas and remaining proof obligations for
`∀ p ≡ 1 (mod 24): ∃ u: D_u(M) ∩ (−D_u(M)) ≠ ∅`.

**E-011 empirical base (2026-11-25).** Over the verified sweep [10^7, 10^9)
(3,194,231 hard-case primes, MISMATCH 0), the existential cardinality target
(∃ admissible `u` with `|D_u(M)| > φ(u)/2`) is certified for the ENTIRE
population at the bound `u ≤ 255`: 3,177,642 (99.48%) by the pigeon bound at
the first-working parameter, and each of the remaining 16,589 delicate
records by an off-parameter admissible pigeon site (`rescued_pigeon` =
16,589/16,589; zero no-pigeon records; 59 distinct site layers with a
nearest-layer concentration). The sweep-wide sub-first-working census
(3,042,449 span-failing admissible sites: zero collisions, zero pigeons)
verifies the chain pigeonhole ⟹ collision ⟹ centered span at population
scale. This is computational support for the target, not a universal proof;
the theorem attempt continues against the registry-tracked mechanisms
(`research/residual_primes/EXPERIMENT_LOG.md`, E-011).

**Exact one-layer classifications (R8, E-012–E-018).** Within a single
parameter layer the span criterion is now settled in both directions, with
the machine-checkable statement and the census that tests it kept strictly
apart.

*The u = 3 layer (E-012).* For `4·x = n + 3` with `n` prime: the constructive
side is that every even `x` with `3 ∤ x` spans at `T = 2` (the
`n ≡ 5 (mod 8)` family, Paper 1's unconditional `p ≡ 13 (mod 24)` class);
the exclusion side is that under the hard-case predicate on `x` (every prime
divisor `≡ 1 (mod 3)`, no exemption) no span candidate exists. The predicate
itself rules out `2 ∣ x` (it would force `2 ≡ 1 (mod 3)`), so under the
predicate the criterion never holds: the composed iff
(`u3_span_iff_even_of_hard`) is correct as stated, and its even side is
vacuous under the predicate — the two results must not be conflated.

*The u = 7 layer (E-013/E-016, the population split).* For
`4·x = n + 7`, `n ≡ 1 (mod 24)`: the residue classes `r7 ∈ {3, 5, 6}` of
`n` span outright. For `r7 ∈ {3, 6}` the certificate is `{1, n, x, n·x}`
(four residues pairwise distinct: at `r7 = 3`, `x ≡ 6`, `n·x ≡ 4`; at
`r7 = 6`, `x ≡ 5`, `n·x ≡ 2`). For `r7 = 5` that certificate collapses —
`x ≡ 2n (mod 7)` gives `x ≡ 3`, `n·x ≡ 1`, only three distinct residues —
and the correct certificate is `{1, 2, n, 2n}`: since `n ≡ 1 (mod 8)`,
`x = (n+7)/4` is even, so `2 | x` and `2n | n·x`, giving residues
`{1, 2, 5, 3}` — four distinct. This is exactly the split the Lean proof
carries: `u7_pigeon_of_mod7_three`/`u7_pigeon_of_mod7_six` certify
`{1, n, x, n·x}` for the classes 3 and 6, while
`u7_pigeon_of_mod7_five` takes the hypothesis `2 ∣ x` and certifies
`{1, n, x, 2}` (E-088 correction: the v1.26 prose wrongly claimed the
{1, n, x, n·x} certificate for all three classes; an independent review
caught the collapse at `r7 = 5` — the Lean was correct throughout). The remaining classes `r7 ∈ {1, 2, 4}` —
1,194,364 sweep records — split at a composition-level boundary that the
v0.14 census tests on the 5-free population. Here `x'` denotes **`x` itself** — the census records' labelling
convention (the engine's v₂ buckets count `v₂(x)`: the source computes
`c = x; while (c % 2 == 0) c /= 2`; the engines' "(always odd here)"
remark refers to u = 11, where `x = (p+11)/4 = 6k+3` is indeed always
odd). The 2-adic valuation `v₂(x') = v₂(x) ≥ 1` is the sweep's meaningful
statistic (the D -set 2-shapes `{1, 2}` at `v₂ = 1`, `{1, 2, 4}` at
`v₂ ≥ 2`, come from the powers `2^j, 0 ≤ j ≤ v₂(x)` in the divisor
window — the parity-slip exemption applies to the ODD-prime scans, not to
the divisor window): for the 795,913 records with `5 ∤ x'` (381,652 span + 414,261 fail), the u = 7 span holds **exactly
when `x'` has an odd prime divisor with residue `3`, `5`, or `6 (mod 7)`**
(0-mismatch; per-class cells 259,654 / 260,036 / 276,223). The remaining
398,451 spanners carry `v₅(x') ≥ 1` and satisfy the same condition by
arithmetic — the prime `5` itself has residue `5 (mod 7)`, and no fail
record is 5-divisible — so the classification

> **for `p ≡ 1 (24)` at `r7 ∈ {1, 2, 4}`: the u = 7 span holds iff
> `x'` carries an odd prime divisor outside `{1, 2, 4} (mod 7)`**

covers all 1,194,364 records, census-tested on 795,913 of them.

*The mechanism (E-014/E-016/E-017, H-7).* The failing records are exactly
whose divisor-residue sets never leave the 2-orbit closure: the fail
D-sets are fixed shapes, `{1, 2}` (38,813 records, all at `v₂(x') = 1`)
and `{1, 2, 4}` (96,161 / 135,528 / 143,759 per class) — always inside
`{1, 2, 4}`, never a generator or 6; the depth-0 spanners of `r7 = 2/4`
carry *both* order-6 generators as divisor-residues (124,508/124,508 and
132,464/132,464, 0-miss). The 5-primality reading that the E-014 entry
first stated was falsified by the E-015 depth census (381,652 depth-0
spanners are 5-free) and is corrected in the log, not silently rewritten.
The u = 7 hard core — the 414,261 fail records, **17.52% of the (H24)
class** — is fully rescued off-parameter by the E-011 census (zero
no-pigeon records at any admissible `u' ≤ 255`).

*The u = 11 prime layer (E-021–E-026; the composite layers begin at
u = 15).* The same
program run at the next H24-compatible layer, `u = 11`, with the census
corrected once and the correction stated in place (the historical trace lives
in the log entries; the facts below are the corrected ones).

**The class census and the empty class (E-021).** The H24 records distribute
over nine populated residue classes mod 11 (`r11 ∈ {1, 2, 3, 4, 5, 6, 7, 9,
10}`); the class `r11 = 8` is empty, and the gap is structural: `4·x = p + 3`
with `p ≡ 8 (mod 11)` forces `11 | x` (since `p + 3 ≡ 0 (mod 11)` and
gcd(4, 11) = 1), whose odd prime factor 11 carries `11 % 3 = 2`,
violating the hard-case predicate (every odd prime factor
`≡ 1 (mod 3)`). The span rates split into tiers — `r11 ∈ {7, 10}` at
17.33% / 17.41%, `r11 ∈ {2, 6}` at 15.25% / 15.28%, the rest at 7.44–8.90% —
and the u = 11 layer's own span total is 279,515 (11.82% of H24).

**The Legendre split and the QR-purity dichotomy (E-021/E-022).** At mod 11
the quadratic residues are `QR = {1, 3, 4, 5, 9}` (with −1 a non-residue,
`11 ≡ 3 (mod 4)`), and the span condition reads on the odd-prime-factor composition. The
discriminative predicate is the negation of QR-purity: since
`x = (p+11)/4 = 6k+3` for every `p = 24k+1`, `x` always carries the factor
3 — itself a QR mod 11, so a "QR-carrying factor exists" is vacuous as a
discriminator. The meaningful negative determination (the Lean theorem
`u11_span_fails_of_qr_pure_x`, `U11Layer.lean:215`, machine-checked)
runs under **both** its hypotheses `p mod 11 ∈ QR₁₁` AND `x` QR-pure:
**for p mod 11 in QR₁₁, if every prime factor of `x` is a QR modulo 11,
then every divisor of `M² = (p·x)²` is a QR; since M is then a QR and
−1 is a non-QR mod 11, the target −M is a non-QR residue and the census
span criterion fails.** (M-01-R4 correction: the v1.26.3 prose dropped
the p-QR hypothesis — without it p itself, a divisor of M², can carry
the non-QR residue; the Lean declaration carries it as its `hqr`
argument. The census corroboration is exact: in the p-QR classes the
cnt = 0 cells — x QR-pure — are 100% fail rows.) The contrapositive
carries the same restriction: `p mod 11 ∈ QR₁₁` and a spanning u = 11
record ⟹ `x` carries a prime factor with a non-QR residue.

**The sufficiency claim in the p-non-QR classes is retired (M-02-R4).**
In the classes `p mod 11 ∈ {2, 6, 7, 10}` the non-QR carrier's
existence is *automatic*: `x = (p+11)/4 ≡ 3p (mod 11)` with 3 a QR
transports p's non-QR character to x, and x's factorization then carries a total
multiplicity of the non-QR prime factors that is odd, so at least one
non-QR prime factor occurs with an odd exponent (the total exponent sum of the non-QR primes is ≡ 1 (mod 2); the
proved aggregate parity statement — the census's observed per-record split by multiplicity
parity is the separate, census-level relationship) — so that
condition cannot discriminate there. The committed cells refute the
bare sufficiency as well (the v021-gate census `U11PCNT3`: at `r11 = 2`,
the one-non-QR-carrier cell holds 5,843 fail records). The discriminating
structure inside those classes is the non-QR carrier's multiplicity
parity interacting with the count gradient — a per-cell census fact, not
a sign condition; the earlier "sufficient in exactly {2, 6, 7, 10}"
reading is withdrawn as not census-faithful. In the
QR classes `{1, 3, 4, 5, 9}` the condition is necessary-not-sufficient, and
the impure cells decompose further: the parity lock (the non-QR odd-prime
multiplicities are even in the p-QR classes, odd in the non-QR classes,
exactly at full scale) and the count gradient (the span rate decays 0% →
13.79% → 6.28% → 0% over the non-QR counts 0/2/4/6+ at `r11 = 1`; the
residue signature `pres = 7` runs at 5.93% against 17.01–21.24% for the other
pres at equal counts, with the algebraic reading `7·9 ≡ 8 (mod 11)` on the
span-e targets).

**The route census (E-023).** The span criterion at u = 11 — ∃ P ∣
`p²x²` with `P ≡ −M (mod 11)` — has the complete divisor decomposition
`P = p^j·e` with `j ∈ {0, 1, 2}` and `e ∣ x²` (`gcd(p, x) = 1`). The
complementary divisor `Q = M²/P` swaps `j ↔ 2 − j`, so the `j = 2` branch
pairs with the `j = 0` branch through their co-divisors: two *effective*
routes, `P = e` (`e ∣ x²`, `e ≡ −M̄`) and `P = p·e` (`e ≡ −x̄`), with the
ordinary-divisor window (`e ∣ x`) as the core case and a small minority
requiring the full squared window (`e ∤ x`, `e ∣ x²`) — the census isolates
that minority at 2.0% of `r11 = 1`, 0.7% at `r11 = 4`, 1.46% at `r11 = 2`,
zero elsewhere (concentrated in the classes that also fail at u = 7). The
census is exact 0-mismatch.

**The fate-gate correction (E-024), stated in place.** The first u = 11
census (E-021 part 1) gated its cells on `first(p) ≠ 11` rather than on the
record's fate, mixing the fw = 7 spanners into the failure analysis — an error
the route census and a single prime ground-truth exposed. The corrected
3-fate census: **fw = 7 spanners 1,949,770 (82.48%), fw = 11 spanners 279,515
(11.82%), true fw > 11 failers 134,746 (5.70%)** — the populations sum to
2,364,031 exactly, and the rescue chain closes exactly:
279,515 + 134,746 = **414,261 = the E-014 u = 7 failing total**, i.e. the
u = 11 layer rescues precisely **67.47%** of the u = 7 failures. The
consequences, stated in place: the earlier "67.80% collision census" is
withdrawn (collisions among the *true* fw > 11 failers are 0, matching u = 7 —
the observed absence agrees with the general failure-side invariant
established in the framework (F(p) > u ⟹ no collision), and the census
rows are its computational validation rather than evidence needed to
prove it); the parity lock, the count gradient, and the class-8 gap survive;
and the |D| = φ(u)−1-implies-failure heuristic is retired as a detection
heuristic, not a law.

**The fw = 7 fate cells (E-026).** The observed u = 7 first-working proportions are similar across the
populated u = 11 residue classes: the fw = 7 spanner population sits at
213,553–217,315 per class (82.5%, spread 1.7%) — an observed similarity of
proportions, not an established independence (no contingency test is
claimed). The
class-constant ~116.3k QR-pure population of the QR classes (E-021 part 2's
mixed reading) decomposes exactly into 92,419 fw = 7 spanners + 23,816
fw > 11 failers per class — the QR-pure records split 79.5% span-at-7 /
20.5% fail-through-11 — and the fw > 11 failers are overwhelmingly QR-pure
(23,816 / 26,060 = 91.4% at `r11 = 1`), the failure-side shape of the
QR-purity dichotomy.

*The u = 15 layer (E-029–E-032, the first composite layer).* The program's
first squarefree-composite parameter, `u = 15 = 3·5` (composite parameters with
`p ≡ 1 (mod 4)` are integral for the (H24) class exactly when `u ≡ 3 (mod 4)`
(this makes `4 | p(p+u)`), which removes `u = 5` a priori; within the permitted
range `3 ≤ u ≤ 2p − 3` these parameters also satisfy the required coprimality
`gcd(u, M) = 1` (M = p·x with `x = (p+u)/4`). The argument: the only positive
multiple of `p` in range is `p` itself, which has the wrong residue modulo 4,
therefore `p ∤ u` (u is not a
multiple of p — the range's only p-multiple is p itself, of the wrong
mod-4 residue), and since p is prime `gcd(p, u) = 1`. As `u` is odd,
`gcd(4, u) = 1`, and `4x = p + u` gives `gcd(x, u) = gcd(p, u) = 1`. The
product of two integers coprime to `u` is coprime to `u`, hence
`gcd(px, u) = 1`.
The congruence alone does not give admissibility (`u = 3p` has the right
residue and fails coprimality, and lies out of range) — the layer chain runs 3, 7, 11, 15, 19, …). Two findings
carry the layer:

**Three populated classes, one structural exclusion, one inert class
(E-029).** The census finds exactly three populated classes (`r15 ∈ {1, 4,
13}`, 788,009 / 787,457 / 788,565 = 2,364,031 exact); the class `r15 = 7` is
empty and the gap is structural: its H24 primes (`p ≡ 97 (mod 120)`) carry
`5 | (p + 3)/4` always, so the hard-case predicate (every odd prime factor
`≡ 1 (mod 3)`) rejects the whole class — the same shape as the class-8 gap of
the u = 11 layer. The class `r15 = 13` is populated but contributes nothing to this layer's
unresolved cohort: none of its records enters the u = 15 first-working
census — all 788,565 having been
resolved earlier (`fw ∈ {7, 11}`). Admissibility is automatic here: for the
sweep primes `M15 = 4p² (mod 15)` is always a unit, so no record is
inadmissible, and the `fw = 3` boundary of E-012 extends (`fw = 3` count =
0). **The rescue chain closes exactly:** the u = 15 spans 59,759 plus the
true `fw > 15` failers 74,987 equal the E-024 true-u-11-failers 134,746
exactly — the u = 15 layer rescues **44.35%** of the u = 11 failures, and the
population still failing through every layer tested is now **74,987 = 3.17%
of (H24)**. Zero collisions among the true failers (the pattern holds), the
fail D-sets are fixed shapes again (inside the 2-orbit closure
`{1, 2, 4, 8}` mod 15), and every u = 15 spanner is pigeon-conclusive
(`|D| ∈ {6, 7, 8}`, uniformly `|D| = 8` at `r15 = 4`).

**The CRT pair-set algebra, made exact (E-030/E-031).** Compositeness makes
the Chinese remainder the structural question: the divisor-residue set
`D15 = {d mod 15 : d | M15}` projects to divisor sets `D3` and `D5`, and
`|D15| ≤ |D3| · |D5|` with a NON-free pairing — the deficit
`|D3|·|D5| − |D15|` is class-lawed at three of the four existing
`(r15, mask3, mask5)` cells, the fourth splitting by fate. The engine-verified
algebra explains it completely: writing each residue as its CRT pair in the
8-element pair group `(Z/3)`* × `(Z/5)`*, for every prime `q | x'` with pair
`g_q = (q (mod 3), q (mod 5))` and exponent `e_q` the divisor window is
`{1, g_q, …, g_q^{e_q}}`; the pair set is the SET-PRODUCT closure of those
windows scaled by the p-classes `(1, 1), (p (mod 3), p (mod 5))`. This generation
reproduces `D15` for **every record — 0 mismatches over 2,364,031**. The fail
shapes decode as orbit windows: the fail D-sets `{1, 2, 4}` and
`{1, 2, 4, 8}` are exactly the `(2, 2)`-orbit cut at the 2-exponent windows,
mechanizing the deficit cells (`deficit = |D3|·|D5| − the window size`).

**The span-side mechanism (E-032).** The spanner shapes are fixed again: at
`r15 = 4` every spanner carries the **full unit group** (`|D| = 8`, all
27,488 records — the maximal pigeonhole certificate); `r15 = 1` has six
shapes. Every spanner is certified by the x-window hit, the p-scaled window, or both — at `r15 = 4` the off-orbit p-pair `(1, 4)` is itself a generator
needed for 19.1% of the spans — and the off-orbit odd-prime pairs number
0–4 per spanner with the mode 1–2: **one off-orbit odd-prime pair suffices
for about half the spans** of each class, while 2,563 spans need none (the
orbit + the p-scale sufficing).

*The prime-layer chain (E-034–E-037).* The census ladder extends to the
next prime layers, `u = 19` and `u = 23`. Three separate facts, of different kinds (E-088 split): (a) *general
arithmetic* — in-range coprimality is automatic for EVERY admissible
parameter, prime or composite (the M-03 argument above: the only multiple
of p in range is p itself, of the wrong mod-4 residue; not a
prime-layer-specific property); (b) *machine-checked* — `U15Layer.lean`
proves `x` and `M = p·x` coprime to u = 15 for `4·x = p + 15`, and the
`fw = 3` boundary holds at every layer (`fw = 3` count = 0); (c) *empirical
coverage* — the census analog `admfail = 0` holds at 19 and 23, and no
structural class exclusions were observed there (all 18 resp. 22 unit
classes populated, total 2,364,031 exact) — an observation about those
layers' census populations, not a theorem transfer from u = 15. The rescue chain closes exactly at both layers:
the u = 19 spans 42,804 + the true `fw > 19` failers 32,183 = 74,987 = the
u = 15 still-failers exact (the u = 19 layer rescues **57.08%**), and the
u = 23 spans 21,626 + the residual 10,557 = 32,183 exact (the u = 23 layer
rescues **67.20%**). The chain now reads

> u = 3 (0 spans) → 7 (1,949,770, 82.48%) → 11 (279,515, 11.82%) →
> 15 (59,759, 2.53%) → 19 (42,804, 1.81%) → 23 (21,626, 0.91%) →
> the residual **10,557 (0.447% of the hard-case class)**,

zero collisions among the true failers at every nontrivial layer, and the
composite-layer deficit bound is a theorem (`uDset15_card_le`: the
divisor-residue set at 15 never exceeds the product of the layer sets at 3
and 5 — the nonnegativity of the E-030 deficit as a theorem — with the
D-set-as-Finset foundation `uDset` now available at any modulus). The Lean
joint audited set stands at **65**.

*The u = 31 program (E-039–E-041): corrected census classification and
collision structure.* The
chain's admissible layers are exactly the `u ≡ 3 (mod 4)` parameters — the
u = 29 skip is structural once more: `u = 29 = 1 (mod 4)` forces
`p + 29 = 24k + 30`, never divisible by 4 evenly for `p = 24k + 1`, so no
(H24) record exists there (the u = 5 shape). At **u = 31** (prime, 30 unit
classes all populated, coprimality automatic) the chain closes exactly again:
of the E-037 residual 10,557, the u = 27 link spans 3,818 first; at
u = 31 the spans 4,668 + the true `fw > 31` failers 2,071 = 6,739. The
u = 31 layer rescues **69.27%**; the residual is now **0.088%** of the
hard-case class. Two new facts at this layer:

**The u = 31 pair census and its population (E-039; re-attributed to the
fw = 27 spanners by E-088).** The true failers at u = 7, 11, 15, 19, 23 carried zero collision
pairs. At u = 31 the census's post-pass counts 2,613 collision-carrying
records — and an independent review, followed by a record-level
verification (E-088), shows these are **not span-failers at u = 31**: the
census's u = 31 fate-classification predates the E-072 correction and
labels a record a "u = 31 failure" whenever its first-working parameter is
outside {7, 11, 15, 19, 23, 31} — a set that includes the fw = 27 spanners
(the E-072 population). Two facts close the question:

1. *Structural.* A (1, 30) pair at u = 31 means some divisor d | M with
   d = −1 (mod 31). Then the divisor P = M/d is a divisor of M² with
   P = −M (mod 31) (since d = −1 and M is a unit mod 31), which is exactly
   the census's centered-span window at u = 31 — so every pair-carrier
   satisfies the span window there, and the machine-checked
   pigeonhole ⟹ collision ⟶ opposite-pair chain (R4/R5,
   `CollisionReachability.lean` — the collision ⟹ window-span extension is
   the mathematical equivalence above, its Lean declaration the recorded
   follow-up) extends this to every collision pair. A genuine `fw > 31` record therefore cannot carry any u = 31
   collision.
2. *Empirical — the record sample (E-088) and the FULL population
   (E-089).* A dump-and-verify run of the committed v0.31 engine
   (`onesided_dump_v262`, the E-088 record) extracted the 173 (1, 30)-pair
   records of the [10^7, 6·10^7) prefix classified as u = 31 "failures":
   an independent recomputation returned **fw = 27 for 173 of 173**, and
   the one-sided witness construction (t = (d+1)/31, y = (M/d)·t,
   z = M·t — note z = my with m = d) verifies `1/y + 1/z = 31/M` and
   `4/p = 1/x + 1/y + 1/z` **exactly for every extracted witness**.
   E-089 then ran the FULL-range independent reclassification
   (`onesided_all_v263` over `p ∈ [10^7, 10^9)`): all 2,613
   collision-carrying "u = 31 failure"-labeled records dumped (the
   engine's own U31COLLCHECK row agrees at 2,613; the minimal-pair
   distribution 2,176 at (1, 30) — 83.3% — matching E-040) and
   recomputed **fw = 27 for 2,613 of 2,613**
   (`e089_full_reclassification.json`). The review's requested
   stronger check is delivered at full scale.

So the u = 31 collision measurements are a property of the fw = 27
population (the E-072 split's 3,818-record part), not of the u = 31
failers, and the zero-collision regime for genuine failers extends through
u = 31. Scope of the attribution: the full-range independent reclassification
of all 2,613 records (E-089) returns fw = 27 for every one — the direct
verification covers the whole population, not only the E-088 sample. All 2,613 were pigeon-rescued off-parameter (E-041) — consistent:
they span (at 27), and the rescue scan covers them.

**The delicate-class shape at u = 31 (E-040/E-041, re-scoped by E-088).**
The mechanism census decodes the collision-carrying subset (the 2,613
records — not the historical failure bucket, 5,889), which E-088
identifies as the fw = 27 spanners carrying a u = 31 pair: the collision-PRESENCE rate by `|D31|` over the HISTORICAL census
cells (the denominator = the historical failure bucket's |D|-cells —
5,889 records split by |D| — NOT the 2,613-record collision-carrying
subset, whose members carry a collision by definition) is 0% below 6,
100% at 6/7/9, and 50.2% at the |D| ≥ 11 mass bucket; the
minimal-pair distribution's population IS the collision-carrying
subset (2,613); **the (1, 30) unit pair dominates — 2,176 of 2,613 = 83.3%**.
Each (1, 30) carrier satisfies the one-sided criterion `−1 ∈ D31(M)`
(the divisor 1 carries the (1, …) side always, and 30 = −1 (mod 31)), is
collision-carrying at 31 by construction, and — by the E-088/E-089 verification (the full 2,613 reclassification) — spans at u = 27 with the u = 31 span window also
satisfied: the pair carries a constructive one-sided witness at u = 31
(the z = my solution) AND the centered-span window divisor (P = M/d).
Measured over the same 2,613 records (E-095, `analysis/u31_rescue_v031/e095_d31_distribution.py`),
`|D31(M)|` has median 25 and range 6–30, with 2,423 records (92.7%) at or above
`φ(31)/2 = 15`: the pigeonhole condition is met for almost the whole population,
and the minority below it is certified by the explicit witness, not by pigeonhole.
(The earlier `|D| ≤ 11` reading was the census histogram's display cap —
`allcarriers_dump_v263.c` clamped `pop31` at 11 — not a measured bound.)
The historical reading that this population "fails the parametric span at
u = 31" is withdrawn; the delicate-class structure remains the correct
description of the fw = 27 population's pair-carrying shape. And the E-011 rescue framework covers
them exactly: the off-parameter pigeon-rescue scan (the v0.31 engine, the
E-011 procedure verbatim) returns

> delicate 2,613 — rescued 2,613 (100%) — pigeon-without-collision 0 —
> no-site 0,

the exact analog of the original 16,589/16,589 row, so the census's representation-completeness over the (H24) class holds
with zero uncovered records (the observations re-referenced to the
proved failure-side invariant per C-03-R5).

*The chain links at u = 35 and u = 39 (E-043/E-044, the ladder's
decay).* The chain closes exactly at both links: the u = 35 spans 691 +
the residual 1,380 = 2,071 exact (the u = 35 layer rescues **33.37%**), and
the u = 39 spans 733 + the residual 647 = 1,380 exact (the rescue
**53.12%**). The still-failers are **647 = 0.027% of the hard-case
class**. The pair-presence shares on each layer's fate-labeled population alternate (26.0% at 35, 46.7% at 39); at u = 31 the E-088/E-089 identification re-attributes the collision-carrying subset to the fw = 27 spanners, so these shares describe pair-carrying on history-labeled cohorts, not on the corrected failer cohorts. The ladder's consolidated view (the residual record counts and the per-layer population shares):

> u = 3 (0) → 7 (82.48%) → 11 (11.82%) → 15 (2.53%) → 19 (1.81%) →
> 23 (0.91%) → 27 (0.16%) → 31 (0.20%) → 35 (0.03%) → 39 (0.03%) → the residual
> 647 (0.027%),

with the Ladder Consolidation note: from u = 31 onward the census carries
the chain-critical cells only (the class counts, the |D| histograms, the
collision counter — the full mask arrays would need 800 MB+ at the wider
residues, and the mask-shape detail is established at the earlier layers),
and every assertion row (the admissibility, the fw = 3 boundary, the collision-rate rows) is pinned per layer. The per-layer
population shares — the first-working count over the initial 2,364,031
H24 population (82.48%, 11.82%, 2.53%, 1.81%, 0.91%, 0.16%, 0.20%, 0.03%,
0.03%) — with the conditional per-layer rescue rates — the first-working
count over the incoming residual (67.47% at u = 11, 44.35% at u = 15,
69.27% at u = 31, 33.37% at u = 35, 53.12% at u = 39) — leave
the remaining 647 records under the future layers and the honest statement
the banner carries. The two measurements are distinct; neither substitutes
for the other (E-088 correction: this passage previously conflated them).

*The chain links at u = 43 and u = 47 (E-046/E-048, the ladder's late
decade)* and **the general composite D-set form (E-047)**. The chain closes
exactly at both prime links: the u = 43 spans 192 + the residual 455 =
647 exact (the u = 43 layer rescues **29.68%**), and the u = 47 spans 303 +
the residual 152 = 455 exact (the rescue **66.59%**). The still-failers
are **152 = 0.006% of the hard-case class**. The pair-presence shares vary without an established trend — each measured against that layer's chain-critical fate-labeled population (the C-03 qualification: historical measurements on pre-correction buckets; the E-088/E-089 identification shows the u = 31 collision-carrying subset sits inside the fw = 27 spanners — no failer-cohort trend is supportable): 26.0% at 35, 46.7% at 39, 23.1% at 43,
**65.2% at 47**. The consolidated chain:

> u = 3 (0) → 7 (82.48%) → 11 (11.82%) → 15 (2.53%) → 19 (1.81%) →
> 23 (0.91%) → 27 (0.16%) → 31 (0.20%) → 35 (0.03%) → 39 (0.03%) → 43 (0.01%) →
> 47 (0.01%) → the residual **152 (0.006%)**,

and the composite-layer D-set foundation is now **general**: the theorem
`uDset_coprime_card_le` proves `|D_ab| ≤ |D_a| · |D_b|` for every nonzero
coprime pair `(a, b)` (the CRT decode injectivity via the exact toolchain
composition `Nat.modEq_and_modEq_iff_modEq_mul` with the coprime hypothesis,
the pair routing via `Nat.mod_mod_of_dvd`), with the u = 35 bound (5 × 7) as
the corollary — the Lean joint audited set stands at **68**, 0-`sorry`, and
the E-035 bound subsumed.

*The chain link at u = 51 (E-050; the "asymptotic regime" heading was a
historical reading — withdrawn by the E-072 correction).* The chain
closes exactly once more: the u = 51 spans 36 + the residual 116 =
152 = the E-048 residual (the u = 51 layer rescues **23.68%**).
The still-failers are **116 = 0.005% of the hard-case class**. The pair-presence share shifts on each layer's fate-labeled bucket (the population the engine's fate gate selected — not the corrected failer cohort) (65.2% at 47 → 34.0% at 51). The
asymptotic-regime note, as recorded at E-050: the census ladder's per-link
rescues have entered the sub-one-percent regime, so the census ladder
ALONE will not drain the residual — the structure question (the
pair-window algebra's full exactness as a theorem, with the D-set
foundation and the general composite bound in place from E-035/E-047)
is the necessary direction of the program. The regime reading does not
stand: it rests on the inflated residuals the E-072 correction removes.
At this link the corrected rescue is the 23.68% above, the links after it
rescue 42.24% / 65.67% / 43.48% / 15.38%, and the ladder drains the
residual to zero at u = 83 (the CORRECTED note at the close). The consolidated chain:

> u = 3 (0) → 7 (82.48%) → 11 (11.82%) → 15 (2.53%) → 19 (1.81%) →
> 23 (0.91%) → 27 (0.16%) → 31 (0.20%) → 35 (0.03%) → 39 (0.03%) → 43 (0.01%) →
> 47 (0.01%) → 51 (0.002%) → the residual **116 (0.005%)**,

and the zero-collision rows hold at
`fw3 = 0` everywhere with the admissibility automatic per E-034.

*The chain link at u = 55 (E-052; the "band confirmed" heading was a
historical reading — withdrawn).* The chain closes
exactly once more: the u = 55 spans 49 + the residual 67 = 116 = the
E-050 residual (the u = 55 layer rescues **42.24%**). The still-failers
are **67 = 0.003% of the hard-case class**. The pair-presence share shifts on the fate-labeled populations (34.0% at 51 → 40.5% at 55). The consolidated chain:

> u = 3 (0) → 7 (82.48%) → 11 (11.82%) → 15 (2.53%) → 19 (1.81%) →
> 23 (0.91%) → 27 (0.16%) → 31 (0.20%) → 35 (0.03%) → 39 (0.03%) → 43 (0.01%) →
> 47 (0.01%) → 51 (0.002%) → 55 (0.002%) → the residual **67 (0.003%)**,

with every assertion row (the admissibility, the fw = 3 boundary, the
collision counter) pinned per layer; the asymptotic-regime reading of the
u = 51 note is superseded (E-072), as that note now records.

*The exactness program (E-054–E-057, the census algebra formalized).* The
pair-window algebra's structure is now a theorem. The fold skeleton (`uDset_fold_image`): for the fold of coprime
factorizations `D_u(m₁ · m₂)` is **exactly the image of the divisor-pair
product** under `(d₁, d₂) ↦ (d₁ · d₂) % u` (the divisor split via
`Nat.gcd_mul_gcd_eq_iff_dvd_mul_of_coprime`). Window note (M-02-R3): the
fold ranges over the FULL divisor windows — for each prime factor q of
either factor (2 included) the window runs `q^j, 0 ≤ j ≤ e_q`; a
factorization like `x = 2^6` (p = 241, u = 15) has an EMPTY odd-prime
window yet `D₁₅(241·64) = {1, 2, 4, 8}` — the 2-window `{1, 2, 4, 8, …}`
is what generates it. No reconstruction from odd primes alone. The fold's CRT-pair form
(`crtPair_fold_image15`, the general `crtPair2_fold_image`): the realized
`(u₁, u₂)`-pairs at any composite layer are **exactly the divisor-product's
paired-residue image** — the exact statement of the census algebra
**U15ALG mismatch = 0** (the E-031 fold, engine-verified 0-mismatch). The
Lean statements (`crtPair_fold_image15`, `crtPair2_fold_image`) carry the
coprimality hypothesis `(hcop : Nat.Coprime m₁ m₂)` — the identity is
established independently of the computational census, under the stated
applicability hypotheses (E-088 correction: the earlier prose called it
unconditional). The deficit corollary (`uDset15_card_le_fold`): the
composite layer's residues never exceed the **full divisor-product count**
`∏ (e_q + 1)` — the product of the two factors' divisor counts, `τ(m₁)τ(m₂)` — via the CRT decode's
injectivity on the bounded residues. The supporting pieces: the mem-level
CRT-pair routing (`uDset_mem_crt_pair`), the **general** decode injectivity
(`crtPair2_injOn_lt`, any nonzero coprime `a, b` — the general form of
`crtPair_injOn15`). The general fold deficit corollary (`uDset_card_le_fold`, E-059) completed
the general family in its first form (replaced by `uDset_card_le_fold'`
at E-077, below): the divisor-residue set at **any**
composite layer (of nonzero coprime factors) never exceeds the folded
factorization's full divisor-product count, via the count chain (the
injectivity + the general pair form + `card_image_le` + `card_product`),
with the zero-exclusion stated honestly (the hypotheses require
`u₁ ≠ 0` and `u₂ ≠ 0`, so the coprime pair `u₁ = 0`, `u₂ = 1` lies outside
that theorem's scope). The strengthened form (`uDset_card_le_fold'`,
E-077) drops the u-side hypotheses entirely: the bound holds at **any**
layer `u`, because the residue set is an image of the divisor set, so its
count is bounded by the divisor count outright (`card_image_le`), and the
coprime divisor-count equality (`Nat.Coprime.card_divisors_mul`) splits
that count over the factors. Only the m-coprimality hypothesis remains,
and the zero-exclusion is gone with the hypotheses that caused it. The orbit-window program (E-067/E-068) starts at the cell level: the
**mod-5 ±1-orbit closure** (`prod_qr_mod5` — a positive integer with all
prime divisors QR mod 5, the pair `{1, 4}`, is a QR mod 5; the
divisor-status induction, the `prod_mod_qr` pattern specialized) and the
**mod-3 two-orbit closure** (`prod_orbit_mod3` — the {1, 2}-orbit
composition, first-try clean once the pattern was established). Both
orbit-closure theorems were removed from `U15Layer` at E-077, in the
same change that strengthened the fold corollary; they are not part of
the module state the audited count below reflects. Each was a
product-closure statement about a positive integer whose prime divisors
lie in the named residue set. The Lean joint audited set
stands at **87**, 0-`sorry` (recounted name by name at the E-070
correction, PR #85/#87 — which regenerated the U15Layer axiom audit in
full, finding 74 against the previously stated 82; the E-074 extension of
the audit to all 25 declarations — including the fail-shape cell fact
`prod_in_clo4_mod15` — brought the count to 75: 60 audited src theorem
names + the 15 nano theorems; the E-077 and E-078 changes bring it to
74: 59 audited src theorem names + the 15 nano theorems, the fold
corollary's restatement counting one for one, `count_add_le_count_mul`
adding one, and the two orbit closures' removal taking away two;
E-081's tau-inequality `card_divisors_mul_le` adds one, restoring
75: 60 audited src theorem names + the 15 nano theorems; E-082's
fold corollary in its final form, `uDset_card_le_fold`, adds one,
to 76: 61 audited src theorem names + the 15 nano theorems;
E-083's census-constrained cell model adds five, to 81: 66 audited
src theorem names + the 15 nano theorems; E-084's deficit
characterization adds six, to 87: 72 audited src theorem names +
the 15 nano theorems). The ResidualPrimes modules sit outside the
certified CI build (the root library and its ten-module certified set);
U15Layer compiles separately, and its axiom audit and compile record are
pinned in the manifest. The general exactness family is complete: the fold
skeleton, the pair form (machine-checked under the coprimality hypothesis
— the census-independent statement, not a hypothesis-free one), the deficit
corollary (strengthened at E-077, final form at E-082; the only
hypothesis-free member of the family).

*The chain link at u = 59 (E-061; the "band steadies" heading was a
historical reading — withdrawn).* The chain closes
exactly once more: the u = 59 spans 44 + the residual 23 = 67 = the
E-052 residual (the u = 59 layer rescues **65.67%**). The still-failers
are **23 = 0.001% of the hard-case class**. The pair-presence share shifts on the fate-labeled populations (40.5% at 55 → 51.3% at 59). The consolidated chain:

> u = 3 (0) → 7 (82.48%) → 11 (11.82%) → 15 (2.53%) → 19 (1.81%) →
> 23 (0.91%) → 27 (0.16%) → 31 (0.20%) → 35 (0.03%) → 39 (0.03%) → 43 (0.01%) →
> 47 (0.01%) → 51 (0.002%) → 55 (0.002%) → 59 (0.002%) → the residual
> **23 (0.001%)**.

*The chain link at u = 63 (E-063, the composite drop).* The chain closes
exactly once more: the u = 63 spans 10 + the residual 13 = 23 = the
E-061 residual (the u = 63 layer rescues **43.48%**). The
still-failers are **13 = 0.001% of the hard-case class**. The pair-presence share shifts on the fate-labeled populations (51.3% at 59 → 38.6% at 63). The consolidated chain:

> u = 3 (0) → 7 (82.48%) → 11 (11.82%) → 15 (2.53%) → 19 (1.81%) →
> 23 (0.91%) → 27 (0.16%) → 31 (0.20%) → 35 (0.03%) → 39 (0.03%) → 43 (0.01%) →
> 47 (0.01%) → 51 (0.002%) → 55 (0.002%) → 59 (0.002%) → 63 (0.0004%) →
> the residual **13 (0.0005%)**.

*The chain link at u = 67 (E-065) and the census program's
close.* The chain closes exactly once more: the u = 67 spans 2 + the
residual 11 = 13 = the E-063 residual (the u = 67 layer rescues
**15.38%**; two records at u = 67). The still-failers are **11 = 0.0005%
of the hard-case class**.
The pair-presence share shifts on the fate-labeled populations (38.6% at 63 → 17.5% at 67). The
consolidated chain:

> u = 3 (0) → 7 (82.48%) → 11 (11.82%) → 15 (2.53%) → 19 (1.81%) →
> 23 (0.91%) → 27 (0.16%) → 31 (0.20%) → 35 (0.03%) → 39 (0.03%) → 43 (0.01%) →
> 47 (0.01%) → 51 (0.002%) → 55 (0.002%) → 59 (0.002%) → 63 (0.0004%) →
> 67 (0.00008%) → the residual **11 (0.0005%)**.

Honest verdict, recorded, as corrected at E-072: the chain closes to
zero at u = 83. The per-link conditional rescue rates (over the incoming
residuals) fluctuate across the late layers — 43.48% (u = 63),
15.38% (u = 67), 54.55% (u = 71), 40% (u = 75), 33.33% (u = 79),
100% (u = 83) — rather than decaying to a floor, and the four tail links
(71/75/79/83) were never built by the census engines; they stand in the
committed v0.28 BYU table. The "resolution floor" reading first recorded here is
withdrawn.

**CORRECTED (E-072, the fate-list artifact):** the chain arithmetic in
this manuscript's tail sections is corrected in place for the fate-list
artifact (the u = 27 link missing from the per-layer fate lists from
E-039 on, which inflated every still-failers count from E-039 on by the
unrecognized u = 27 spans, 3,818); the corrected sweep-wide chain,
derived from the committed v0.28 BYU table (which sums
to the sweep exactly — the complete first-working distribution):

> u = 3 (830,200, the F(p) = 3 class) → 7 (82.48%) → 11 (67.47%) →
> 15 (44.35%) → 19 (57.08%) → 23 (67.20%) → **27 (3,818; 36.17%)** →
> 31 (4,668; 69.27%) → 35 (691; 33.37%) → 39 (733; 53.12%) →
> 43 (192; 29.68%) → 47 (303; 66.59%) → 51 (36; 23.68%) →
> 55 (49; 42.24%) → 59 (44; 65.67%) → 63 (10; 43.48%) → 67 (2; 15.38%) →
> 71 (6; 54.55%) → 75 (2; 40%) → 79 (1; 33.33%) → 83 (2; 100%) →
> the (H24) residual **ZERO**.

The per-link conditional rescue rates fluctuate across the late layers
(the minimum observed late-layer rescue rate (15.38% at u = 67) against the 100% at u = 83) — the "asymptotic
band" and "ladder floor" readings withdrawn as artifacts. The empirical statement:
every hard-case prime in [10^7, 10^9) has F(p) ≤ 83 (the standing banner
untouched; computation never closes a universal claim). The per-layer span
counts stand as stated; the collision/cell figures are historical
measurements on the pre-correction chain-critical populations (the C-03
qualification), not recomputed statistics of the corrected cohorts.

*The audit, the count, and the strengthening (E-070/E-074–E-078, per the
correction phase; E-081 and E-082; the research pieces E-083 and
E-084).* The U15Layer axiom audit is regenerated and
committed as the output of the pinned print script: **37 lines** (35 axiom lines + 2
axiom-free defs; no `sorryAx`, no project axioms) covering the module's
34 theorems plus the three definitions (`crtPair`, `uDset`,
`crtPair2`), two of them axiom-free. The count basis is
the per-file name-by-name recount: **87** (72 audited src theorem names +
the 15 nano theorems — the E-075 statement of 75 superseded when the two
orbit-closure theorems were removed from the module at E-077, one for
one against the fold corollary's restatement and the tau pointwise
lemma; the count restored at E-081 by the tau-inequality
`card_divisors_mul_le`, the fold corollary's final form
`uDset_card_le_fold` adding one at E-082, the census-constrained
cell model adding five at E-083, and the deficit's positive
characterization adding six at E-084). The strengthening program's first pieces: the fold deficit
corollary in its strengthened form `uDset_card_le_fold'` (only the
m-coprimality remains; the u-side hypotheses dropped — the image bound
plus the toolchain divisor-count equality
`Nat.Coprime.card_divisors_mul`), the tau-inequality's pointwise
lemma `count_add_le_count_mul` (`(a + b + 1) ≤ (a + 1) × (b + 1)`), and
the fold corollary in its final form `uDset_card_le_fold` (E-082: no
hypotheses at all — the image bound composed with the general
tau-inequality `card_divisors_mul_le`). The m-coprimality drop,
previously recorded here as an open strengthening with its
finset-machinery route staged, landed at E-082 on the E-081
inequality. The remaining strengthening, the deficit's positive
characterization, landed at E-084: the floor is the constant 1 (sharp,
with the uniform-pigeonhole constant provably absent — every constant K
refuted by the prime-power witness family), the M/u-restricted pigeonhole follows from its fiber-bound antecedent (a one-directional implication; the converse is false), and the unrestricted domain's negative determination holds.

*The research pieces (E-083/E-084).* The remaining program content
landed as theorems. The **orbit-window cell model** (E-083): the forward
CRT containment `uDset15_sub_crt_union` holds as a general ∀-M lemma
(every divisor's residue pair decodes through crtPair back to its own
u = 15 residue); the naive rectangle reverse is **formalized as a
counterexample** (`crt_union15_rect_ne_uDset15` — at M = 2 the
(1, 2)-pair decodes to 7, not a divisor residue of 2), and the honest
**fold-cell equality** `uDset15_eq_crt_fold_union` holds over the
coprime fold: `uDset 15 (m₁ * m₂)` is exactly the CRT-decoded set of
the pairs generated by the fold cells (`d₁ ∣ m₁`, `d₂ ∣ m₂`) — the
U15ALG engine identity restructured through `crtPair`, with the census
domain instantiation `uDset15_eq_crt_fold_union_census` via the (H24)
M-domain glue `u15_coprime_m`. The **deficit's lower-bound picture**
(E-084): for every positive
integer `M` — the Lean statement carries `(hM : M ≠ 0)`, the divisor set of
zero being conventionally empty — the tau-independent floor of
`(uDset u M).card` is the constant **1**, and it is sharp (`no_uniform_uDset_pigeon` is a 0-sorry
negative determination: for **every** natural constant `K` there exists
an `M` refuting `τ(M) ≤ K·|D_2(M)|` — the witness family `M = 3^k` with `k = K + 1`
realizes one residue while τ = k+1 diverges, so `|D_2(3^k)|/τ(3^k) =
1/(k+1) → 0`. This construction does not satisfy the Erdős–Straus domain
restriction `M = p(p+u)/4`, so it does not rule out a stronger bound
specific to that domain); the monotonicity `uDset_card_mono_dvd` (whose Lean statement carries the
nonzero hypothesis on `m₂`; under the Lean convention the divisor set of
zero is empty, so `|D_u(1)| ≤ |D_u(0)|` would fail) gives, for positive
`m₁, m₂`, the sandwich `|uDset u m₁| ≤ |uDset u (m₁*m₂)| ≤ τ(m₁)·τ(m₂)`; and the
honest pigeonhole is the **M/u-restricted form**
`uDset_pigeon_residue_fiber`: **if** every residue fiber (a class mod u
among the divisors of M) contains at most K divisors, **then**
`τ(M) ≤ K·|uDset u M|` — a one-directional implication, not a
biconditional: the total inequality bounds the average fiber size, not the
maximum (a counterexample at u = 3, M = 28, K = 3: the divisors 1, 2, 4, 7, 14,
28 fall into fibers {1, 4, 7, 28} and {2, 14} — four divisors in the
first fiber, exceeding K = 3, while τ(28) = 6 ≤ 3·2 = 6 satisfies the
aggregate bound exactly; gcd(28, 3) = 1. Note the pair M = 8, K = 2 does
NOT work — both of its fibers hold exactly K divisors).
The multiplication inequality is the theorem's stated form;
for `K > 0` its rational-division corollary reads `|D_u(M)| ≥ τ(M)/K`
(τ/(K) as a rational; K a positive integer) — and in integer form the
strongest equivalent bound is `|D_u(M)| ≥ ⌈τ(M)/K⌉` (natural-number
division in Lean truncates; name the intended ring).

*Independent validation (E-020, R9).* A standalone Pollard-rho +
Miller-Rabin reimplementation (no shared code with the C engines)
reproduces: (i) the census invariants, including the cross-artifact
equalities (the iff span cells = the E-016 depth-0 census 381,652; the fail
cells = E-014's 414,261); (ii) a 9,223-record re-derivation sweep whose
classification is, however, defined from the condition under test, so its
zero cells are structural — a consistency check, not independent evidence;
and (iii) the genuinely independent leg, a 2,400-record from-scratch
opposite-pair re-derivation from independently factored divisor sets
(1,200 spanners carry the centered pair, 1,200 failers do not: 2,400/2,400
in agreement).

## 10. Lean formalization

New theorems land in `ErdosStrausConjecture/ResidualPrimes/` with the
Paper-1 audit discipline (0 `sorry`, axiom census). The ResidualPrimes
modules compile separately — a dedicated audit-and-pin lane, not the
root library's certified CI build; the CI axiom gate applies before any
count depends on a new result.

**The current formalization inventory: 87 audited theorem names — 72 audited src theorem names across the ResidualPrimes modules
and 15 nano theorems in `verification_nano/`; the U15Layer audit covers
37 declarations (34 public theorems + the three definitions
`crtPair`/`uDset`/`crtPair2`, two of them axiom-free; 35 axiom lines, 0
`sorryAx`). The counts below the current-inventory line are historical
milestone snapshots, retained for the record's provenance.**

Established so far (R4/R5, `CollisionReachability.lean`; seven audited
results, axiom trio only): the pigeonhole sufficiency
`2|D_u(M)| > phi(u) ⟹ D ∩ (−D) ≠ ∅`, and the exact equivalences
`D ∩ (−D) ≠ ∅ ⟺ ∃ d₁ d₂ ∣ M, (d₁ + d₂) % u = 0 ⟺ −1 ∈ D·D⁻¹`. The Lean
hypotheses: `0 < u` and `gcd(M, u) = 1` — the divisibility makes every
divisor of M a unit mod u (the inverse set D⁻¹ in the equivalence and the
totient bound in the pigeonhole need exactly this), plus `0 < M` so the
divisor set is nonempty. The review's
boxed criterion is proved mathematically (accepted; the Lean form
`collision_iff_centered_span` pending); the factorization-window form (D·D⁻¹, a set product over the modular
power sets {q^j mod u : −e_q ≤ j ≤ e_q}) remains the R4-lane
extension.

Machine-checked 2026-11-26 (R8, joint audited set 15 + 35 + 5 = 55, all
results on the axiom trio `[propext, Classical.choice, Quot.sound]`, with
`qr_closed_mod11` on `propext` alone; 0 `sorry`):

| Module | Content | Result |
| --- | --- | --- |
| `ResidualPrimes.U3Boundary` (5 theorems) | the u = 3 layer: the constructive even-`x` span at `T = 2`, the predicate exclusion, the composed iff (its even side vacuous under the predicate) | E-012; comment-only edits reviewed in PR #32 |
| `ResidualPrimes.U7Layer` (13 theorems) | the u = 7 layer: the per-class span/pigeon theorems at `r7 = 3/5/6`, the three conditional 5-window spans, the 2-orbit closure lemma, and both directions of the composition-level iff (`u7_span_fails_of_orbit_primes`, `u7_pigeon_of_orbit_breaker` with the `{n, x, q, 2q}` four-residue pigeon) | E-013/E-015/E-019 |
| `ResidualPrimes.U11Layer` (7 theorems) | the u = 11 layer: the class-8 structural gap (`u11_no_hardcase_record_mod8`), the v2-bucket degeneracy (`u11_x_odd`), the explicit-witness spans at `r11 = 7` (d = p) and `r11 = 10` (d = x), the QR multiplicative closure (`qr_closed_mod11`, propext), the divisor-status induction (`prod_mod_qr`), and the main QR-purity dichotomy theorem (`u11_span_fails_of_qr_pure_x` in `U11Layer.lean`: for `p ≡ QR (mod 11)` classes with QR-pure `x` — `x` is always odd at u = 11 — no divisor of `(p·x)²` carries a non-QR residue, so the span criterion fails; the E-022 census fact as a theorem) | E-025/E-027 |

The iff's machine-checked directions cover the failing classes under a
span-test hypothesis; the census statement above names the population each
direction was tested on.

## 11. Conclusion

This investigation establishes exact structural classifications for
selected parameter layers, formalizes the divisor-residue fold algebra,
and develops general cardinality bounds and residue-fiber criteria for
opposite-residue reachability.

The corrected computational census establishes that every hard-case prime
in the verified interval [10^7, 10^9) has a first-working parameter no
greater than 83. A separate census establishes the existence of an
admissible pigeonhole-certified parameter no greater than 255 for every
record in the verified sweep population. These are finite computational
results and do not establish a universal parameter bound.

The formalization program reports 87 audited theorem names, comprising 72
source theorem names and 15 nano theorems. The general fold cardinality
bound and the residue-fiber criterion provide a foundation for further
structural investigation.

The unrestricted divisor-residue problem admits examples in which the
divisor count grows without a corresponding increase in residue-set
cardinality. Consequently, divisor count alone does not establish
universal opposite-residue reachability. Further progress requires
exploiting the arithmetic restrictions imposed by the Erdős–Straus
parameter domain.

The universal reachability obligation remains open. Neither this paper
nor its predecessor establishes the Erdős–Straus conjecture.

## Appendix

**Provenance (E-15).** Repository: `github.com/pottertech/erdos-straus-conjecture`
(branch `paper2-residual-primes`; the release tag `paper2-v1.26.8` points at this manuscript's tree). The record series: the tags `paper2-v1.7` through `paper2-v1.26.8`. Datasets, algorithms, and reproducibility:
`DATA_MANIFEST.md` (the SHA-256 manifest, re-runnable via
`tests/verify_manifest.py`; 181 pinned rows). The final release metadata (the version, the date, the tag, the manifest
row count, the audited theorem count) is generated from the release
build's single source at publication time (R-01-R6/R8) — the stale
v1.26.6/v1.26.7 appendix references were caught by the pre-release PDF
probes, not by hand-syncing. The Lean evidence: `ErdosStrausConjecture/ResidualPrimes/*.lean` with the committed axiom audits
`ErdosStrausConjecture_src/axiom_audit_*.txt` and
`verification_nano/axiom_audit.log`.
