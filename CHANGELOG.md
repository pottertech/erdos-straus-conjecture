# Recent research entries (Paper 2 — living; the Paper-1 lineage above is frozen)

## 2026-11-29 — Paper 2 v1.25.1 re-review follow-up (PR #100 items at de7b9ff6, branch fix/pr100-de7b-rereview-items)
- Data events (per the DATA_MANIFEST closing rule): the U15Layer
  build log re-pinned from a re-run of `lake build
  ErdosStrausConjecture.ResidualPrimes.U15Layer` on main `44cc7e19`
  (the merge of PR #100; module `U15Layer.lean` sha256 `bd7642e2…`,
  unchanged): the log now opens with the run-produced capture lines
  (command, `date -u`, head, module sha256, toolchain) above the
  output tail, log `7f7996e2…` → `540b19de…` (1678 → 1481 bytes).
  The fresh axiom-audit regeneration was re-run (`lake env lean
  research/residual_primes/ErdosStrausConjecture_src/print_axioms_u15.lean`,
  exit 0) and its artifact now carries the captured command line and
  `date -u` timestamp above the 37 audit lines, which are unchanged:
  `c7f05938…` → `e0d4cdcc…` (3380 → 3591 bytes). verify_manifest
  PASS (170 digests).
- Record corrections: DATA_MANIFEST's introduction brought to the
  verifier's standing PASS (170 digests, was 168);
  `scripts/audit_all.sh`'s Lean branch now builds the U15Layer
  module and runs the `check_u15_statement.lean` statement-shape
  pin as a gate (the `SKIP_LEAN_BUILD` path and the summary format
  are unchanged).

## 2026-11-29 — Paper 2 close-out record corrections, second pass (PR #99 re-review follow-up, branch fix/paper2-record-corrections-second-pass)
- Record corrections (no artifact bytes changed, no pin changes): the
  E-085 entry's audit-gates statement corrected to the workflow's own
  figures (repo-audit Pass: 5 Fail: 0 Skip: 1 with the Lean build leg
  skipped in that job; the separate lean-build job green at 8,481
  jobs), in RESEARCH_PLAN's R9 row as well; E-083's status line
  corrected from "the landing stays uncommitted" to the landed state;
  the E-085 publish bullet's "verified in the shipped PDFs" clause
  dropped as unverifiable from the tree. The MANUSCRIPT version-line
  item of the same pass (the count 79 to 87, marked as a post-tag
  correction) was covered by PR #100 (E-086). The U15Layer axiom
  audit's byte-identity with the producer's output, flagged as
  outstanding in the first pass, is confirmed by the completed fresh
  run recorded on PR #99 (build exit 0, 8,476 jobs; producer exit 0;
  output byte-identical to the committed 37-line audit at the
  standing pin).

## 2026-11-29 — Paper 2 v1.25.1 review repair (PR #100 re-review, branch paper2-residual-primes)
- Data events (per the DATA_MANIFEST closing rule): the U15Layer
  build log re-pinned from a fresh `lake build
  ErdosStrausConjecture.ResidualPrimes.U15Layer` run on the corrected
  module (`U15Layer.lean` sha256 `bd7642e2…`, unchanged): log
  `6ab99e05…` → `7f7996e2…` (1724 → 1678 bytes). Two artifacts added
  and pinned: the fresh axiom-audit regeneration output
  `ErdosStrausConjecture_src/u15_layer_audit_fresh_run.txt`
  (byte-identical to the committed audit, `c7f05938…`, 3380 bytes)
  and the statement-shape check
  `ErdosStrausConjecture_src/check_u15_statement.lean` (`4e70b403…`,
  797 bytes). verify_manifest PASS (170 digests).
- Record corrections: EXPERIMENT_LOG E-086 (the fresh run's head
  named as `29587bea` and its /tmp output marked not committed; the
  8,476-job figure given its command; a missing word restored) and
  MANUSCRIPT's version line (the run's head named there too).

