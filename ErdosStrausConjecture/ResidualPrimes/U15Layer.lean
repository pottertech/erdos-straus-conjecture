/-
Copyright (c) 2026 Potter's Quill research. All rights reserved.
Released under the research contract of the residual-primes program.
-/
import ErdosStrausConjecture.ResidualPrimes.U11Layer

/-!
# The u = 15 layer (the first squarefree-composite parameter)

The census facts for `u = 15 = 3 · 5` (E-029 through E-032, the composite
extension of the u = 11 program). This module formalizes the admissibility
side: for `4·x = p + 15` with `p` prime above 5, both `x` and `M = p·x` are
coprime to 15, so every hard-case record is admissible at the composite
layer — the E-029 census row `inad = 0` as a theorem. The residue transfer
`x ≡ 4·p (mod 15)` is included as the structural glue.
-/

namespace ResidualPrimes

/-- The 3-divisibility transfer: `4·x = p + 15` with `3 ∣ x` forces `3 ∣ p`
(`4x ≡ p` mod 3 because both 4 and 15 reduce to the identity mod 3). -/
theorem u15_x_mod3_of_dvd (p x : ℕ) (hx : 4 * x = p + 15) (h3 : x % 3 = 0) :
    p % 3 = 0 := by omega

/-- The 5-divisibility transfer: `4·x = p + 15` with `5 ∣ x` forces `5 ∣ p`
(`4x ≡ p + 15 ≡ p` mod 5). -/
theorem u15_x_mod5_of_dvd (p x : ℕ) (hx : 4 * x = p + 15) (h5 : x % 5 = 0) :
    p % 5 = 0 := by omega

/-- The residue glue: `4·x = p + 15` gives `x ≡ 4·p (mod 15)` (`4` is its own
inverse mod 15). -/
theorem u15_x_residue (p x : ℕ) (hx : 4 * x = p + 15) :
    x % 15 = (4 * p) % 15 := by omega

