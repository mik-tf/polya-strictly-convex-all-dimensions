import PolyaSTBS.VaalerN2
import PolyaSTBS.PushnitskiSTBS

/-!
# PolyaSTBS.AssemblyAllDim

Certified **non-effective, all-dimension (`d >= 2`)** conditional algebraic
assembly of **Theorem A** (`paper.md`):

  For every `d >= 2`, from the five classical scattering and Vaaler `N = 2`
  inputs (Links 1-5) with purely asymptotic `o(k^{d-1})` remainders (no rate
  and no effective constant), we deduce:
  1. `theorem_A_all_dim_one_sided_weyl`:
       `∀ ε > 0, ∃ K > 0, ∀ k ≥ K, N_D(k) ≤ W_d(k) - (1/3) B_d(k) + ε * k^{d-1}`.
  2. `theorem_A_all_dim_strict_polya`:
       `∃ K_0 > 0, ∀ k ≥ K_0, N_D(k) < W_d(k)`.

Scope statement: this module is a certified **conditional algebraic assembly**
proved with `0 sorry` and standard Lean 4 axioms only (`propext`,
`Classical.choice`, `Quot.sound`) over any `OrderedField R`. The five analytic
hypotheses in `AllDimTheoremAInputs` (inside-outside duality, Vaaler `N = 2`
summation, classical two-term scattering-phase asymptotics, and classical
scattering-matrix trace asymptotics for `p = 1, 2`) are UNFORMALIZED analytic
hypotheses proved outside Lean in `paper.md`.
No effective `K_0`, no remainder rate better than `o(k^{d-1})`, and no
all-`k` Polya inequality are claimed or assumed here.
-/

namespace PolyaSTBS

section AllDimTheoremA

variable {R : Type} [OrderedField R]

/-- Symmetric bound `|x| ≤ b` expressed without absolute value. -/
def absLe (x b : R) : Prop := -b ≤ x ∧ x ≤ b

/-- Absolute value in an `OrderedField R`, defined via `maxF`. -/
noncomputable def absVal (x : R) : R := maxF x (-x)

theorem absVal_nonneg (x : R) : (0 : R) ≤ absVal x := by
  rcases OrderedField.le_total 0 x with hx | hx
  · exact OrderedField.le_trans hx (le_maxF_left x (-x))
  · exact OrderedField.le_trans (neg_nonneg_of_nonpos hx) (le_maxF_right x (-x))

theorem le_absVal (x : R) : x ≤ absVal x := le_maxF_left x (-x)

theorem neg_le_absVal (x : R) : -x ≤ absVal x := le_maxF_right x (-x)

theorem neg_mul_le_absVal_mul {c x b : R} (hb : (0 : R) ≤ b) (hx : absLe x b) :
    -(c * x) ≤ absVal c * b := by
  rcases OrderedField.le_total 0 c with hc | hc
  · have h1 : c * (-b) ≤ c * x := mul_le_mul_of_nonneg_left hx.1 hc
    rw [mul_neg] at h1
    have h2 : -(c * x) ≤ c * b := by
      have h := neg_le_neg h1
      rwa [neg_neg] at h
    exact OrderedField.le_trans h2 (mul_le_mul_of_nonneg_right (le_absVal c) hb)
  · have hnc : (0 : R) ≤ -c := neg_nonneg_of_nonpos hc
    have h1 : (-c) * x ≤ (-c) * b := mul_le_mul_of_nonneg_left hx.2 hnc
    rw [neg_mul] at h1
    exact OrderedField.le_trans h1 (mul_le_mul_of_nonneg_right (neg_le_absVal c) hb)

/-- Standard `ε`-`K` definition of `E(k) = o(k^m)` as `k → ∞`. -/
def IsLittleO (m : Nat) (E : R → R) : Prop :=
  ∀ eps : R, (0 : R) < eps → ∃ K : R, (0 : R) < K ∧ ∀ k : R, K ≤ k → absLe (E k) (eps * powF k m)

/-- Bundled UNFORMALIZED analytic hypotheses of Theorem A in any
    dimension `d ≥ 2`. Every analytic remainder is purely `o(k^{d-1})` with
    no quantitative rate and no effective constant. -/