## 2026-11-29 — Paper 2 close-out record corrections (PR #99 review pass, branch paper2-residual-primes)
- Data event (per the DATA_MANIFEST closing rule): the U15Layer axiom
  audit carried a duplicated line (the census line for
  `uDset15_eq_crt_fold_union_census` printed twice: 38 lines against
  the print script's 37 prints). The duplicate is removed; the audit
  now stands at the script's 37 lines in print order. Audit:
  `a3cc22b91067f1cb12ce73c342d6f002c881c4e0b6b6e5b4687c0ed49d6ed37b` →
  `c7f0593821b24474622c856b5e40a8e4738923305b441e5b3e712f4f61e31ebd`
  (3489 → 3380 bytes). verify_manifest PASS (168 digests).
- Record corrections (no other artifact bytes changed): EXPERIMENT_LOG
  E-085's validation, publish, and counted-state statements corrected
  (the certified-build exclusion named beside the build's coverage;
  the sorry claim scoped to U15Layer with the project's documented
  census stated; the audit at 37 lines; the count unified at
  87 = 72 audited src theorem names + 15 nano); E-084's count
  paragraph corrected on the same basis and E-083's audit figure
  framed as that entry's state; MANUSCRIPT's two count passages and
  its audit paragraph brought to 87 and 37 lines; THEOREM_REGISTRY
  gains the E-084 paragraph, bringing its chain to 87;
  RESEARCH_PLAN's count line extended through E-085 and its R9 row
  corrected; DATA_MANIFEST's introduction updated to the verifier's
  standing PASS.

## 2026-11-28 — Paper 2 cleanup bundle: the record corrections from the E-081/E-082 review rounds (branch fix/erdos-cleanup-bundle)
- Data event (per the DATA_MANIFEST closing rule): the U15Layer build
  log's header sentence corrected: the restored log is the tail of
  the build command's output, not its complete output (Emily's
  should-fix on PR #95). Build log:
  `d27b1c47ba1edbaf2def1785ddd04083b0a58290a8c98cd4f9cb6a001beea452` →
  `95a0f0a7b19eda067d63b3b9b7aabe20ea34bf227ec6433bc9a657fa2a99bd1b`
  (header wording only; every output line of the log unchanged).
  verify_manifest PASS (168 digests).
- Record corrections (no artifact bytes changed): EXPERIMENT_LOG
  gains the E-075 and E-076 entries from the PR #89 record, and its
  E-074 status is corrected to merged via PR #88; DATA_MANIFEST's
  artifact rows after the cross-reference section join one
  continuous table (the separating blank lines deleted, every pin
  unchanged); THEOREM_REGISTRY's E-056 window-mask gloss corrected
  to the divisor-product count `∏ (e_q + 1)`, and its E-082
  paragraph gains the chain-total and name-reuse notes;
  RESEARCH_PLAN's E-071 chain figure corrected to the recount's 75
  and its count line extended through E-082 to the current 76;
  MANUSCRIPT's audit enumeration names the three definitions.

---

## 2026-11-28 — Paper 2 E-082: the fold corollary's final form; audit and build record repaired (branch paper2-residual-primes)
- `ResidualPrimes.U15Layer` gains `uDset_card_le_fold`, the fold deficit
  corollary with no hypotheses at all (the m-coprimality dropped): the
  image bound `Finset.card_image_le` composed with the E-081
  tau-inequality `card_divisors_mul_le`; 0 sorry. The primed form
  `uDset_card_le_fold'` stands, superseded; its docstring now records
  the relationship.
- Data event (per the DATA_MANIFEST closing rule): the module hash
  changed at E-082,
  `3787b49878a82d2af90e8ef5b2e9011a571307b5b71ba426ad38137fc8853241` →
  `ffd23a8a0f6aa52938b4ca3fd4c98d51e5b21e9a0351140839c8ca2a6a9f5418`
  (the fold-final theorem) → `cd714dc2a6dc456f1cafaf8f2206097517168ba190c07364acb18485781d2b4a` (the docstring
  supersession note). At the E-082 merge the axiom audit was extended
  by hand and the build log was cut to a fragment; in the repair pass
  the audit was regenerated by running `print_axioms_u15.lean`
  (extended with the new theorem's `#print axioms` line) against a
  fresh build of the module, and the full build log was restored.
  Axiom audit:
  `5265fa080fc77b3edbfc0a13578c411cbf88b193b5885a2305f09c7f4dec8ad7` →
  `fccd9d09e9539d8d883870a4497889ed52702c52bbec9da260172ec2e84fdae1` (hand-extended) →
  `fccd9d09e9539d8d883870a4497889ed52702c52bbec9da260172ec2e84fdae1` (regenerated by the extended
  script; byte-identical, so the pin value stands, but the file is
  now that run's output and every line has a print behind it).
  Build log:
  `4b8836f347ded9bb82b7009572bc074af426726ddfd88440b53f95fef8c67733` →
  `8478646539cb487ccaf950f3be9bd13ec6b92a8fde0fb8f4b56bc854de52cb1f` (fragment) →
  `d27b1c47ba1edbaf2def1785ddd04083b0a58290a8c98cd4f9cb6a001beea452`.
  Audit script:
  `8f10349310bcdcd363e8b46b4fdd5fdd61b25611c4c9ee1a76d92d67040c4e08` →
  `bd43d7412f988e2ce9c611a3720f7a9e176439a06d13e2a2bb63c134e04f9946`.
  verify_manifest PASS (168 digests). (The E-081 entry below quotes
  the audit and log pins as they stood at the E-081 fix pass; the
  values here are the shipped ones.)
- Joint audited set: 61 audited src theorem names + 15 nano = 76.
  EXPERIMENT_LOG E-082 (repaired, and moved after E-081);
  THEOREM_REGISTRY gains the E-082 paragraph; MANUSCRIPT records the
  final form and the count 76, and its version line moves to v1.24
  (v1.23 as released stands at the `paper2-v1.23` tag).

---

## 2026-11-28 — Paper 2 E-081: the tau-inequality; audit and build record regenerated (branch paper2-residual-primes)
- `ResidualPrimes.U15Layer` gains `card_divisors_mul_le`, the
  tau-inequality (Nat.divisors (m₁ * m₂)).card ≤ (Nat.divisors m₁).card *
  (Nat.divisors m₂).card for all m₁ m₂, with the private helpers
  `off_unit_left`/`off_unit_right`; 0 sorry.
- Data event (per the DATA_MANIFEST closing rule): the U15Layer axiom
  audit and build log were regenerated in full and re-pinned, and
  `print_axioms_u15.lean` was extended with the new theorem's
  `#print axioms` line and re-pinned. Axiom audit:
  `0268682ce1ff38c2b73de7ad1a79be3599d8fd8ed1c4f6216abe82ce35205246` →
  `5265fa080fc77b3edbfc0a13578c411cbf88b193b5885a2305f09c7f4dec8ad7`.
  Build log:
  `3dd92e022595eaf39a44d3298f217c7f47cf8eb469342cfb6ecfefb744ceea04` →
  `4b8836f347ded9bb82b7009572bc074af426726ddfd88440b53f95fef8c67733`.
  Audit script:
  `d844f6ea5cd385f1c91e040e4bc757e3e439a786bb64a17362bcb97fd3283959` →
  `8f10349310bcdcd363e8b46b4fdd5fdd61b25611c4c9ee1a76d92d67040c4e08`.
  verify_manifest PASS (168 digests).
- Joint audited set: 60 audited src theorem names + 15 nano = 75.
  EXPERIMENT_LOG E-081; THEOREM_REGISTRY gains the E-081 paragraph;
  MANUSCRIPT count statements corrected to 75 and the audit to
  25 lines.

---

## 2026-11-24 — Paper 2 R4/R5 complete (branch paper2-residual-primes)
- `ResidualPrimes.CollisionReachability`: 7 audited results (pigeonhole
  sufficiency + the collision/centered equivalences), axiom trio only,
  0 sorry; axiom audit hash-pinned in research/residual_primes/DATA_MANIFEST.md.
- EXPERIMENT_LOG E-003. Joint audited set 15 (Paper 1) + 7 = 22.

---

# CHANGELOG — Route 2 conditional-reduction manuscript

Per-finding response records for the external review program. The standing
determination applies throughout: the Erdős–Straus conjecture is open; this
program is a machine-verified conditional reduction, not a proof.

---

**Revision note (v1.1, 2026-11-21).** This revision applies the corrections from the external mathematical review of the v1 draft (2026-11-21), plus one new finding made while applying them:

1. (Review, §6.1) The span-criterion exposition no longer assumes `(ℤ/uℤ)×` is cyclic: the finite-abelian formulation is primary, the single-generator discrete-log phrasing is restricted to the genuinely cyclic case (odd prime powers), the noncyclic case is handled by the coupled CRT decomposition (with `u = 35` as the worked example), and the dataset's noncyclic-`u` records are cited.
2. (Review, §6.1) The equivalence between the divisor form `P ≡ −M (mod u)` and the span form `P·M^{-1} ≡ −1 (mod u)` is now stated explicitly, with the exact coefficient window `[−e_j, e_j]` (and hence exponent window `[0, 2e_j]` for divisors of `M²`) and the role of `gcd(M, u) = 1` (proved for the (H24) case from `p ∤ u`).
3. (Review, Theorem 4.2) The first proof case no longer lists `1 (mod 12)` among the possible prime residues under `n ≢ 1 (mod 12)`.
4. (Review, §5, Remark 2) Effectiveness of a future proof of (H24) is now qualified: only an effective covering argument yields a solving procedure; a nonconstructive existence proof does not.
5. (Review, §6.2) The "prescribed residue class" claim is qualified with the additional effective input it requires (GRH-conditional Ankeny-type coset bounds or uniform Burgess coset estimates).
6. (Review, §6.4) The Mordell obstruction is stated in its precise identity framework (polynomial parametric solutions valid on an entire residue class), and the reference is corrected to 1969 (the book's actual publication year; v1 said 1967).
7. (Review, §6.5) The certificate dataset's "admissible" domain is now defined exactly, with its residue decomposition: 82,887 primes `≡ 1 (mod 24)` (the (H24) class) + 83,124 primes `≡ 13 (mod 24)`, summing to the 166,011 records. The two verification layers' independent methods are identified.
8. (New, found during item 7) The `10^9` hard-case-sweep claims were re-attributed and then resolved the same day: the cited artifact (`verification_100M_1B.json`) predates the 2026-08-28 exact-criterion fix (three-target targets), and the exact-criterion `verification_10M_1B.json` itself carries a missing-`2` factorization bug in `factor_x` — its 7 recorded no-solution cases are disproven by explicit witnesses under the exact criterion, and the corrected re-run (`sweep_exact/exact_span_sweep.c`) reproduces the committed populations exactly and finds **0 failures at `u ≤ 251`** on `[10^7, 10^9)` (largest first-working `u = 227`). *(Superseded by the corrected composite-inclusive parameter sweep in v1.2; see revision item 11.)* Details in §6.5 and `sweep_exact/README.md`.
9. (Review, Appendix A / disclaimer) A Lean axiom dependency audit for the principal theorems is now recorded via `#print axioms` (`scripts/print_axioms.lean`); the abstract and disclaimer point to it.
10. (Review, editorial) "0 `sorry`s" → "0 `sorry` declarations" (2 places); "theorem-2" → "Theorem 2"; the composite-inheritance statement carries the "provided that prime factor has a solution" proviso; the `omega` remark reads "may fail on goals involving unfolded primality definitions"; the `(H24)'s` possessive was removed by rephrasing; the complete nine-module CI build set is named inline in §1; and the v1 informal works-consulted is replaced by verified formal references (above). A cross-reference error found during the pass was also fixed: the six identities used by the case partition live in `Identities.lean` (not `ClassicalIdentities.lean`, which contains a different, not-yet-imported identity set).

**Revision note (v1.2, 2026-11-22) — response to the second external review (of v1.1).** The review's verdict: the central reduction and the revised centered-product-set formulation are sound, prime populations reproduced exactly; computational first-working claims **FAIL**; revisions required. All items were implemented, with one rebuttal:

11. (Review, F-01 — verified and root-caused) The `u = 227` record for `n = 32,349,601` was an artifact of a **u-set defect**: the sweep engine enumerated *prime* `u` only, never testing composite layers 15, 27, 35, 39, 51, 55, 63, 75. The review's `u = 15` certificate was verified independently here (all ten conditions pass, identity exact) and reproduced by the corrected engine, whose self-test now pins all three review anchors (`1129 → 11`, `8803369 → 107`, `32349601 → 15`). Re-runs over `[10^7, 10^9)` with the full admissible u-set: populations unchanged (3,194,231), 0 failures, and the **maximum first-working u drops from 227 to 83** (`n = 287,567,281`); the recorded distribution now includes composite buckets (15: 59,759; 27: 3,818; 35: 691; 39: 733 …). Engine sources fixed in place and committed (`sweep_exact/exact_span_sweep.c`, `sweep_dump_nonparametric.c`); self-test extended with the three anchors.
12. (Review, F-02 — verified and corrected) The parity claim "n ≡ 13 (mod 24) forces x even at every admissible u" was false; the corrected statement is the two-sided table (`x` even for `n ≡ 5 (mod 8), u ≡ 3 (mod 8)` and for `n ≡ 1 (mod 8), u ≡ 7 (mod 8)`), and the retired verifiers' missing-factor-2 bug struck both prime classes at alternating parameter parities. §6.5 rewritten accordingly.
13. (Review, F-09 — rebutted) The paper's 87.0% is correct: `830,200 + 1,949,770 = 2,779,970`, `/ 3,194,231 = 0.87030963` (the intermediate quotient corrected to 8 decimal places per the third review's erratum on this line) → 87.0%. The review's 87.34% was itself withdrawn in the third review. No text change beyond re-affirming the figure with the exact computation.
14. (Review, F-03) The title and positioning revised per the review's recommendation: the mod-24 reduction is presented as a formalization of classical content (the classical mod-840 narrowing to six residue classes — all ≡ 1 (mod 24) — is now named in the positioning note), and the paper's claimed contributions are precisely scoped to the formal verification, the divisor-span framework, and Theorem 5.2.
15. (Review, F-04) Remark 2 refined: a nonconstructive proof of (H24) would establish termination of an exhaustive search over Theorem 5.2's finite domain, but not efficiency or a quantitative bound.
16. (Review, F-05) **Theorem 5.2 (finite-search equivalence)** added with full paper proof; Lean formalization of the extraction direction targeted next.
17. (Review, F-06) §6.4 qualified: the Mordell obstruction covers finite systems of uniform polynomial identities; the Bloom–Elsholtz (2022) covering-system reformulation is named as an open alternative route, with the survey cited.
18. (Review, F-07) The `10^{18}` computational record attributed (Dumitru & Mihnea, arXiv:2509.00128, 2025 — *reported*, not independently verified here), added to the reference list with the distinction stated in §6.5.
19. (Review, F-08) Prior-work attribution for the `8,803,369 / u = 107` record: §6.3 now cites the Ionascu–Wilson (2011) framework (first-denominator bounds, exceptional-class tables) and disclaims novelty for the record; the specific witness's publication antecedents remain unverified.
20. (Review, editorial + Appendix A) The commit pinning note records the Lean-affecting source state (`f035a9d`) and the toolchain pins; the engine fixes are committed alongside this revision, and the sweep self-test carries all three anchors.

**Revision note (v1.3, 2026-11-23) — response to the third external review (of v1.2).** The review's verdict: mathematical acceptance **PASS**, computational acceptance through `10^7` **PASS** (exhaustive independent re-implementation matched all twelve reported statistics), four computational regression anchors **4/4 PASS**, the F-09 rebuttal **accepted** (the review's own 87.34% was withdrawn), and **minor revisions required** before v1.3, with full billion-scale and Lean-execution reproducibility as the standing acceptance gate. All V12 findings were implemented; the reviewer's priority-1 item is closed at the strong end:

21. (V12-01 — **Theorem 5.2 is now Lean-verified**, the reviewer's priority-1 alternative) The extraction direction was formalized and compiled with **0 `sorry`s**: `ErdosStrausConjecture/FiniteSearch.lean`, theorem `witness_extraction` — for an odd prime `p ≡ 1 (mod 4)` with `p % 4 = 1` (`Nat.Prime`), given the smallest-denominator solution, the theorem produces the admissible parameter `u = 4x − p` with `0 < u ≤ 2p`, `u % 4 = 3`, `Nat.Coprime (p·x) u`, and the positive witness `T = 4xy − p(x+y)` with `T ∣ (p·x)²`, `(T + p·x) % u = 0`, `((p·x)²/T + p·x) % u = 0`. Axiom audit: `#print axioms` gives the standard trio only (`propext, Classical.choice, Quot.sound`); neither documented project axiom is in its dependency chain, and the module is in the (now ten-module) CI build set.
22. (V12-02) Remark 2 **replaced, not qualified**: Theorem 5.2 already establishes a terminating decision procedure per prime (termination does not depend on (H24)); a proof of (H24) guarantees the procedure always returns a solution; only a quantitative covering theorem would shrink the search.
23. (V12-03) §6.3 restructured around the three-objective distinction (finite domain: proved; witness existence: open ⊃ (H24); smaller bound: open, quantitative) and the exact research quantity `F(p) = min{u : −1 ∈ S_u(p(p+u)/4)}`; `B(p) = 2p−3` is now a theorem; the `O(log p)`/`O(log²)`/constant claims are named as research questions, justified by none of the evidence; the conclusion restated accordingly.
24. (V12-04) §6.5 now states the `10^9` sweep population **as a mathematical predicate** (prime interval, congruence classes, the uniform b₃-hard filter including phantoms, the complete ordered admissible parameter set including composites, and the first-working definition), so the population is reconstructible from the paper alone. Independent reproduction remains the standing acceptance gate for the global 83-maximum claim.
25. (V12-05) Appendix A records the full artifact-provenance table: Lean-module commit (`f035a9d3ddbba0dedb674d99b3c4060c259c44c2`), axiom-audit source and command, the certificate dataset and both sweep-result JSONs and the non-parametric dump by SHA-256, the certificate-verifier and corrected sweep-engine commits, the manuscript release tag `paper-v1.3`, and the exact compiler and execution commands.
26. (V12-06) Theorem 5.2's statement generalized to every odd prime `p ≡ 1 (mod 4)` (the `mod 24` class is now the motivating instance); the statement carries an explicit no-novelty-claimed scope note (the smallest-denominator and divisor-factorization ingredients are classical; the contribution is the machine-checked composition with the span framework); the reviewer's domain simplification (`{3, 7, …, 2p−3}`, `(p−1)/2` parameters, none divisible by `p`) is included as a domain remark.
27. (Reviewer §4.2, the missing coprimality step) `gcd(u, x) = 1` is now proved explicitly inside Theorem 5.2's paper proof (and in the Lean term, where the coprimality of `u` with both `p` and `x` is established before the product), closing the gap between `gcd(u, p) = 1` and the required `gcd(u, M) = 1`.
28. (V12-07) The historical v1.1 revision note's `u = 227` now carries an explicit supersession marker pointing to the corrected v1.2 sweep (item 11).
29. (V12-08) Reference item 11's author order corrected to *Spiridon Mihnea and Dumitru C. Bogdan* per the arXiv metadata, and the bibliography-verification note updated to 2026-11-22/23 (the three references added with the v1.2 revision are now within the verification statement).
30. (V12-09) The introduction's identity-hunting sentence now matches §6.4's precise scope: the class `≡ 1 (mod 12)` is closed to finite systems of uniform polynomial identities; other congruence-based approaches (e.g. Bloom–Elsholtz covering systems) remain open alternatives.
31. (Reviewer §4, minor) The F-09 rebuttal's intermediate quotient corrected to `0.87030963` (the reviewer's erratum; the final 87.0% unchanged), and the review's withdrawal of its own 87.34% acknowledged in the item.

**Remaining after v1.3 (per the review's gate table):** independent Lean compilation and axiom-audit execution by a second party; independent reproduction of the billion-range sweep (population predicate above + the pinned compiler/execution commands); verified byte-integrity of the committed certificate file (comparable to the record-wise verification already applied); and then the program shifts, per the review's own recommendation, from validating the framework to investigating span-reachability: `F(p)` behavior, bounded product-set growth, composite-parameter interaction, and the classical mod-840 narrowing as the small population to target.

**Revision note (v1.4, 2026-11-23) — response to the fourth external review (of v1.3).** The review's verdict: mathematical acceptance **PASS**; independent computational acceptance **PASS** — an entirely independent C++ re-implementation reconstructed the sweep from §6.5's population predicate and reproduced all eleven published statistics and the complete 21-row distribution exactly, finding a **second maximum-record prime** `651,412,441 → u = 83` and the (H24)-specific counts `2,364,031` / `2,110,409`; release integrity **FAIL**, publication readiness **HOLD**, with eleven remediation items. All P0/P1/P2 items implemented:

32. (V13-01, P0) New immutable release tag **`paper-v1.4`** pointing at the complete accepted tree (the v1.3 tag `paper-v1.3` is preserved unchanged as provenance and is now documented as known-incomplete in Appendix A).
33. (V13-02, P0) `scripts/print_axioms.lean` gains the explicit `import ErdosStrausConjecture.FiniteSearch` (the reviewer was right: the previous import set could not resolve `witness_extraction`); the audit was **re-executed by Lean** and all ten results confirmed, and the Appendix A axiom table now carries the `witness_extraction` row.
34. (V13-03, P1) The proof-term audit is now a **CI regression gate**: `scripts/check_axioms_audit.py` is executed on the `print_axioms.lean` output in CI and fails (build-red) on `sorryAx`, either documented project axiom, any unexpected dependency, a missing theorem result, or a Lean execution error.
35. (V13-04) The Appendix A source-pinning narrative rewritten: the stale "commits after `f035a9d` touch only paper text" claim removed; release trees are pinned by full immutable tags (`paper-v1.4`), with the v1.3 incompleteness documented.
36. (V13-05, P0) The `100M–1B` artifact **REGENERATED** with the composite-inclusive full-u-set engine: 2,850,823 hard cases, 0 failures, maximum first-working `u = 83` (the stale copy's 167 and its missing composite buckets are superseded; SHA-256 `db3b322b…d275d` replaces the obsolete pin in Appendix A). Both regenerated sweeps also carry the **uncapped non-parametric counter** (the previously committed `1,024`-capture ceiling is retired root-and-branch) and the native (H24)/(≡ 13) split. A new middle-range artifact (`10M–100M`) closes the non-parametric three-way decomposition exactly: 34,506 + 283,063 = 317,569.
37. (Reviewer §4.1) The engine's self-test now pins **four** anchors — `1129→11`, `8803369→107`, `32349601→15`, and the reviewer's second maximum-record prime `651412441→83` — verified on this repository's own engine (exit 0), alongside the 1,326-case brute-force cross-check.
38. (V13-06) The parameter-ceiling discrepancy (text 251 vs source/metadata 255) harmonized at **255** across source comment, header, JSON metadata, README, and §6.5 — the recorded maximum 83 made the discrepancy immaterial, and the note says so. Stale "prime-only" source comments rewritten.
39. (V13-07, editorial) §6.3's bound comparisons corrected to exact values (`2p = 575,134,562` at `287,567,281`; `2p = 17,606,738` at `8,803,369`); §6.1's "weighted subset-sum" → "bounded modular integer combination"; §6.2's discrete-log paragraph carries the explicit cyclic-scope caveat; the CI step renamed to the ten-module set; the Appendix A reproduction block gives the explicit `FiniteSearch` build command.
40. (Reviewer §3.3) The (H24)-specific population statistics are now native fields of the regenerated artifacts (`h24_hard_cases` / `h213_hard_cases`) — and, independently re-verified here, they **match the reviewer's numbers exactly** (2,364,031 and 2,110,409).
41. (Reviewer §6) The excluded-class observation recorded in §6.5 as a theorem-shaped ingredient: a b₃-predicate *failure* yields a divisor-span witness at `u = 3` by construction (`q ≡ 2 (mod 3)` divides `M`), so with the independent reproductions and the scaling lemma the framework verifies the conjecture computationally for **all `2 ≤ n ≤ 10^9`** — non-record, framework-validation statement, attributed to the review.

**Remaining after v1.4 (the reviewer's own gate table):** independent Lean compilation and proof-term audit by a second party; verified byte-integrity of the committed certificate file; independent non-parametric *witness-classification* statistics (the three-way count decomposition above is verified; the witness-strand classification re-implementation remains open); and — after the framework freeze the review recommends — the actual mathematics: universal span reachability (`F(p) ≤ 2p−3`).

**Revision note (v1.5, 2026-11-24) — response to the fifth external review (of v1.4).** The review's verdict: mathematical acceptance **PASS**, independent computational acceptance **PASS** (the reviewer recompiled and re-ran their retained engine in 5.12 s: 3,194,231 / 0 failures / 2,364,031 (H24) / max `u = 83`, 21/21 distribution buckets matching, both `u = 83` record primes reproduced, and all three committed sweep-artifact SHA-256 hashes recalculated from the tagged byte stream and confirmed), release integrity **PASS**, with one high finding (V14-01, arithmetic safety in the repository's C engine) and four lower findings. All items implemented, plus the reviewer's requested independent-kernel gate:

42. (V14-01, P0 — **fixed beyond the review's line-grep**) The two cited `d1` multiplication sites in `solve_umethod` now widen to `i128` before the admissibility bound check, in **both** engines; and the undefined-behavior sanitizer exposed a third overflow the review's inspection missed — the divisor-table construction `divisors_of_square` accumulated per-prime exponent overshoots whose intermediate products also overflowed i64 (`exact_span_sweep.c:193`, aborting the sanitized build). That construction now accumulates in 128 bits and keeps only divisors ≤ `M` (the candidate set is unchanged: `d1 = d1n · divs[b]`, `d1n ≥ 1`, so divisors above `M` were never admissible). Both engines rebuilt and re-ran under `-fsanitize=undefined -fno-sanitize-recover=undefined`: **zero sanitizer reports**, self-test clean (the four anchors plus the 1,326-case cross-check), and the full `[10^7, 10^9)` sanitized re-run completed in 67 s with **every published statistic reproduced exactly** — in the corrected-execution sense the remediation is behavior-neutral in effect (the corrected binaries reproduce all previously published statistics), but the earlier claim that the overflow was *behavior-preserving* is retracted per the sixth review's V15-05: undefined behavior provides no general correctness guarantee; the defensible statement is that the corrected, sanitizer-clean execution reproduced all previously published statistics (this was further qualified at v1.5 by recording that the pre-fix counts are witness-selection statistics, not intrinsic properties).
43. (V14-01, P0) All three sweep artifacts **regenerated under sanitization** and their Appendix A SHA-256 pins updated (`d9f7720b…`, `b2fcbca4…`, `c0ea3d42…`); the regenerated counts match the reviewer's independent execution statistic-for-statistic.
44. (V14-02) The non-parametric count is now **explicitly qualified** as "the number of primes for which the first witness selected by the specified enumeration algorithm is non-parametric"; the review's `p = 193, u = 7` example (both a parametric and a non-parametric witness at the same parameter) is recorded; and the engine implements the review's **three-way classification** by scanning all witnesses at the first-working parameter — `[10^7, 10^9)`: **2,876,662** parametric-first / **228,486** both-types-non-parametric-first / **89,083 (2.79%) no parametric witness at the first-working parameter** — the last being the review's named research target, now a native artifact field (`witness_no_param_at_first_u`) on all three ranges.
45. (V14-03, P1) The witness-extraction theorem's conclusion **now retains the defining equation** (`u + p = 4 * x`), and a **composed biconditional** `finite_search_equivalence` is added to `FiniteSearch.lean`: for an odd prime `p ≡ 1 (mod 4)`, `IsErdosStraus p ↔ (span witness at the paper's parameter)`, proven by composing the extraction (forward, via the denominator-reordering cases) with `u_method_witness` (reverse, via the mod-to-dvd conversions). The composed theorem is in the CI axiom gate (the gate list extended from 10 to **11 principal results**, and the checker now matches **fully-qualified theorem names** per V14-04).
46. (V14-04, P1) The CI audit step runs under `shell: bash` with `set -euo pipefail`, so a Lean-execution failure can no longer be masked by `tee`.
47. (V14-05) Appendix A's reproduction command is now path-consistent (build to `./exact_span_sweep`, execute `./exact_span_sweep`), adds the sanitizer flags, and records the review-retained independent implementation's exact repository path and SHA-256 (`sweep_exact/third_party_independent_sweep.cpp`, `4ffeea9f…b9a2c776f247427bddc70c`).
48. (Fifth-cycle addition — **independent proof-kernel verification**) Closing the standing "Independent Lean compilation / proof-term audit" gate at a stronger standard: the principal-theorem dependency closure was exported with lean4export pinned at `a3e35a5` (toolchain `v4.30.0`) and re-checked with **nanoda at `0da9f98` (v0.4.32)** — a Rust implementation of the Lean 4 type-checking kernel independent of Lean's own. Result: **13,076 declarations checked, zero typechecker errors, exit 0**; all eleven principal theorems present in the closure; the export's axiom set exactly `propext` / `Quot.sound` / `Classical.choice`, no `sorryAx`, no `Lean.trustCompiler`, neither documented project axiom. Export SHA-256 `b424d34a…c5a808cf`; pins, config, log, and reproduction commands in `verification_nano/NANODA_RUN.md`. Nanoda is now standing in the verification pipeline for all future Lean-bearing releases of this program.

**Remaining per the reviewer's gate table:** certificate-dataset byte-integrity by the reviewer's own execution (the reviewer's independent engine traversed the full certificate population but did not hash the committed JSONL; both this repository's CI checker and the reviewer's exhaustive re-derivation cover the same 166,011 population); and — as the framework now freezes under all acceptance standards — the primary research shift to **universal span reachability**, seeded by the v1.5 witness-classification data: characterizing the 89,083-prime class with no parametric witness at the first-working parameter.

**Revision note (v1.6, 2026-11-24) — response to the sixth external review (of v1.5).** The review's verdict: mathematical and computational acceptance **PASS** across every gate (the reviewer's extended independent engine — 16.28 s — examined every admissible witness at the first-working parameter and reproduced all ten published measurements, all 21 distribution buckets, both `u = 83` record primes, and all three-range witness-classification tables exactly; four accessible artifact hashes recalculated from the tagged byte stream and confirmed), with three medium acceptance items (strict Nanoda enforcement, retained verification evidence, Nanoda in CI) and three manuscript corrections. Implementation:

49. (V15-01, P1 — strict enforcement) `unpermitted_axiom_hard_error: true` and `unsafe_permit_all_axioms: false` are recorded on committed strict configs. The strict run **passed on the v1.5 export before any manuscript change** (exit 0), and was then re-executed on the v1.6 export (13,083 declarations — the two new §4 lemmas' declarations — zero typechecker errors, exit 0). The claim "the exported closure contains exactly three axioms" is now backed by a hard-abort policy run plus an independent byte-level enumeration of the export: exactly 3/12,129 declaration records are axioms (`propext`, `Quot.sound`, `Classical.choice`), recorded in `export_axioms.json`.
50. (V15-02, P1 — evidence retention) The complete evidence pack is now committed under `verification_nano/`: `principal_export.ndjson.gz` (the full 53,820,117-byte export environment, SHA-256 `c61d4ba4…1c25d17`, compressed), both Nanoda configs, both execution logs, `lean_build.log`, `axiom_audit.log`, `export_axioms.json`, and `SHA256SUMS` covering all of them and both computational datasets. A separate reviewer can now byte-verify everything the paper reports about the kernel check.
51. (V15-03, P2 — CI) The workflow's CI-enforced half is the proof-term axiom audit (extended to **13 principal results** at v1.6); the Nanoda chain is fully scripted in `scripts/nanoda_gate.sh` and executed as the documented **manual release gate** the reviewer's V15-03 explicitly permits, with the local pinned lean4export (`a3e35a5`, toolchain `v4.30.0`) and nanoda (`0da9f98`) builds.
52. (V15-04, P1 — provenance) Appendix A's provenance table, pinning narrative, and kernel-check rows updated throughout: tags `paper-v1.4` → the v1.6 lineage (`paper-v1.5` = `ee9b8dca…`), ten → **13** audited principal results, and the manuscript row now points at `paper-v1.6`.
53. (V15-05, P2 — arithmetic-safety wording) The magnitude claim corrected: near `p = 10⁹`, `x ≈ p/4` and `px² ≈ p³/16 ≈ 6.25 × 10^{25}` (the ≈2.12 × 10^{21} figure was the review's smaller anchor-scale example); and the "behavior-preserving" claim is retracted in favor of the defensible statement that the corrected, sanitizer-clean execution reproduced all previously published statistics.
54. (V15-06, P1 — classification) The review's **intrinsic witness classification** added to §6.5 alongside the retained witness-selection statistics (the two agree on the 89,083-prime research population), and the review's **one-sided product-set characterization** is formalized in Lean: `parametric_divisibility` (`y ∣ z ⟺ T ∣ M`) and `param_exists_iff_onesided` (a parametric witness exists ⟺ `−1 ∈ 𝒟_u(M)`, some divisor `d ∣ M` with `d ≡ −1 (mod u)`) — the latter axiom-clean at `[propext, Quot.sound]` alone. The research population is thereby exactly characterized as the `𝒮_u \ 𝒟_u` difference at the first-working parameter.
55. (sixth review, certificate-file integrity — the review's remaining "Pending") The committed `results/layer4_certificates.jsonl` (166,011 records) and `sweep_exact/nonparametric_1e7_1e9.jsonl` (317,569 records) were re-validated from the committed bytes with exact big-integer arithmetic: **zero failures across 483,580 records**, every witness satisfying `4/n = 1/x + 1/y + 1/z` exactly, every certificate field cross-checked, both datasets' SHA-256 pinned in `SHA256SUMS`.

**Research outlook (sixth review §9, adopted):** with the acceptance program closed, work shifts to the mathematical structure of the 89,083-prime `𝒮_u \ 𝒟_u` population — the one-sided/centered product-set difference at v1.6's formalized criterion, mod-840 filtering of the class, the centered-reachability exponent combinations, and quantitative upper bounds on `F(p)`. The 89,083 primes are not counterexamples: each possesses a valid Erdős–Straus representation; they are the class where the centered criterion reaches what the restricted parametric criterion cannot.

**Revision note (v1.7, 2026-11-24) — response to the seventh external review (of v1.6, the point of this CHANGELOG's extraction).** The review's verdict: mathematical and computational acceptance **PASS** across every gate (the reviewer's extended independent engine re-executed with the classical mod-840 reduction and reproduced all ten published measurements, all 21 distribution buckets, and all three-range witness-classification tables exactly; seven of seven accessible evidence-file hashes confirmed), with one high finding on the release-gate script, three medium findings, and three low manuscript corrections. Implementation:

56. (V16-01) The **complete divisibility biconditional** `parametric_divisibility_iff` (`T ∣ M ⟺ y ∣ z`) is now a standalone Lean theorem: the reverse direction derives `z*u*T = M*(y*u)`, cancels `u > 0`, substitutes the assumed `y ∣ z` witness, and cancels via the quotient's positivity; the CI audit gate now covers **14 principal results** (the iff's axiom set: the standard trio). The v1.6 manuscript's one-directional qualification is superseded by the composed theorem.
57. (V16-02, P0) `scripts/nanoda_gate.sh` no longer edits the Nanoda config with `sed` (the pattern could not match the indented JSON): the config is updated **structurally** with a Python JSON round-trip asserting the strict-enforcement keys, and the exact export SHA-256 is recorded immediately before Nanoda executes.
58. (V16-03) The release gate now establishes a single execution baseline: it asserts both locally installed tool revisions against the pins (`nanoda 0da9f98`, `lean4export a3e35a5`), captures the Lean build log, validates the audited theorem count, **regenerates every evidence file it hashes** (build log, audit log, export, axiom enumeration, strict log), and fails closed on any missing artifact. End-to-end gate run at v1.7: **PASS** (13,086 declarations checked, zero errors; export `67a69e35...e471`).
59. (V16-04) `scripts/extract_export_axioms.py` resolves **full hierarchical names** through the export's intern table (prefix records concatenate with the implicit-dot separator; numeric-literal records are skipped), asserts the axiom set is exactly the trio before writing, and resolves all 14 principal theorem names fully qualified.
60. (V16-05) The overflow multiplier corrected: `6.25 × 10^{25}` against the signed 64-bit maximum `9.22 × 10^{18}` is `≈ 6.8 × 10^6`, not `≈ 6.2 × 10^{14}`.
61. (V16-06) The centered product set's description corrected to **multiplicative inverses** (the opposite-residue collision problem `D ∩ (−D)` is a separate, distinct formulation — both now recorded in §6.5).
62. (V16-07) The §6.5 axiom-assignment sentence rewritten (the previous `respectively` pairing was reversed); the main text now agrees with Appendix A and the committed audit log.
63. (Editorial) Typographic corrections applied (formal-reduction sentence, 217-entrant phrasing, certificate-layer domain wording, doubled conjunction, reran → rerun, provenance-table label, build-job reconciliation against the committed log, "sanitizer-clean" qualification removed from the kernel-record reference); the reproduce-from note updated to `paper-v1.7` for the 14-theorem export; this CHANGELOG extracted from the manuscript per the review's editorial recommendation.
64. (Research record) The seventh review's mod-840 computation is archived byte-faithfully (`sweep_exact/third_party_independent_mod840.cpp`, SHA-256 `3b5fafb47750c10fa8c19c7dc950be01b6a3c8c87043df039c523dace4163d40`, with committed output and digest) and re-executed by this repository with every statistic reproduced exactly; the 22,222-prime mod-840 research cohort, its per-residue distribution across the six classical classes, and the one-sided-set product/inverse formulation (`S_u(M) = D_u(M) * D_u(M)^{-1}` with the opposite-residue collision criterion and the pigeonhole sufficiency `|D_u(M)| > φ(u)/2`) are recorded in §6.5. Research priorities adopted: formalize `S_u(M) = D_u(M) * D_u(M)^{-1}`, the collision criterion, and the cardinality bound; analyze divisor-residue set growth and the per-class nonparametric-only frequencies; seek an analytical centered-reachability guarantee.

---

**Revision note (v1.8, 2026-11-24) — response to the eighth external review (of v1.7).** The review's verdict: mathematical acceptance **PASS** and computational acceptance **PASS** with all twelve published measurements, both parameter distributions, the per-residue mod-840 counts, and every accessible artifact hash reproduced exactly; the archived independent source and output confirmed by exact Git blob match against the v1.7 tag; zero new mathematical defects. Findings implemented:

65. (V17-01) `scripts/extract_export_axioms.py` validation hardened to the review's exact predicate: only **fully qualified** `ErdosStrausConjecture.<name>` `thm` records are accepted, each exactly once, with missing names, duplicates, non-fully-qualified principal matches, and genuinely unresolved name ids all failing closed (hygienic auxiliary names are skipped and counted, never matched).
66. (V17-02) `scripts/nanoda_gate.sh` tool-provenance hardening: both checkout source trees must be **clean** (dirty tree fails), both executables are **rebuilt from their pinned revisions** on every gate invocation, the binary hashes are recorded, and the export SHA-256 is **compared before and after** the Nanoda run (a change fails the gate).
67. (V17-03) Appendix A's Lean-modules provenance row now pins **`paper-v1.8`** (the v1.7/v1.8 lineage recorded), agreeing with the manuscript row.
68. (V17-04) The build-job statistic corrected to the committed log's 8,481 jobs.
69. (V17-05) The residue-class populations corrected (169 is the smallest total, not 1) and the substantive signal recorded: the **nonparametric-only rate splits 3-vs-3** (classes 1/121/361 near 4.1–4.2% against 169/289/529 near 1.5%), adopted as the next structural question.
70. (V17-06) §6.5's kernel-verification paragraph now summarizes the current release (15 theorems, strict, regenerated per-gate); the historical per-release instructions in `verification_nano/NANODA_RUN.md` are marked as historical.
71. (Editorial) All ten typographical corrections applied as specified, including "Supporting Lean modules" replacing "Certified context modules".
72. (Research record) The eighth review's `p ≡ 13 (mod 24) ⇒ F(p) = 3` observation is promoted to a **machine-checked lemma** (`h213_parametric_u3`, in the 15-result CI axiom audit, now the program's 15th principal result): the witness direction is fully formalized, and the converse-side structure (the (H24) hard-case predicate forcing every divisor residue to 1, so `u = 3` fails) is recorded in §6.5. The 830,200 invariant (full sweep minus (H24) = the u = 3 population) is now a regression invariant. Research priorities adopted: formalize `S_u(M) = D D^{-1}`, the opposite-residue collision criterion, the cardinality bound, and the full p ≡ 13 lemma; analyze the 3-vs-3 rate split across the six mod-840 classes; seek an analytical guarantee of an opposite-residue collision at some admissible parameter.

**Publication presentation** (the review's §9: single methods/results narrative, individually numbered criteria, supplementary defect histories) is acknowledged as recommended and adopted for the next revision pass; it is presentational, not mathematical.

**Revision note (v1.9, 2026-11-24) — response to the ninth external review (of v1.8).** The review's verdict: mathematical acceptance and computational acceptance **PASS** (the new mod-24 witness theorem explicitly validated, with the reviewer noting it in fact requires no primality hypothesis — the arithmetic construction works for every positive integer `13 mod 24`); the fifteen-theorem axiom audit and export enumeration parsed independently with exact agreement; the verification-infrastructure progression v1.5-v1.8 (11/13/14/15 theorems; 13,076/13,083/13,086/13,093 declarations, zero typechecker errors throughout) acknowledged as substantially stronger than v1.5. Findings implemented:

73. (V18-01) The **Mordell (1969) obstruction** now carries its **primitiveness hypothesis** in both the introduction and §6.4: for a primitive class `gcd(r, m) = 1` (as Elsholtz–Tao state explicitly), a uniform polynomial identity cannot exist when `r` is a quadratic residue mod `m`; non-primitive QR classes are exempt (counterexample recorded: `n ≡ 4 (mod 12)`, `4/n = 1/(n/2) + 1/n + 1/n`).
74. (V18-02) **`F(p)` restored to a complete definition on the primes `p ≡ 1 (mod 4)`**: `min{u ∈ {3, 7, …, 2p−3} : −1 ∈ S_u(p(p+u)/4)}`, with `F(p) = ∞` when the set is empty — so the (H24) equivalence and the mod-24 lemma use one well-defined function, defined exactly on the hypothetical-counterexample cases.
75. (V18-03) The `u = 3`-fails converse is now stated **only for (H24) primes satisfying the hard-case predicate**, with the review's `p = 97` counterexample recorded (`4/97 = 1/25 + 1/970 + 1/4850`).
76. (V18-04) The release gate now persists `verification_nano/verification_provenance.json`: full Nanoda and Lean4Export source commits, **binary SHA-256 hashes** (recorded — not merely printed), toolchain versions, UTC timestamp, project source revision, and the export SHA-256 **before and after** the check (asserted equal). The manifest is itself hashed into `SHA256SUMS`.
77. (V18-05) The export-enumeration output schema change (count-based uniqueness map) is documented in the script; **unresolved axiom-name ids now cause explicit rejection** (the fallback removal complements the thm-side strictness from v1.8).
78. (Appendix A — single release summary) The provenance table is labeled as the single v1.9 summary; the Lean-modules row directly identifies `paper-v1.9` with the lineage pointer to this CHANGELOG; the audit row reports **15 principal results**; the build statistic is sourced to the regenerated committed log with the gate's 0-error condition named as the invariant; the axiom table gains the `h213_parametric_u3` row (`propext, Classical.choice, Quot.sound`); the kernel-check row leads with the v1.8 execution (13,093 declarations) and the v1.5-v1.7 lineage; the revision-history pointer reads v1.1-v1.9.
79. (Editorial) All ten typographical corrections applied as specified; the **abstract** now summarizes the billion-range sweep, the mod-840 cohort, and the independent-kernel verification (the review's note that the abstract under-concentrated on the larger contributions). The publication-presentation recommendations (§9) are acknowledged and adopted for the next pass.

Also recorded (ninth review §3.1): `h213_parametric_u3`'s arithmetic requires no primality hypothesis — the lemma's statement has none, and the witness is explicit: `x = (p+3)/4`, `y = (M+2)/3`, `z = M(M+2)/6`.

**Revision note (v1.10, 2026-11-24) — response to the tenth external review (of v1.9): framework freeze.** The review's verdict: mathematical acceptance and computational acceptance **PASS** (principal Lean sources byte-identical v1.8 → v1.9 — no re-verification required), with one confirmed integrity defect and one defensive-validation gap in the scripts, plus editorial items. Findings implemented:

80. (V19-01) The release-gate operations **reordered** exactly per the review's steps: finalize the provenance JSON **before** generating `SHA256SUMS`; compress the export; build the manifest over final bytes; then **execute `sha256sum -c verification_nano/SHA256SUMS`** and report PASS only if every checksum verifies. The manifest itself no longer carries a free-text trailer (the uncompressed-export digest moved into the provenance JSON's `export_sha256_uncompressed` field), so `-c` validates every line. The gate's recorded PASS is now backed by its own checksum verification.
81. (V19-02) The **bare-tail fallback removed** from the intern-table resolution: unresolved hierarchical names never enter the authoritative resolution table; consumers fail closed on missing ids (hygienic `num`-shaped names are handled separately and can never satisfy an audited name). Behavior verified on the real export (15/15) and on the reviewer's synthetic unresolved-prefix axiom (rejected).
82. (V19-03) The provenance manifest now distinguishes the **proof-verification source revision** (v1.8's `a4077e6c…`, against which the verification ran, with principal Lean sources byte-identical through the documentation releases) from the **publication release** (`paper-v1.10`), per the review's carrying-forward note.
83. (V19-04) §5 Remark 1's logical-strength statement corrected: the documented axiom quantifies over a broader domain and, by Theorem 5.1, is **logically equivalent** to (H24) — not "formally stronger than necessary".
84. (V19-05) §6.2 now states the least-non-residue bounds' scope explicitly: they guarantee **existence** for a specified modulus, neither that a non-residue divides `M` nor that `M`'s bounded product set reaches `−1 (mod u)`.
85. (Editorial) The review's typographical corrections applied (duplicated `F(p)` definition removed — the v1.9 insertion had left the original lead sentence in place; duplicated approximation removed; 14-result → 15-result; the "Current (v1.8) execution" framing carried forward in the review's wording; punctuation and row-label fixes).
86. (Publication presentation) The review's §7 assessment is acknowledged ("Mathematical correctness: very good; claim discipline: very good"); the §6.5 four-subsection consolidation is adopted for the next pass, with this CHANGELOG continuing to hold the per-defect history.

**Revision note (v1.11, 2026-11-24) — final copyedit per the eleventh review (of v1.10): publication closeout.** The review found no mathematical blocker (framework accepted and frozen; all eight accessible evidence checksums independently verified; export-validator correction confirmed at source level). Closeout items:

87. (V110-01) The duplicated `F(p)` definition lead-in removed (the v1.9 insertion had left the original sentence fragment ahead of the replacement); the domain phrasing standardized.
88. (V110-02) The damaged Remark 1 sentence replaced wholesale with the review's wording ("The documented axiom quantifies over a broader domain than necessary. Theorem 5.1 establishes that its content is logically equivalent to (H24).").
89. (V110-03) The §6.2 rendering artifacts fixed at source: the emphasis spans that rendered literally were rewritten (`**not**` and `*reachability*` to plain wording), and an unbalanced inline-code span (`(ℤ/uℤ)*`) repaired — the manuscript now has zero odd-backtick lines.
90. (V110-04) The verification/publication wording synchronized: the kernel-verification paragraph describes the proof execution on the paper-v1.9 source tree (Lean sources byte-identical through v1.10) and Appendix A's provenance row distinguishes the verification baseline from the publication tag.
91. (V110-05) The release-gate diagnostic corrected (15, not 13, audited results).
92. (Proofreading) The review's table applied: the `5 (mod 8)` class statement phrased as witness-existence at `u = 3`, the least-non-residue sentence bound-phrased, the "factor_x tests only odd primes" wording, the distribution-specification sentence, and the exact-integer-arithmetic phrasing.
93. (PDF presentation) Page numbers added via the print template; long tables permitted to break across pages with repeating headers (fixing the split axiom table and the near-empty page 15); section heads kept with their first paragraph.

**Revision note (v1.12, 2026-11-24) — response to the twelfth review (of v1.11): remediation program closed.** The review's verdict: "Accept v1.11 and close the general remediation program" — no mathematical publication blockers, PDF presentation PASS, principal sources byte-identical. Items:

94. (V111-01) The kernel-verification provenance paragraph replaced with the review's exact carrying-forward sentence (execution on the paper-v1.9 tree, recorded in the paper-v1.10 manifest, carried forward to v1.11 without re-execution); Appendix A distinguishes the verification-source revision, the manifest's recorded publication release (historical, not retroactively altered), and the current release. The historical manifest itself was not modified.
95. (V111-02) The `5 (mod 8)` statement reworded: every positive integer in the class admits the explicit representation with `u = 4x − n = 3` — without implying that the admissible-span coprimality condition holds for composite members (the review's `n = 21` example: `M = 126`, `gcd(3, 126) = 3`, recorded).
96. (V111-03) The `F(p)` domain-ambiguity fixed: "the remaining finite-search objective is to establish `F(p) ≤ 2p−3` for every prime `p ≡ 1 (mod 24)`. This is equivalent to (H24)."
97. (V111-04) Parameter-ceiling descriptions made implementation-consistent (repository 255, independent engines 251, observed maximum 83; the v1.4 harmonization history moved to this CHANGELOG).
98. (V111-05) The concluding open question scoped precisely: every prime satisfying **both** the (H24) residue condition **and** the hard-case population predicate.
99. (Proofreading) seven-case partition; "succeeds for `p` if and only if"; "no unfinished proofs in the principal results"; the nested parenthetical simplified; "at the first-working parameter" retained at the count summaries; "type-checker" normalized in the narrative (quoted gate output left verbatim); the author's note shortened to "Corrections and independent verification are welcome."; the positioning-statement review reference moved to this CHANGELOG.

The publication-quality restructure (journal edition) remains acknowledged as optional, per the review's §7 table. The remediation program is closed; the research manuscript on the 22,222-prime mod-840 cohort and universal opposite-residue reachability is the next deliverable.