/-- **The u = 15 admissibility (E-029, `inad = 0` as a theorem).** For
`4·x = p + 15` with `p` prime and `p > 5`, `x` is coprime to 15: any prime
`q` dividing both `x` and 15 is 3 or 5, and the divisibility transfers to
`p` (above), contradicting primality at `p > 5`. -/
theorem u15_x_coprime (p x : ℕ) (hnp : Nat.Prime p) (hgt : 5 < p)
    (hx : 4 * x = p + 15) : Nat.Coprime x 15 := by
  have h3n : ¬ (3 ∣ p) := by
    intro hd
    rcases hnp.eq_one_or_self_of_dvd 3 hd with h | h
    · omega
    · omega
  have h5n : ¬ (5 ∣ p) := by
    intro hd
    rcases hnp.eq_one_or_self_of_dvd 5 hd with h | h
    · omega
    · omega
  have c3 : Nat.Coprime 3 x := by
    refine (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr ?_
    intro hd
    have hm : p % 3 = 0 := u15_x_mod3_of_dvd p x hx (Nat.mod_eq_zero_of_dvd hd)
    exact h3n (Nat.dvd_of_mod_eq_zero hm)
  have c5 : Nat.Coprime 5 x := by
    refine (Nat.Prime.coprime_iff_not_dvd Nat.prime_five).mpr ?_
    intro hd
    have hm : p % 5 = 0 := u15_x_mod5_of_dvd p x hx (Nat.mod_eq_zero_of_dvd hd)
    exact h5n (Nat.dvd_of_mod_eq_zero hm)
  exact (Nat.coprime_mul_iff_right).mpr ⟨Nat.coprime_comm.mp c3,
    Nat.coprime_comm.mp c5⟩

/-- **The composite-layer admissibility of M (E-031, the pair-group side).**
`M = p·x` is coprime to 15 - both factors individually (the p-classes are
themselves units in the CRT pair group `(Z/3)* x (Z/5)*`, the seat of the
E-031 algebra). -/
theorem u15_m_coprime (p x : ℕ) (hnp : Nat.Prime p) (hgt : 5 < p)
    (hx : 4 * x = p + 15) : Nat.Coprime (p * x) 15 := by
  have h1c : Nat.Coprime x 15 := u15_x_coprime p x hnp hgt hx
  have h3n : ¬ (3 ∣ p) := by
    intro hd
    rcases hnp.eq_one_or_self_of_dvd 3 hd with h | h
    · omega
    · omega
  have h5n : ¬ (5 ∣ p) := by
    intro hd
    rcases hnp.eq_one_or_self_of_dvd 5 hd with h | h
    · omega
    · omega
  have c3p : Nat.Coprime 3 p := by
    refine (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr ?_
    intro hd
    rcases hnp.eq_one_or_self_of_dvd 3 hd with h | h
    · omega
    · omega
  have c5p : Nat.Coprime 5 p := by
    refine (Nat.Prime.coprime_iff_not_dvd Nat.prime_five).mpr ?_
    intro hd
    rcases hnp.eq_one_or_self_of_dvd 5 hd with h | h
    · omega
    · omega
  have hpc : Nat.Coprime p 15 :=
    (Nat.coprime_mul_iff_right).mpr ⟨Nat.coprime_comm.mp c3p,
      Nat.coprime_comm.mp c5p⟩
  exact Nat.Coprime.mul_left hpc h1c

/-- The CRT decode: the pair `(r mod 3, r mod 5)` of a residue. -/
def crtPair (r : ℕ) : ℕ × ℕ := (r % 3, r % 5)

/-- **The divisor-residue set** `D_u(M) = { d mod u : d ∣ M }`, as the
image of the natural-divisor Finset. -/
def uDset (u M : ℕ) : Finset ℕ := (Nat.divisors M).image (fun d => d % u)

/-- The membership elimination for `uDset`: a realized residue comes from a
divisor (which exists only when `M ≠ 0`). -/
theorem uDset_mem_elim {u M r : ℕ} (h : r ∈ uDset u M) :
    ∃ d, d ∣ M ∧ M ≠ 0 ∧ d % u = r := by
  simp only [uDset, Finset.mem_image] at h
  obtain ⟨d, hdvd, hmod⟩ := h
  have ⟨hdvd, hM0⟩ : d ∣ M ∧ M ≠ 0 := Nat.mem_divisors.mp hdvd
  exact ⟨d, hdvd, hM0, hmod⟩

/-- The membership introduction for `uDset`. -/
theorem uDset_mem_of_dvd {u M d : ℕ} (hd : d ∣ M) (hM : M ≠ 0) :
    d % u ∈ uDset u M :=
  Finset.mem_image.mpr ⟨d, Nat.mem_divisors.mpr ⟨hd, hM⟩, rfl⟩

/-- **The CRT decode is injective on the residues below 15** (the
distinct mod-15 residues carry distinct `(3, 5)`-pairs). -/
theorem crtPair_injOn15 : Set.InjOn crtPair (Finset.range 15) := by
  intro r hr r' hr' h
  simp only [crtPair, Prod.mk.injEq] at h
  have hlt : r < 15 := Finset.mem_range.mp hr
  have hlt' : r' < 15 := Finset.mem_range.mp hr'
  omega

/-- **The composite-layer deficit bound (E-030/E-031 as a theorem).** The
divisor-residue set at `u = 15` never exceeds the product of the layer sets
at 3 and 5: every realized pair is a member of both layer sets, and the CRT
decode is injective on the residues (so the image does not collapse). This
is exactly the nonnegativity of the E-030 census deficit
`|D3| * |D5| - |D15|`. -/
theorem uDset15_card_le (M : ℕ) :
    (uDset 15 M).card ≤ (uDset 3 M).card * (uDset 5 M).card := by
  have hinj : Set.InjOn crtPair (uDset 15 M) := by
    refine crtPair_injOn15.mono ?_
    intro a ha
    obtain ⟨d, hdvd, hM0, hmod⟩ := uDset_mem_elim ha
    exact Finset.mem_coe.mpr (Finset.mem_range.mpr (by omega))
  have hcard : ((uDset 15 M).image crtPair).card = (uDset 15 M).card :=
    Finset.card_image_of_injOn hinj
  have hsub : (uDset 15 M).image crtPair ⊆ uDset 3 M ×ˢ uDset 5 M := by
    intro w hw
    simp only [Finset.mem_image] at hw
    obtain ⟨r, hr, hwr⟩ := hw
    obtain ⟨d, hdvd, hM0, hmod⟩ := uDset_mem_elim hr
    have h3m : r % 3 = d % 3 := by omega
    have h5m : r % 5 = d % 5 := by omega
    refine Finset.mem_product.mpr ⟨?_, ?_⟩
    · rw [← hwr, crtPair, h3m]
      exact uDset_mem_of_dvd hdvd hM0
    · rw [← hwr, crtPair, h5m]
      exact uDset_mem_of_dvd hdvd hM0
  have hle := Finset.card_le_card hsub
  rw [hcard, Finset.card_product] at hle
  exact hle

/-- The CRT decode at the coprime pair `(a, b)`. -/
def crtPair2 (a b : ℕ) (r : ℕ) : ℕ × ℕ := (r % a, r % b)

/-- **The composite-layer deficit bound, general (E-047).** For nonzero
coprime moduli `a, b`: `(uDset (a * b) M).card <= (uDset a M).card *
(uDset b M).card` - the CRT decode `(r % a, r % b)` is injective on the
realized residues (the coprime modular equations compose one-way via
`Nat.modEq_and_modEq_iff_modEq_mul`, and the bounded range closes it),
and every realized pair routes through both layer sets
(`Nat.mod_mod_of_dvd`). This subsumes the u = 15 bound and gives the
u = 35 bound (5 x 7) as a corollary. -/
theorem uDset_coprime_card_le (a b M : ℕ) (ha0 : a ≠ 0) (hb0 : b ≠ 0)
    (hab : Nat.Coprime a b) :
    (uDset (a * b) M).card ≤ (uDset a M).card * (uDset b M).card := by
  have hab0 : a * b ≠ 0 := by
    intro h
    rcases mul_eq_zero.mp h with h' | h'
    · exact ha0 h'
    · exact hb0 h'
  -- the decode is injective on Dset (a * b)
  have hinj : Set.InjOn (crtPair2 a b) (uDset (a * b) M) := by
    intro r hr r' hr' h
    simp only [crtPair2, Prod.mk.injEq] at h
    obtain ⟨d, hdvd, hM0, hmod⟩ := uDset_mem_elim hr
    obtain ⟨d', hdvd', hM0', hmod'⟩ := uDset_mem_elim hr'
    -- the pairs equal: (r % a, r % b) = (r' % a, r' % b)
    have ha : r % a = r' % a := h.1
    have hb : r % b = r' % b := h.2
    -- route the residues back through the divisors
    have hda : (d % (a * b)) % a = d % a :=
      Nat.mod_mod_of_dvd d (Nat.dvd_mul_right a b)
    have hdb : (d % (a * b)) % b = d % b :=
      Nat.mod_mod_of_dvd d (Nat.dvd_mul_left b a)
    have hda' : (d' % (a * b)) % a = d' % a :=
      Nat.mod_mod_of_dvd d' (Nat.dvd_mul_right a b)
    have hdb' : (d' % (a * b)) % b = d' % b :=
      Nat.mod_mod_of_dvd d' (Nat.dvd_mul_left b a)
    have ha2 : r % a = d % a := by rw [← hmod]; exact hda
    have hb2 : r % b = d % b := by rw [← hmod]; exact hdb
    have ha2' : r' % a = d' % a := by rw [← hmod']; exact hda'
    have hb2' : r' % b = d' % b := by rw [← hmod']; exact hdb'
    -- the two modular equations on d, d'
    have q1 : d ≡ d' [MOD a] := by
      simp only [Nat.ModEq]
      rw [← ha2, ← ha2']
      exact ha
    have q2 : d ≡ d' [MOD b] := by
      simp only [Nat.ModEq]
      rw [← hb2, ← hb2']
      exact hb
    -- the coprime composition
    have hcomp2 : d ≡ d' [MOD a * b] :=
      (Nat.modEq_and_modEq_iff_modEq_mul hab).mp (And.intro q1 q2)
    simp only [Nat.ModEq] at hcomp2
    -- r = d % (a*b) and r' = d' % (a*b), so the composition closes
    exact by rw [← hmod, ← hmod']; exact hcomp2
  have hcard : ((uDset (a * b) M).image (crtPair2 a b)).card =
      (uDset (a * b) M).card := Finset.card_image_of_injOn hinj
  -- the image lands in the product of the two layer sets
  have hsub : (uDset (a * b) M).image (crtPair2 a b) ⊆
      uDset a M ×ˢ uDset b M := by
    intro w hw
    simp only [Finset.mem_image] at hw
    obtain ⟨r, hr, hwr⟩ := hw
    obtain ⟨d, hdvd, hM0, hmod⟩ := uDset_mem_elim hr
    have hda : (d % (a * b)) % a = d % a :=
      Nat.mod_mod_of_dvd d (Nat.dvd_mul_right a b)
    have hdb : (d % (a * b)) % b = d % b :=
      Nat.mod_mod_of_dvd d (Nat.dvd_mul_left b a)
    refine Finset.mem_product.mpr ⟨?_, ?_⟩
    · rw [← hwr, ← hmod]
      simp only [crtPair2]
      rw [hda]
      exact uDset_mem_of_dvd hdvd hM0
    · rw [← hwr, ← hmod]
      simp only [crtPair2]
      rw [hdb]
      exact uDset_mem_of_dvd hdvd hM0
  have hle := Finset.card_le_card hsub
  rw [hcard, Finset.card_product] at hle
  exact hle

/-- **The u = 35 deficit bound** (the E-047 corollary at 5 x 7). -/
theorem uDset35_card_le (M : ℕ) :
    (uDset 35 M).card ≤ (uDset 5 M).card * (uDset 7 M).card :=
  uDset_coprime_card_le 5 7 M (by decide) (by decide) (by decide)

/-- **The CRT-pair membership (the mem-level forward fact).** Every divisor-
realized residue at the composite modulus has its `crtPair2` pair in both
layer sets (the mem-level form of the E-047 image-bound route). -/
theorem uDset_mem_crt_pair {a b M r : ℕ} {d : ℕ} (hd : d ∣ M) (hM : M ≠ 0)
    (hr : d % (a * b) = r) :
    r % a ∈ uDset a M ∧ r % b ∈ uDset b M := by
  have hda : (d % (a * b)) % a = d % a :=
    Nat.mod_mod_of_dvd d (Nat.dvd_mul_right a b)
  have hdb : (d % (a * b)) % b = d % b :=
    Nat.mod_mod_of_dvd d (Nat.dvd_mul_left b a)
  refine ⟨?_, ?_⟩
  · rw [← hr, hda]
    exact uDset_mem_of_dvd hd hM
  · rw [← hr, hdb]
    exact uDset_mem_of_dvd hd hM

/-- **The CRT decode is injective on the bounded residues, generally.**
Two residues below `a * b` carrying the same `(mod a, mod b)`-pair are
equal — for coprime `a, b` (the general form of
`crtPair_injOn15`, the exact site of the CRT deficit formalization: the
pair map is a bijection onto the bounded pairs; which pairs lie in the
layer-set image is the divisor-realization question). -/
theorem crtPair2_injOn_lt {a b : ℕ} (hab : Nat.Coprime a b) :
    Set.InjOn (crtPair2 a b) (Finset.range (a * b)) := by
  intro d hd d' hd' h
  have hltd : d < a * b := Finset.mem_range.mp hd
  have hltd' : d' < a * b := Finset.mem_range.mp hd'
  simp only [crtPair2, Prod.mk.injEq] at h
  have ha : d % a = d' % a := h.1
  have hb : d % b = d' % b := h.2
  have q1 : d ≡ d' [MOD a] := by
    simp only [Nat.ModEq]
    exact ha
  have q2 : d ≡ d' [MOD b] := by
    simp only [Nat.ModEq]
    exact hb
  have hcomp : d ≡ d' [MOD a * b] :=
    (Nat.modEq_and_modEq_iff_modEq_mul hab).mp (And.intro q1 q2)
  simp only [Nat.ModEq] at hcomp
  have hm : d % (a * b) = d := Nat.mod_eq_of_lt hltd
  have hm' : d' % (a * b) = d' := Nat.mod_eq_of_lt hltd'
  rw [hm, hm'] at hcomp
  exact hcomp

/-- The coprime divisor split: every divisor of `m₁ * m₂` factors through
coprime-factor divisors (the surjection underpinning the fold). -/
theorem divisors_split_mem {m₁ m₂ d : ℕ} (hcop : Nat.Coprime m₁ m₂)
    (hd : d ∣ m₁ * m₂) :
    ∃ d₁ d₂, d₁ ∣ m₁ ∧ d₂ ∣ m₂ ∧ d = d₁ * d₂ := by
  refine ⟨d.gcd m₁, d.gcd m₂, ?_, ?_, ?_⟩
  · exact Nat.gcd_dvd_right d m₁
  · exact Nat.gcd_dvd_right d m₂
  · exact ((Nat.gcd_mul_gcd_eq_iff_dvd_mul_of_coprime hcop).mpr hd).symm

/-- **The fold skeleton.** The divisor-residue set at the product of coprime
factors is generated exactly by the divisor-pair product: `uDset u (m₁ * m₂)`
is the image of the divisor-product under `(d₁, d₂) ↦ (d₁ * d₂) % u`. This is
the fold form (the E-031 algebra's first structural layer). -/
theorem uDset_fold_image (u m₁ m₂ : ℕ) (hcop : Nat.Coprime m₁ m₂) :
    uDset u (m₁ * m₂) =
    ((Nat.divisors m₁ ×ˢ Nat.divisors m₂).image (fun q => (q.1 * q.2) % u)) := by
  apply Finset.ext
  intro r
  constructor
  · -- ⊆: a divisor of the product splits and its residue is generated
    intro hr
    obtain ⟨d, hdvd, hM0, hmod⟩ := uDset_mem_elim hr
    obtain ⟨d₁, d₂, hd₁, hd₂, hdd⟩ := divisors_split_mem hcop hdvd
    have ha0 : m₁ ≠ 0 := fun h => hM0 (by rw [h]; exact zero_mul m₂)
    have hb0 : m₂ ≠ 0 := fun h => hM0 (by rw [h]; exact mul_zero m₁)
    have hpair : (d₁, d₂) ∈ Nat.divisors m₁ ×ˢ Nat.divisors m₂ :=
      Finset.mem_product.mpr ⟨Nat.mem_divisors.mpr ⟨hd₁, ha0⟩,
        Nat.mem_divisors.mpr ⟨hd₂, hb0⟩⟩
    refine Finset.mem_image.mpr ⟨(d₁, d₂), hpair, ?_⟩
    rw [← hmod, hdd]
  · -- ⊇: every divisor pair's product is a divisor of the product
    intro hr
    obtain ⟨q, hq, hqr⟩ := Finset.mem_image.mp hr
    obtain ⟨hd₁, hd₂⟩ := Finset.mem_product.mp hq
    obtain ⟨hd₁', hM1⟩ := Nat.mem_divisors.mp hd₁
    obtain ⟨hd₂', hM2⟩ := Nat.mem_divisors.mp hd₂
    have hdvd : q.1 * q.2 ∣ m₁ * m₂ := Nat.mul_dvd_mul hd₁' hd₂'
    rw [← hqr]
    exact uDset_mem_of_dvd hdvd (mul_ne_zero hM1 hM2)

/-- **The fold's CRT-pair form (the E-031 algebra).** The realized
`(3, 5)`-pairs at the composite layer are exactly the image of the
divisor-product under the paired residue map — the exact statement of the
census algebra `U15ALG mismatch = 0` (the pair windows ARE the fold, no
residue is generated outside it). -/
theorem crtPair_fold_image15 (m₁ m₂ : ℕ) (hcop : Nat.Coprime m₁ m₂) :
    ((uDset 15 (m₁ * m₂)).image crtPair) =
    ((Nat.divisors m₁ ×ˢ Nat.divisors m₂).image
      (fun q => ((q.1 * q.2) % 3, (q.1 * q.2) % 5))) := by
  -- the fold skeleton rewrites the left image's underlying set
  rw [uDset_fold_image 15 m₁ m₂ hcop]
  -- compose the two images into one map
  rw [Finset.image_image]
  refine Finset.image_congr ?_
  intro q _
  have h3 : ((q.1 * q.2) % 15) % 3 = (q.1 * q.2) % 3 :=
    Nat.mod_mod_of_dvd _ (by decide : 3 ∣ 15)
  have h5 : ((q.1 * q.2) % 15) % 5 = (q.1 * q.2) % 5 :=
    Nat.mod_mod_of_dvd _ (by decide : 5 ∣ 15)
  simp only [Function.comp_apply, crtPair]
  rw [h3, h5]

/-- **The fold's deficit corollary.** The composite layer's residues never
exceed the FULL divisor-product count
`∏ (e_q + 1)`): the CRT decode is injective on the bounded residues, and the
fold's pair form realizes the decode image exactly as the divisor-product's
pair image, whose card is bounded by the product's own count. -/
theorem uDset15_card_le_fold (m₁ m₂ : ℕ) (hcop : Nat.Coprime m₁ m₂) :
    (uDset 15 (m₁ * m₂)).card ≤
      (Nat.divisors m₁).card * (Nat.divisors m₂).card := by
  have hlt : ∀ r ∈ uDset 15 (m₁ * m₂), r < 15 := by
    intro r hr
    obtain ⟨d, _, _, hmod⟩ := uDset_mem_elim hr
    exact hmod ▸ Nat.mod_lt d (by omega)
  have hinj : Set.InjOn crtPair (uDset 15 (m₁ * m₂)) :=
    crtPair_injOn15.mono (fun r hr => Finset.mem_coe.mpr (Finset.mem_range.mpr (hlt r hr)))
  have hcard : ((uDset 15 (m₁ * m₂)).image crtPair).card =
      (uDset 15 (m₁ * m₂)).card := Finset.card_image_of_injOn hinj
  have hpair := crtPair_fold_image15 m₁ m₂ hcop
  have h3 : ((Nat.divisors m₁ ×ˢ Nat.divisors m₂).image
        (fun q => ((q.1 * q.2) % 3, (q.1 * q.2) % 5))).card ≤
      (Nat.divisors m₁ ×ˢ Nat.divisors m₂).card := Finset.card_image_le
  rw [Finset.card_product] at h3

  calc (uDset 15 (m₁ * m₂)).card
      = ((uDset 15 (m₁ * m₂)).image crtPair).card := hcard.symm
    _ = ((Nat.divisors m₁ ×ˢ Nat.divisors m₂).image
          (fun q => ((q.1 * q.2) % 3, (q.1 * q.2) % 5))).card :=
        congrArg Finset.card hpair
    _ ≤ (Nat.divisors m₁).card * (Nat.divisors m₂).card := h3

/-- **The fold's CRT-pair form, general (any composite layer).** For a
composite modulus `u₁ * u₂` of nonzero coprime factors, the realized
`(u₁, u₂)`-pairs of the divisor-residue set at the fold of coprime factors
are exactly the image of the divisor-product under the paired residue map —
the general form of `crtPair_fold_image15` (the census algebra's exactness
at every admissible layer). -/
theorem crtPair2_fold_image (u₁ u₂ m₁ m₂ : ℕ) (hcop : Nat.Coprime m₁ m₂) :
    ((uDset (u₁ * u₂) (m₁ * m₂)).image (crtPair2 u₁ u₂)) =
    ((Nat.divisors m₁ ×ˢ Nat.divisors m₂).image
      (fun q => ((q.1 * q.2) % u₁, (q.1 * q.2) % u₂))) := by
  rw [uDset_fold_image (u₁ * u₂) m₁ m₂ hcop]
  rw [Finset.image_image]
  refine Finset.image_congr ?_
  intro q _
  have h1 : ((q.1 * q.2) % (u₁ * u₂)) % u₁ = (q.1 * q.2) % u₁ :=
    Nat.mod_mod_of_dvd _ (Nat.dvd_mul_right u₁ u₂)
  have h2 : ((q.1 * q.2) % (u₁ * u₂)) % u₂ = (q.1 * q.2) % u₂ :=
    Nat.mod_mod_of_dvd _ (Nat.dvd_mul_left u₂ u₁)
  simp only [Function.comp_apply, crtPair2]
  rw [h1, h2]

/-- **The strengthened general fold deficit corollary.** The divisor-residue
set at **any** layer `u` never exceeds the folded factorization's
divisor-product count, with **no hypothesis on the u side**: the residue
map is an image of the divisor set, so its card is bounded by the divisor
count outright via `Finset.card_image_le`, and the exact equality
`Nat.Coprime.card_divisors_mul` splits that count over the coprime
factors. This is the Emily-brute-force strengthening's first step: the
remaining candidate drop is the `m`-coprimality (the divisor-count
inequality `τ(m₁ * m₂) ≤ τ(m₁) · τ(m₂)` for all factors), recorded
as the remaining staged strengthening. That drop has since landed
(E-082): `uDset_card_le_fold` at the end of this module proves the
same bound with no coprimality hypothesis and supersedes this primed
form, which stands as the record of the E-077 step. -/
theorem uDset_card_le_fold' (u m₁ m₂ : ℕ) (hcop : Nat.Coprime m₁ m₂) :
    (uDset u (m₁ * m₂)).card ≤
      (Nat.divisors m₁).card * (Nat.divisors m₂).card := by
  have h2 : (Nat.divisors (m₁ * m₂)).card =
      (Nat.divisors m₁).card * (Nat.divisors m₂).card :=
    hcop.card_divisors_mul
  calc (uDset u (m₁ * m₂)).card
      ≤ (Nat.divisors (m₁ * m₂)).card := Finset.card_image_le
    _ ≤ (Nat.divisors m₁).card * (Nat.divisors m₂).card := by rw [h2]

/-- **The mod-15 2-power-orbit closure (the fail-shape window-cell fact).**
A positive integer all of whose prime divisors lie in the mod-15
2-power orbit `{1, 2, 4, 8}` (the cyclic `⟨2⟩ ⊂ (ZMod 15)×`) is itself in
that orbit: the divisor-status induction, with the 4 × 4 product cases
closing (the orbit is closed under multiplication mod 15). This is the
exact cell set of the E-029 fail-shape census (`D`-sets inside
`{1, 2, 4, 8}`). -/
theorem prod_in_clo4_mod15 (T : ℕ) (hT0 : 0 < T)
    (hall : ∀ q : ℕ, q.Prime → q ∣ T →
      (q % 15 = 1 ∨ q % 15 = 2 ∨ q % 15 = 4 ∨ q % 15 = 8)) :
    T % 15 = 1 ∨ T % 15 = 2 ∨ T % 15 = 4 ∨ T % 15 = 8 := by
  have key : ∀ t : ℕ, t ≤ T → 0 < t →
      (∀ q : ℕ, q.Prime → q ∣ t →
        (q % 15 = 1 ∨ q % 15 = 2 ∨ q % 15 = 4 ∨ q % 15 = 8)) →
      t % 15 = 1 ∨ t % 15 = 2 ∨ t % 15 = 4 ∨ t % 15 = 8 := by
    intro t
    induction t using Nat.strongRecOn with | ind t ih
    · intro _hle ht0 hall'
      by_cases h1 : t = 1
      · subst h1; exact Or.inl rfl
      · have htgt1 : 1 < t := by omega
        by_cases hpr : Nat.Prime t
        · exact hall' t hpr (dvd_refl t)
        · obtain ⟨q, hqp, hqt⟩ := Nat.exists_prime_and_dvd (by omega)
          have hqne : q ≠ t := by rintro rfl; exact hpr hqp
          have hlq : q ≤ t := Nat.le_of_dvd ht0 hqt
          have htdq : t / q ∣ t := Nat.div_dvd_of_dvd hqt
          have hlt : t / q < t := Nat.div_lt_self ht0 hqp.one_lt
          have hlqT : t / q ≤ T := Nat.le_trans (Nat.le_of_dvd ht0 htdq) _hle
          have htq0 : 0 < t / q := Nat.div_pos hlq (by linarith [hqp.one_lt])
          have hall2 : ∀ r : ℕ, r.Prime → r ∣ t / q →
              (r % 15 = 1 ∨ r % 15 = 2 ∨ r % 15 = 4 ∨ r % 15 = 8) :=
            fun r hr hrd => hall' r hr (hrd.trans htdq)
          have hrec := ih (t / q) hlt hlqT htq0 hall2
          have hqres := hall' q hqp hqt
          have hdiv : t = (t / q) * q := (Nat.div_mul_cancel hqt).symm
          rw [hdiv]
          rcases hrec with e | e | e | e
          · rcases hqres with k | k | k | k
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
          · rcases hqres with k | k | k | k
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
          · rcases hqres with k | k | k | k
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
          · rcases hqres with k | k | k | k
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
            · rw [Nat.mul_mod, e, k]; norm_num
  exact key T (Nat.le_refl T) hT0 hall

/-- The τ-inequality pointwise step per prime:
`(a + b + 1) ≤ (a + 1) * (b + 1)` for naturals (the additive exponent
split is dominated by the multiplicative count product at every prime). -/
theorem count_add_le_count_mul (a b : ℕ) : a + b + 1 ≤ (a + 1) * (b + 1) := by
  have hx : (a + 1) * (b + 1) = a * b + a + b + 1 := by ring
  omega

/-- The missing-side unit (the left instance): the prime `x` from the
union but outside `m₁.primeFactors` satisfies
`m₁.factorization x + 1 = 1`. -/
private lemma off_unit_left {m₁ m₂ : ℕ} (hm1 : m₁ ≠ 0)
    {x : ℕ}
    (hx : x ∈ (m₁.primeFactors ∪ m₂.primeFactors))
    (hx1 : x ∉ m₁.primeFactors) : m₁.factorization x + 1 = 1 := by
  rcases Finset.mem_union.mp hx with hm1' | hm2'
  · exact absurd hm1' hx1
  · have hxp : Nat.Prime x := (Nat.mem_primeFactors.mp hm2').left
    have hnd : ¬(x ∣ m₁) := fun hd =>
      absurd (hxp.mem_primeFactors hd hm1) hx1
    have h0 : m₁.factorization x = 0 :=
      Nat.factorization_eq_zero_iff m₁ x |>.mpr (Or.inr (Or.inl hnd))
    omega

/-- The missing-side unit (the right instance): the prime `x` from the
union but outside `m₂.primeFactors` satisfies
`m₂.factorization x + 1 = 1`. -/
private lemma off_unit_right {m₁ m₂ : ℕ} (hm2 : m₂ ≠ 0)
    {x : ℕ}
    (hx : x ∈ (m₁.primeFactors ∪ m₂.primeFactors))
    (hx2 : x ∉ m₂.primeFactors) : m₂.factorization x + 1 = 1 := by
  rcases Finset.mem_union.mp hx with hm1' | hm2'
  · have hxp : Nat.Prime x := (Nat.mem_primeFactors.mp hm1').left
    have hnd : ¬(x ∣ m₂) := fun hd =>
      absurd (hxp.mem_primeFactors hd hm2) hx2
    have h0 : m₂.factorization x = 0 :=
      Nat.factorization_eq_zero_iff m₂ x |>.mpr (Or.inr (Or.inl hnd))
    omega
  · exact absurd hm2' hx2

/-- **The tau-inequality (`τ(m₁ * m₂) ≤ τ(m₁) * τ(m₂)` for all factors).**
Every factor's divisor count is the `(e + 1)`-product over its prime
factors (`Nat.card_divisors`), the product's factor set splits into the
union (`Nat.primeFactors_mul`), and per prime the exponent sum is
dominated by the `count_add_le_count_mul` product; the two subset
extension lemmas (`Finset.prod_subset`) fill in the primes missing from
one side's factor set at exponent `0` (the count `+ 1 = 1`, no
contribution). -/
theorem card_divisors_mul_le (m₁ m₂ : ℕ) :
    (Nat.divisors (m₁ * m₂)).card ≤
      (Nat.divisors m₁).card * (Nat.divisors m₂).card := by
  by_cases h1 : m₁ = 0
  · subst h1
    rw [zero_mul, Nat.divisors_zero, Finset.card_empty]
    exact Nat.zero_le _
  by_cases h2 : m₂ = 0
  · subst h2
    rw [mul_zero, Nat.divisors_zero, Finset.card_empty]
    exact Nat.zero_le _
  have hm1 : m₁ ≠ 0 := h1
  have hm2 : m₂ ≠ 0 := h2
  have hprod0 : m₁ * m₂ ≠ 0 := mul_ne_zero hm1 hm2
  have hcard1 : (Nat.divisors m₁).card =
      m₁.primeFactors.prod (m₁.factorization · + 1) := Nat.card_divisors hm1
  have hcard2 : (Nat.divisors m₂).card =
      m₂.primeFactors.prod (m₂.factorization · + 1) := Nat.card_divisors hm2
  have hcardP : (Nat.divisors (m₁ * m₂)).card =
      (m₁ * m₂).primeFactors.prod ((m₁ * m₂).factorization · + 1) :=
    Nat.card_divisors hprod0
  have hupf : (m₁ * m₂).primeFactors = m₁.primeFactors ∪ m₂.primeFactors :=
    Nat.primeFactors_mul hm1 hm2
  have hpw : (m₁.primeFactors ∪ m₂.primeFactors).prod
      ((m₁ * m₂).factorization · + 1) ≤
      (m₁.primeFactors ∪ m₂.primeFactors).prod (m₁.factorization · + 1) *
      (m₁.primeFactors ∪ m₂.primeFactors).prod (m₂.factorization · + 1) := by
    refine le_trans (Finset.prod_le_prod' (f := fun q => (m₁ * m₂).factorization q + 1)
      (g := fun q => (m₁.factorization q + 1) * (m₂.factorization q + 1))
      (fun q hq => ?_)) ?_
    · have h2 : (m₁.factorization + m₂.factorization) q =
          m₁.factorization q + m₂.factorization q :=
        Finsupp.add_apply m₁.factorization m₂.factorization q
      have h1 : (m₁ * m₂).factorization q = (m₁.factorization + m₂.factorization) q :=
        congrArg (fun f : ℕ →₀ ℕ => f q) (Nat.factorization_mul hm1 hm2)
      show (m₁ * m₂).factorization q + 1 ≤
        (m₁.factorization q + 1) * (m₂.factorization q + 1)
      rw [h1, h2]
      exact count_add_le_count_mul _ _
    rw [Finset.prod_mul_distrib]
  have hsplit : (m₁.primeFactors ∪ m₂.primeFactors).prod (m₁.factorization · + 1) *
      (m₁.primeFactors ∪ m₂.primeFactors).prod (m₂.factorization · + 1) ≤
      (Nat.divisors m₁).card * (Nat.divisors m₂).card := by
    refine Nat.mul_le_mul ?_ ?_
    · exact ((Finset.prod_subset (s₁ := m₁.primeFactors)
        (s₂ := m₁.primeFactors ∪ m₂.primeFactors)
        (f := fun x => m₁.factorization x + 1) Finset.subset_union_left
        (fun x hx hx1 => off_unit_left hm1 hx hx1)).symm.trans hcard1.symm).le
    · exact ((Finset.prod_subset (s₁ := m₂.primeFactors)
        (s₂ := m₁.primeFactors ∪ m₂.primeFactors)
        (f := fun x => m₂.factorization x + 1) Finset.subset_union_right
        (fun x hx hx2 => off_unit_right hm2 hx hx2)).symm.trans hcard2.symm).le
  rw [hcardP, hupf]
  exact le_trans hpw hsplit

/-- **The fold deficit corollary, the final form (the m-coprimality
dropped, E-082).** At any layer `u`, the divisor-residue image of the
folded factorization never exceeds the factored divisor counts, with no
condition on the factors: the image is a set of divisors of `m₁ * m₂`
(the `card_image_le` step, no coprimality), and the general tau-inequality
`card_divisors_mul_le` bounds the divisor count of the product. -/
theorem uDset_card_le_fold (u m₁ m₂ : ℕ) :
    (uDset u (m₁ * m₂)).card ≤
      (Nat.divisors m₁).card * (Nat.divisors m₂).card :=
  le_trans (Finset.card_image_le : (uDset u (m₁ * m₂)).card
      ≤ (Nat.divisors (m₁ * m₂)).card)
    (card_divisors_mul_le m₁ m₂)

/-- **The orbit-window cell model, forward containment (E-083).** Every
realized residue at the composite layer decodes from its own `(3, 5)`-pair
inside the layer sets: the divisor-realized residues sit in the
`(mask3, mask5)` window rectangle's decode-union, for **all** `M` (the
unconditional half of the cell model — the candidate reverse half is NOT
this, see `crt_union15_rect_ne_uDset15`). -/
theorem uDset15_sub_crt_union (M : ℕ) :
    uDset 15 M ⊆
      (Finset.range 15).filter (fun r => crtPair r ∈ uDset 3 M ×ˢ uDset 5 M) := by
  intro r hr
  obtain ⟨d, hdvd, hM0, hmod⟩ := uDset_mem_elim hr
  have hlt : r < 15 := hmod ▸ Nat.mod_lt d (by omega)
  refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, ?_⟩
  show (r % 3, r % 5) ∈ uDset 3 M ×ˢ uDset 5 M
  refine Finset.mem_product.mpr ⟨?_, ?_⟩
  · have h3 : (d % 15) % 3 = d % 3 := Nat.mod_mod_of_dvd d (by decide : 3 ∣ 15)
    rw [← hmod, h3]
    exact uDset_mem_of_dvd hdvd hM0
  · have h5 : (d % 15) % 5 = d % 5 := Nat.mod_mod_of_dvd d (by decide : 5 ∣ 15)
    rw [← hmod, h5]
    exact uDset_mem_of_dvd hdvd hM0

/-- **The precise obstacle for the naive reverse containment (E-083).** At
`M = 2` the layer-set rectangle's decode-union strictly exceeds the realized
set: the `(1, 2)`-pair (e.g. from the divisors `1 mod 3` and `2 mod 5`) is
CRT-consistent and decodes to the residue `7`, but `7` is not the residue of
any divisor of `2`. The committed census rows measure this gap on the
`(H24)` domain (`U15CRT`/`U15CRTDEF`: every deficit-positive record at
`r15 = 4` carries deficit `4`, every deficit-positive record at
`r15 = 13` carries deficit `1`, at the `[10^7, 10^9)` sweep cohort) — the
per-cell constants are census data; computation never closes the universal
claim. The honest cell model is the FOLD form below, not the rectangle. -/
theorem crt_union15_rect_ne_uDset15 :
    (Finset.range 15).filter (fun r => crtPair r ∈ uDset 3 2 ×ˢ uDset 5 2) ≠
      uDset 15 2 := by
  have h7 : 7 ∈ (Finset.range 15).filter (fun r => crtPair r ∈ uDset 3 2 ×ˢ uDset 5 2) := by
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), ?_⟩
    show (7 % 3, 7 % 5) ∈ uDset 3 2 ×ˢ uDset 5 2
    have e1 : 7 % 3 = 1 := by norm_num
    have e2 : 7 % 5 = 2 := by norm_num
    rw [e1, e2]
    refine Finset.mem_product.mpr ⟨?_, ?_⟩
    · exact uDset_mem_of_dvd (Nat.one_dvd 2) (by decide)
    · exact uDset_mem_of_dvd (dvd_refl 2) (by decide)
  have h7n : 7 ∉ uDset 15 2 := by
    intro hmem
    obtain ⟨d, hdvd, _, hmod⟩ := uDset_mem_elim hmem
    have hd2 : d ≤ 2 := Nat.le_of_dvd (by decide) hdvd
    have hlt : d < 15 := by omega
    rw [Nat.mod_eq_of_lt hlt] at hmod
    omega
  intro h
  rw [h] at h7
  exact h7n h7

/-- **The orbit-window cell model in its census-constrained form (E-083,
the fold-window union).** The divisor-residue set at the composite layer is
EXACTLY the union of the CRT-decoded fold-window pairs: for the coprime
factorization `m₁ * m₂`, a residue `r < 15` is realized iff its `(3, 5)`-pair
is generated by a fold cell `(d₁, d₂)` with `d₁ ∣ m₁`, `d₂ ∣ m₂`. This is
the residue-level form of the landed pair-window algebra
(`crtPair_fold_image15`): the pair windows are the fold's divisor-split
cells, and the decode map (`crtPair`, injective on the bounded residues)
reproduces `uDset 15` from them exactly — the per-record content of the
U15ALG census (`mismatch = 0`), without any extra hypothesis on the record
beyond the coprime fold. -/
theorem uDset15_eq_crt_fold_union (m₁ m₂ : ℕ) (hcop : Nat.Coprime m₁ m₂) :
    uDset 15 (m₁ * m₂) =
      (Finset.range 15).filter (fun r =>
        crtPair r ∈ (Nat.divisors m₁ ×ˢ Nat.divisors m₂).image
          (fun q => ((q.1 * q.2) % 3, (q.1 * q.2) % 5))) := by
  have hpair := crtPair_fold_image15 m₁ m₂ hcop
  apply Finset.ext
  intro r
  constructor
  · intro hr
    obtain ⟨d, _, _, hmod⟩ := uDset_mem_elim hr
    have hlt : r < 15 := hmod ▸ Nat.mod_lt d (by omega)
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt, ?_⟩
    rw [← hpair]
    exact Finset.mem_image.mpr ⟨r, hr, rfl⟩
  · intro hr
    obtain ⟨hrange, hmem⟩ := Finset.mem_filter.mp hr
    rw [← hpair] at hmem
    obtain ⟨r₀, hr₀, hpr⟩ := Finset.mem_image.mp hmem
    obtain ⟨d₀, _, _, hmod₀⟩ := uDset_mem_elim hr₀
    have hlt₀ : r₀ < 15 := hmod₀ ▸ Nat.mod_lt d₀ (by omega)
    have hreq : r₀ = r := crtPair_injOn15
      (Finset.mem_coe.mpr (Finset.mem_range.mpr hlt₀))
      (Finset.mem_coe.mpr hrange) hpr
    rw [← hreq]
    exact hr₀

/-- **The `(H24)` M-domain glue (E-083).** For `4·x = p + 15` with `p` prime
above `5`, `p` is coprime to `x`: any common divisor is `p` itself (prime),
which would divide `4·x = p + 15` and hence `15`, forcing `p = 3` or
`p = 5` against `p > 5`. This supplies the coprime fold hypothesis of
`uDset15_eq_crt_fold_union` on the census M-domain `M = p · x`. -/
theorem u15_coprime_m (p x : ℕ) (hnp : Nat.Prime p) (hgt : 5 < p)
    (hx : 4 * x = p + 15) : Nat.Coprime p x := by
  refine (hnp.coprime_iff_not_dvd).mpr ?_
  intro hd
  have hp4 : p ∣ 4 * x := hd.mul_left 4
  rw [hx] at hp4
  have hmz : (p + 15) % p = 0 := Nat.mod_eq_zero_of_dvd hp4
  rw [Nat.add_mod_left] at hmz
  have h15 : p ∣ 15 := Nat.dvd_of_mod_eq_zero hmz
  rw [show (15 : ℕ) = 3 * 5 from rfl] at h15
  rcases (hnp.dvd_mul).mp h15 with h | h
  · rcases Nat.prime_three.eq_one_or_self_of_dvd p h with e | e
    · omega
    · omega
  · rcases Nat.prime_five.eq_one_or_self_of_dvd p h with e | e
    · omega
    · omega

/-- **The census-constrained instantiation (E-083).** The orbit-window
equality on the `(H24)` M-domain: `M = p · x` with `4·x = p + 15`, `p` prime
above `5` — the admissible-record hypothesis set of the `u = 15` census
(`inad = 0`), under which the coprime fold is `p` (the `p`-window, exponent
`1`) against `x` (the `x′`-windows), exactly the engine's window fold. -/
theorem uDset15_eq_crt_fold_union_census (p x : ℕ) (hnp : Nat.Prime p) (hgt : 5 < p)
    (hx : 4 * x = p + 15) :
    uDset 15 (p * x) =
      (Finset.range 15).filter (fun r =>
        crtPair r ∈ (Nat.divisors p ×ˢ Nat.divisors x).image
          (fun q => ((q.1 * q.2) % 3, (q.1 * q.2) % 5))) :=
  uDset15_eq_crt_fold_union p x (u15_coprime_m p x hnp hgt hx)

/-- **The positive floor of the deficit bound (the >= side, piece 2).**
The divisor-residue set is never empty: `1 ∣ M` realizes the residue
`1 % u`, so `(uDset u M).card ≥ 1` for `M ≠ 0`. This is the only
divisor-count-independent floor — the `no_uniform_uDset_pigeon` record
below shows why no `τ(M)/K`-form holds with a uniform constant. -/
theorem uDset_card_pos (u M : ℕ) (hM : M ≠ 0) : 0 < (uDset u M).card :=
  Finset.card_pos.mpr ⟨1 % u, uDset_mem_of_dvd (Nat.one_dvd M) hM⟩

/-- **Monotonicity along the divisor lattice.** Divisors of `m₁` are
divisors of `m₁ * m₂` (`m₂ ≠ 0`), so the residue image only grows:
`(uDset u m₁).card ≤ (uDset u (m₁ * m₂)).card`. Composed with the landed
deficit corollary `uDset_card_le_fold` this sandwiches
`(uDset u (m₁ * m₂)).card` between `(uDset u m₁).card` and
`(Nat.divisors m₁).card * (Nat.divisors m₂).card`. -/
theorem uDset_card_mono_dvd (u m₁ m₂ : ℕ) (h₂ : m₂ ≠ 0) :
    (uDset u m₁).card ≤ (uDset u (m₁ * m₂)).card := by
  by_cases h1 : m₁ = 0
  · subst h1; simp [uDset, Nat.divisors_zero]
  · exact Finset.card_le_card (Finset.image_subset_image
      (Nat.divisors_subset_of_dvd (mul_ne_zero h1 h₂) (Nat.dvd_mul_right m₁ m₂)))

/-- The fiber-count identity behind the pigeonhole (the private support
lemma feeding `uDset_pigeon_residue_fiber`): the divisor count partitions
over the realized residues, each divisor landing in exactly one
`mod u` fiber over its own residue. -/
private lemma card_eq_sum_uDset_fibers (M u : ℕ) :
    (Nat.divisors M).card =
      ∑ r ∈ uDset u M, ((Nat.divisors M).filter (fun d => d % u = r)).card :=
  Finset.card_eq_sum_card_image (fun d : ℕ => d % u) (Nat.divisors M)

/-- **The conditional pigeonhole (the M/u-restricted form of the >= side).**
If every `mod u` residue class contains at most `K` divisors of `M` —
the per-residue-class divisor-count bound — then
`(Nat.divisors M).card ≤ K * (uDset u M).card`, i.e.
`(uDset u M).card ≥ (Nat.divisors M).card / K`. The antecedent cannot be
dropped: the residue-class fibers of the divisor set are unbounded over
`M` (the odd prime-power class concentrates every divisor into one
residue — see `no_uniform_uDset_pigeon`), so only this conditional form,
or restricted subclasses of `M`, is available. -/
theorem uDset_pigeon_residue_fiber (M u K : ℕ)
    (hbound : ∀ r ∈ uDset u M,
      ((Nat.divisors M).filter (fun d => d % u = r)).card ≤ K) :
    (Nat.divisors M).card ≤ K * (uDset u M).card := by
  rw [card_eq_sum_uDset_fibers]
  calc ∑ r ∈ uDset u M, ((Nat.divisors M).filter (fun d => d % u = r)).card
      ≤ ∑ r ∈ uDset u M, K := Finset.sum_le_sum hbound
    _ = K * (uDset u M).card := by
      rw [Finset.sum_const]
      show (uDset u M).card * K = K * (uDset u M).card
      exact Nat.mul_comm _ _

/-- **The prime-power divisor count** `|Nat.divisors (p ^ k)| = k + 1`
(the `(e + 1)`-product of `Nat.card_divisors` collapsed to one prime:
the factor set is the singleton `{p}` (`Nat.primeFactors_prime_pow`) and
the `p`-exponent of `p ^ k` is `k` (`Nat.factorization_pow_self`), so the
`(e + 1)`-product reads `k + 1`). This is the divisor-count half of the
uniform-constant witness. -/
theorem card_divisors_prime_pow (p : ℕ) (hp : p.Prime) (k : ℕ) :
    (Nat.divisors (p ^ k)).card = k + 1 := by
  by_cases hk0 : k = 0
  · subst hk0
    rw [Nat.pow_zero, Nat.divisors_one, Finset.card_singleton]
  · have hpk0 : p ^ k ≠ 0 := pow_ne_zero _ (hp.ne_zero)
    have hcard := Nat.card_divisors hpk0
    rw [Nat.primeFactors_prime_pow hk0 hp, Finset.prod_singleton,
      Nat.factorization_pow_self hp] at hcard
    exact hcard

/-- The odd-modulus residue collapse (the private support lemma feeding
`uDset_two_three_pow_card`): at `u = 2`, every divisor of an odd `M`
reduces into the single residue `1`, so `uDset 2 M = {1}`. -/
private lemma uDset_two_odd_eq_one {M : ℕ} (hM : M ≠ 0) (hodd : Odd M) :
    uDset 2 M = {1} := by
  apply Finset.ext
  intro r
  constructor
  · intro hr
    obtain ⟨d, hdvd, hM0, hmod⟩ := uDset_mem_elim hr
    refine Finset.mem_singleton.mpr ?_
    rw [← hmod]
    rcases Nat.mod_two_eq_zero_or_one d with h0 | h1
    · exfalso
      obtain ⟨k, hk⟩ := hodd
      have h2d : 2 ∣ d := Nat.dvd_of_mod_eq_zero h0
      have h2M : 2 ∣ M := h2d.trans hdvd
      have hm0 : M % 2 = 0 := Nat.mod_eq_zero_of_dvd h2M
      omega
    · exact h1
  · intro hr
    rw [Finset.mem_singleton] at hr
    subst hr
    exact uDset_mem_of_dvd (Nat.one_dvd M) hM

/-- **The uniform-constant witness.** At the layer `u = 2` the odd
prime-powers realize exactly one residue: every divisor of `3 ^ k` is
odd (`uDset_two_odd_eq_one`), so `(uDset 2 (3 ^ k)).card = 1` for every
`k`, while `card_divisors_prime_pow` gives the divisor count `k + 1`.
The residue-realization ratio collapses to `1 / (k + 1)`. -/
theorem uDset_two_three_pow_card (k : ℕ) : (uDset 2 (3 ^ k)).card = 1 := by
  rw [uDset_two_odd_eq_one
      (pow_ne_zero _ (show (3 : ℕ) ≠ 0 by decide)) (Odd.pow (by decide : Odd 3)),
    Finset.card_singleton]

/-- **No uniform pigeonhole constant (the honest negative characterization
of the >= side; the quantifier corrected per the v1.25 review).** The
sought form `(uDset u M).card ≥ (Nat.divisors M).card / K` with a
universal natural constant `K` is FALSE already at the fixed layer
`u = 2`: **every** constant `K` is refuted by the witness family — at
`M = 3^(K+1)` the divisor count is `K + 2` (`card_divisors_prime_pow`)
while `uDset 2 (3^(K+1))` realizes exactly one residue
(`uDset_two_three_pow_card`), so `τ(M) ≤ K * (uDset 2 M).card` fails for
each `K`. (The earlier E-084 statement `¬ ∀ K M, …` refuted only the
single instance `K = 1` — a quantifier-scope slip caught in the v1.25
review; this statement is the correct one.) Hence the constant-`K`
lower bound exists only in the conditional form
`uDset_pigeon_residue_fiber` (the per-residue-class divisor-count
bound), never as a universal constant. The negative branch of the
research question, closed for the record; independent of the
Erdős–Straus conjecture. -/
theorem no_uniform_uDset_pigeon :
    ∀ (K : ℕ), ¬ ∀ (M : ℕ), (Nat.divisors M).card ≤ K * (uDset 2 M).card := by
  intro K h
  have hw : (Nat.divisors (3 ^ (K + 1))).card ≤
      K * (uDset 2 (3 ^ (K + 1))).card := h (3 ^ (K + 1))
  rw [card_divisors_prime_pow 3 (by decide) (K + 1), uDset_two_three_pow_card,
    Nat.mul_one] at hw
  omega

end ResidualPrimes