structure AllDimTheoremAInputs (R : Type) [OrderedField R] where
  dim : Nat
  hdim : 2 ≤ dim
  c_W : R
  c_B : R
  hc_W_pos : (0 : R) < c_W
  hc_B_pos : (0 : R) < c_B
  b1 : R
  b2 : R
  N_D : R → R
  s_ext : R → R
  reT1 : R → R
  reT2 : R → R
  imT1 : R → R
  imT2 : R → R
  /-- Links 1 & 2 (Corollary 1): Pushnitski duality + Vaaler `N = 2` upper bound. -/
  stbs_n2_bound : ∀ k : R, (0 : R) < k →
    N_D k ≤ s_ext k - (vaalerA1 * reT1 k + vaalerA2 * reT2 k + b1 * imT1 k + b2 * imT2 k)
  /-- Link 3 (Theorem 3): `s_ext(k) = W_d(k) + B_d(k) + o(k^{d-1})`. -/
  phase_asymptotic : IsLittleO (dim - 1)
    (fun k => s_ext k - (c_W * powF k dim + c_B * powF k (dim - 1)))
  /-- Links 4 & 5 (Lemma 3, `p = 1`, real part): `Re Tr(I - S) = 4 B_d + o(k^{d-1})`. -/
  reT1_asymptotic : IsLittleO (dim - 1)
    (fun k => reT1 k - ofNatF 4 * (c_B * powF k (dim - 1)))
  /-- Links 4 & 5 (Lemma 3, `p = 2`, real part): `Re Tr(I - S^2) = 4 B_d + o(k^{d-1})`. -/
  reT2_asymptotic : IsLittleO (dim - 1)
    (fun k => reT2 k - ofNatF 4 * (c_B * powF k (dim - 1)))
  /-- Links 4 & 5 (Lemma 3, `p = 1`, imaginary part): `Im Tr(S - I) = o(k^{d-1})`. -/
  imT1_asymptotic : IsLittleO (dim - 1) imT1
  /-- Links 4 & 5 (Lemma 3, `p = 2`, imaginary part): `Im Tr(S^2 - I) = o(k^{d-1})`. -/
  imT2_asymptotic : IsLittleO (dim - 1) imT2

/-- Weyl volume term `W_d(k) = c_W * k^d`. -/
def W_d (inp : AllDimTheoremAInputs R) (k : R) : R :=
  inp.c_W * powF k inp.dim

/-- Weyl boundary term `B_d(k) = c_B * k^{d-1}`. -/
def B_d (inp : AllDimTheoremAInputs R) (k : R) : R :=
  inp.c_B * powF k (inp.dim - 1)

/-- **Theorem A (Part 1: Conditional assembly of the All-Dimension One-Sided Two-Term Weyl Upper Bound):**
    From the five `o(k^{d-1})` analytic inputs in `AllDimTheoremAInputs`, for every
    `ε > 0` there exists `K > 0` such that for all `k ≥ K`,
      `N_D(k) ≤ W_d(k) - (1/3) B_d(k) + ε * k^{d-1}`. -/
theorem theorem_A_all_dim_one_sided_weyl (inp : AllDimTheoremAInputs R) :
    ∀ eps : R, (0 : R) < eps →
      ∃ K : R, (0 : R) < K ∧ ∀ k : R, K ≤ k →
        inp.N_D k ≤ W_d inp k - (1 / ofNatF 3) * B_d inp k + eps * powF k (inp.dim - 1) := by
  intro eps heps
  let M : R := (1 : R) + absVal vaalerA1 + absVal vaalerA2 + absVal inp.b1 + absVal inp.b2
  have hM_pos : (0 : R) < M := by
    have h1 : (0 : R) < (1 : R) + absVal vaalerA1 :=
      add_pos_of_pos_of_nonneg zero_lt_one (absVal_nonneg _)
    have h2 : (0 : R) < (1 : R) + absVal vaalerA1 + absVal vaalerA2 :=
      add_pos_of_pos_of_nonneg h1 (absVal_nonneg _)
    have h3 : (0 : R) < (1 : R) + absVal vaalerA1 + absVal vaalerA2 + absVal inp.b1 :=
      add_pos_of_pos_of_nonneg h2 (absVal_nonneg _)
    exact add_pos_of_pos_of_nonneg h3 (absVal_nonneg _)
  let delta : R := eps / M
  have hdelta_pos : (0 : R) < delta := div_pos heps hM_pos
  obtain ⟨K1, hK1_pos, h1⟩ := inp.phase_asymptotic delta hdelta_pos
  obtain ⟨K2, _, h2⟩ := inp.reT1_asymptotic delta hdelta_pos
  obtain ⟨K3, _, h3⟩ := inp.reT2_asymptotic delta hdelta_pos
  obtain ⟨K4, _, h4⟩ := inp.imT1_asymptotic delta hdelta_pos
  obtain ⟨K5, _, h5⟩ := inp.imT2_asymptotic delta hdelta_pos
  let K : R := maxF K1 (maxF K2 (maxF K3 (maxF K4 K5)))
  have hK_pos : (0 : R) < K := lt_of_lt_of_le hK1_pos (le_maxF_left _ _)
  refine ⟨K, hK_pos, ?_⟩
  intro k hk
  have hk_pos : (0 : R) < k := lt_of_lt_of_le hK_pos hk
  have hk1 : K1 ≤ k := OrderedField.le_trans (le_maxF_left _ _) hk
  have hk2345 : maxF K2 (maxF K3 (maxF K4 K5)) ≤ k :=
    OrderedField.le_trans (le_maxF_right _ _) hk
  have hk2 : K2 ≤ k := OrderedField.le_trans (le_maxF_left _ _) hk2345
  have hk345 : maxF K3 (maxF K4 K5) ≤ k :=
    OrderedField.le_trans (le_maxF_right _ _) hk2345
  have hk3 : K3 ≤ k := OrderedField.le_trans (le_maxF_left _ _) hk345
  have hk45 : maxF K4 K5 ≤ k :=
    OrderedField.le_trans (le_maxF_right _ _) hk345
  have hk4 : K4 ≤ k := OrderedField.le_trans (le_maxF_left _ _) hk45
  have hk5 : K5 ≤ k := OrderedField.le_trans (le_maxF_right _ _) hk45
  let E_ph : R := inp.s_ext k - (W_d inp k + B_d inp k)
  let E_r1 : R := inp.reT1 k - ofNatF 4 * B_d inp k
  let E_r2 : R := inp.reT2 k - ofNatF 4 * B_d inp k
  let E_i1 : R := inp.imT1 k
  let E_i2 : R := inp.imT2 k
  let km : R := powF k (inp.dim - 1)
  have hkm_nn : (0 : R) ≤ km := powF_nonneg (le_of_lt hk_pos) (inp.dim - 1)
  have hd_km_nn : (0 : R) ≤ delta * km := OrderedField.mul_nonneg (le_of_lt hdelta_pos) hkm_nn
  have hs_eq : inp.s_ext k = W_d inp k + B_d inp k + E_ph := by
    change inp.s_ext k = W_d inp k + B_d inp k + (inp.s_ext k - (W_d inp k + B_d inp k))
    rw [OrderedField.add_comm (W_d inp k + B_d inp k), sub_add_cancel]
  have hr1_eq : inp.reT1 k = ofNatF 4 * B_d inp k + E_r1 := by
    change inp.reT1 k = ofNatF 4 * B_d inp k + (inp.reT1 k - ofNatF 4 * B_d inp k)
    rw [OrderedField.add_comm (ofNatF 4 * B_d inp k), sub_add_cancel]
  have hr2_eq : inp.reT2 k = ofNatF 4 * B_d inp k + E_r2 := by
    change inp.reT2 k = ofNatF 4 * B_d inp k + (inp.reT2 k - ofNatF 4 * B_d inp k)
    rw [OrderedField.add_comm (ofNatF 4 * B_d inp k), sub_add_cancel]
  have hstbs := inp.stbs_n2_bound k hk_pos
  rw [hs_eq, hr1_eq, hr2_eq] at hstbs
  have hdecomp := stbs_n2_exact_decomposition (W_d inp k) (B_d inp k) E_ph E_r1 E_r2 E_i1 E_i2 inp.b1 inp.b2
  have hrhs_eq :
      (W_d inp k + B_d inp k + E_ph) -
        (vaalerA1 * (ofNatF 4 * B_d inp k + E_r1) +
         vaalerA2 * (ofNatF 4 * B_d inp k + E_r2) +
         inp.b1 * E_i1 + inp.b2 * E_i2)
      = W_d inp k - (1 / ofNatF 3) * B_d inp k +
        (E_ph + -(vaalerA1 * E_r1) + -(vaalerA2 * E_r2) + -(inp.b1 * E_i1) + -(inp.b2 * E_i2)) := by
    have hadd := congrArg (fun x => x + W_d inp k) hdecomp
    rw [sub_add_cancel] at hadd
    rw [hadd]
    simp only [sub_eq_add_neg, neg_mul]
    ac_rfl
  rw [hrhs_eq] at hstbs
  have hb_ph : E_ph ≤ (1 : R) * (delta * km) := by
    rw [OrderedField.one_mul]
    exact (h1 k hk1).2
  have hb_r1 : -(vaalerA1 * E_r1) ≤ absVal vaalerA1 * (delta * km) :=
    neg_mul_le_absVal_mul hd_km_nn (h2 k hk2)
  have hb_r2 : -(vaalerA2 * E_r2) ≤ absVal vaalerA2 * (delta * km) :=
    neg_mul_le_absVal_mul hd_km_nn (h3 k hk3)
  have hb_i1 : -(inp.b1 * E_i1) ≤ absVal inp.b1 * (delta * km) :=
    neg_mul_le_absVal_mul hd_km_nn (h4 k hk4)
  have hb_i2 : -(inp.b2 * E_i2) ≤ absVal inp.b2 * (delta * km) :=
    neg_mul_le_absVal_mul hd_km_nn (h5 k hk5)
  have hsum :
      E_ph + -(vaalerA1 * E_r1) + -(vaalerA2 * E_r2) + -(inp.b1 * E_i1) + -(inp.b2 * E_i2)
      ≤ eps * km := by
    have hs1 := add_le_add (add_le_add (add_le_add (add_le_add hb_ph hb_r1) hb_r2) hb_i1) hb_i2
    have hfact :
        (1 : R) * (delta * km) + absVal vaalerA1 * (delta * km) +
          absVal vaalerA2 * (delta * km) + absVal inp.b1 * (delta * km) +
          absVal inp.b2 * (delta * km)
        = eps * km := by
      rw [← right_distrib, ← right_distrib, ← right_distrib, ← right_distrib]
      change M * (delta * km) = eps * km
      rw [← OrderedField.mul_assoc, OrderedField.mul_comm M delta,
          div_mul_cancel eps M (ne_zero_of_pos hM_pos)]
    rwa [hfact] at hs1
  exact OrderedField.le_trans hstbs
    (OrderedField.add_le_add_left _ _ (W_d inp k - (1 / ofNatF 3) * B_d inp k) hsum)

/-- **Theorem A (Part 2: Conditional assembly of All-Dimension Strict Asymptotic Dirichlet Polya):**
    From `AllDimTheoremAInputs` (in any dimension `d ≥ 2`), there exists a finite
    non-effective threshold `K_0 > 0` such that the strict Dirichlet Polya inequality
      `N_D(k) < W_d(k)`
    holds for all `k ≥ K_0`. -/
theorem theorem_A_all_dim_strict_polya (inp : AllDimTheoremAInputs R) :
    ∃ K0 : R, (0 : R) < K0 ∧ ∀ k : R, K0 ≤ k → inp.N_D k < W_d inp k := by
  have h6pos : (0 : R) < ofNatF 6 := ofNatF_pos (by decide)
  have h3pos : (0 : R) < ofNatF 3 := ofNatF_pos (by decide)
  have h3ne : ofNatF (R := R) 3 ≠ 0 := ne_zero_of_pos h3pos
  have heps : (0 : R) < (1 / ofNatF 6) * inp.c_B :=
    mul_pos (div_pos zero_lt_one h6pos) inp.hc_B_pos
  obtain ⟨K0, hK0_pos, hbound⟩ := theorem_A_all_dim_one_sided_weyl inp ((1 / ofNatF 6) * inp.c_B) heps
  refine ⟨K0, hK0_pos, ?_⟩
  intro k hk
  have hk_pos : (0 : R) < k := lt_of_lt_of_le hK0_pos hk
  have hB_pos : (0 : R) < B_d inp k :=
    mul_pos inp.hc_B_pos (powF_pos hk_pos (inp.dim - 1))
  have hle := hbound k hk
  have h16_pos : (0 : R) < (1 / ofNatF 6) * B_d inp k :=
    mul_pos (div_pos zero_lt_one h6pos) hB_pos
  have h13_eq : (1 / ofNatF 3 : R) = (1 / ofNatF 6) + (1 / ofNatF 6) := by
    rw [← add_div]
    have h6eq : ofNatF (R := R) 6 = ofNatF 2 * ofNatF 3 := by rw [← ofNatF_mul]
    have h2ne : ofNatF (R := R) 2 ≠ 0 := ofNatF_ne_zero (by decide)
    have h11 : (1 : R) + 1 = ofNatF 2 := rfl
    rw [h11, h6eq]
    have hmul := div_mul_div (ofNatF (R := R) 2) (ofNatF 2) 1 (ofNatF 3) h2ne h3ne
    rw [div_self (ofNatF 2) h2ne, OrderedField.one_mul, mul_one] at hmul
    exact hmul
  have hrew :
      W_d inp k - (1 / ofNatF 3) * B_d inp k + ((1 / ofNatF 6) * inp.c_B) * powF k (inp.dim - 1)
      = W_d inp k - (1 / ofNatF 6) * B_d inp k := by
    have hBmul : ((1 / ofNatF 6) * inp.c_B) * powF k (inp.dim - 1) = (1 / ofNatF 6) * B_d inp k := by
      unfold B_d
      exact OrderedField.mul_assoc _ _ _
    rw [hBmul, h13_eq, right_distrib]
    simp only [sub_eq_add_neg, neg_add]
    rw [OrderedField.add_assoc, OrderedField.add_assoc,
        OrderedField.add_left_neg, add_zero]
  rw [hrew] at hle
  have hlt : W_d inp k - (1 / ofNatF 6) * B_d inp k < W_d inp k := by
    apply lt_of_sub_pos
    have hsub : W_d inp k - (W_d inp k - (1 / ofNatF 6) * B_d inp k) = (1 / ofNatF 6) * B_d inp k := by
      simp only [sub_eq_add_neg, neg_add, neg_neg]
      rw [← OrderedField.add_assoc, add_right_neg, OrderedField.zero_add]
    rw [hsub]
    exact h16_pos
  exact lt_of_le_of_lt hle hlt

end AllDimTheoremA

/-! ### Constructive `ExactRat.Q` satisfiability witness for every `d ≥ 2` -/

/-- Synthetic `ExactRat.Q` satisfiability witness for `AllDimTheoremAInputs` in
    arbitrary dimension `d ≥ 2` (verifies only non-vacuity/consistency of the
    hypothesis structure, not any physical domain). -/
def witnessAllDim (d : Nat) (hd : 2 ≤ d) : AllDimTheoremAInputs ExactRat.Q where
  dim := d
  hdim := hd
  c_W := ofNatF 1
  c_B := ofNatF 1
  hc_W_pos := ofNatF_pos (by decide)
  hc_B_pos := ofNatF_pos (by decide)
  b1 := ExactRat.mkQ 1 4 (by decide)
  b2 := ExactRat.mkQ 1 20 (by decide)
  N_D := fun k => ofNatF 1 * powF k d - (1 / ofNatF 3) * (ofNatF 1 * powF k (d - 1))
  s_ext := fun k => ofNatF 1 * powF k d + ofNatF 1 * powF k (d - 1)
  reT1 := fun k => ofNatF 4 * (ofNatF 1 * powF k (d - 1))
  reT2 := fun k => ofNatF 4 * (ofNatF 1 * powF k (d - 1))
  imT1 := fun _ => 0
  imT2 := fun _ => 0
  stbs_n2_bound := fun k _ => by
    have h := stbs_n2_exact_decomposition
      (ofNatF (R := ExactRat.Q) 1 * powF k d)
      (ofNatF (R := ExactRat.Q) 1 * powF k (d - 1))
      0 0 0 0 0 (ExactRat.mkQ 1 4 (by decide)) (ExactRat.mkQ 1 20 (by decide))
    simp only [add_zero, mul_zero, sub_eq_add_neg, neg_zero] at h
    have hadd := congrArg (fun x => x + ofNatF (R := ExactRat.Q) 1 * powF k d) h
    have hcancel : ∀ a b : ExactRat.Q, a + -b + b = a := fun a b => by
      rw [OrderedField.add_assoc, OrderedField.add_left_neg, add_zero]
    rw [hcancel] at hadd
    have hrhs :
        (ofNatF (R := ExactRat.Q) 1 * powF k d + ofNatF 1 * powF k (d - 1))
          - (vaalerA1 * (ofNatF 4 * (ofNatF 1 * powF k (d - 1)))
             + vaalerA2 * (ofNatF 4 * (ofNatF 1 * powF k (d - 1)))
             + ExactRat.mkQ 1 4 (by decide) * 0 + ExactRat.mkQ 1 20 (by decide) * 0)
        = ofNatF 1 * powF k d - (1 / ofNatF 3) * (ofNatF 1 * powF k (d - 1)) := by
      simp only [mul_zero, add_zero, sub_eq_add_neg]
      rw [hadd, neg_mul, OrderedField.add_comm]
    rw [hrhs]
    exact OrderedField.le_refl _
  phase_asymptotic := fun eps heps => ⟨ofNatF 1, ofNatF_pos (by decide), fun k hk => by
    have hk_pos : (0 : ExactRat.Q) < k := lt_of_lt_of_le (ofNatF_pos (by decide)) hk
    have hnn : (0 : ExactRat.Q) ≤ eps * powF k (d - 1) :=
      OrderedField.mul_nonneg (le_of_lt heps) (powF_nonneg (le_of_lt hk_pos) (d - 1))
    dsimp only
    rw [sub_self]
    exact ⟨by
      have h := neg_le_neg hnn; rwa [neg_zero] at h, hnn⟩⟩
  reT1_asymptotic := fun eps heps => ⟨ofNatF 1, ofNatF_pos (by decide), fun k hk => by
    have hk_pos : (0 : ExactRat.Q) < k := lt_of_lt_of_le (ofNatF_pos (by decide)) hk
    have hnn : (0 : ExactRat.Q) ≤ eps * powF k (d - 1) :=
      OrderedField.mul_nonneg (le_of_lt heps) (powF_nonneg (le_of_lt hk_pos) (d - 1))
    dsimp only
    rw [sub_self]
    exact ⟨by
      have h := neg_le_neg hnn; rwa [neg_zero] at h, hnn⟩⟩
  reT2_asymptotic := fun eps heps => ⟨ofNatF 1, ofNatF_pos (by decide), fun k hk => by
    have hk_pos : (0 : ExactRat.Q) < k := lt_of_lt_of_le (ofNatF_pos (by decide)) hk
    have hnn : (0 : ExactRat.Q) ≤ eps * powF k (d - 1) :=
      OrderedField.mul_nonneg (le_of_lt heps) (powF_nonneg (le_of_lt hk_pos) (d - 1))
    dsimp only
    rw [sub_self]
    exact ⟨by
      have h := neg_le_neg hnn; rwa [neg_zero] at h, hnn⟩⟩
  imT1_asymptotic := fun eps heps => ⟨ofNatF 1, ofNatF_pos (by decide), fun k hk => by
    have hk_pos : (0 : ExactRat.Q) < k := lt_of_lt_of_le (ofNatF_pos (by decide)) hk
    have hnn : (0 : ExactRat.Q) ≤ eps * powF k (d - 1) :=
      OrderedField.mul_nonneg (le_of_lt heps) (powF_nonneg (le_of_lt hk_pos) (d - 1))
    exact ⟨by
      have h := neg_le_neg hnn; rwa [neg_zero] at h, hnn⟩⟩
  imT2_asymptotic := fun eps heps => ⟨ofNatF 1, ofNatF_pos (by decide), fun k hk => by
    have hk_pos : (0 : ExactRat.Q) < k := lt_of_lt_of_le (ofNatF_pos (by decide)) hk
    have hnn : (0 : ExactRat.Q) ≤ eps * powF k (d - 1) :=
      OrderedField.mul_nonneg (le_of_lt heps) (powF_nonneg (le_of_lt hk_pos) (d - 1))
    exact ⟨by
      have h := neg_le_neg hnn; rwa [neg_zero] at h, hnn⟩⟩

theorem witnessAllDim_satisfies_theorem_A (d : Nat) (hd : 2 ≤ d) :
    ∃ K0 : ExactRat.Q, (0 : ExactRat.Q) < K0 ∧
      ∀ k : ExactRat.Q, K0 ≤ k → (witnessAllDim d hd).N_D k < W_d (witnessAllDim d hd) k :=
  theorem_A_all_dim_strict_polya (witnessAllDim d hd)

end PolyaSTBS
