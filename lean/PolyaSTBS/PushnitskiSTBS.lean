import PolyaSTBS.VaalerN2

/-!
# PolyaSTBS.PushnitskiSTBS

Abstract Pushnitski spectral-shift + Vaaler N=2 Scattering-Trace Beurling-Selberg
(`STBS`) reduction and unitary Hilbert-Schmidt error propagation over any
`OrderedField R`:

1. Finite-mode Pushnitski + Vaaler N=2 upper bound on `N_D`.
2. Exact algebraic remainder decomposition (used in the assembly of Theorem A):
     STBS_N2 - W_d = -(1/3) * B_d + E_phase - a_1*E_ext1 - a_2*E_ext2 - b_1*E_im1 - b_2*E_im2.
3. Exact trace-error reduction from `I - S^2 = 2*T - T^2`:
     Delta_tr <= (W_1 + 2*W_2)*err_T1 + W_2*err_T2.
4. Unitary Hilbert-Schmidt propagation (`||T||_HS^2 = 2 Re Tr(T) <= 8*B_d + 2*eps_1`):
     |Tr(T^2) - 4*B_d| <= |Tr(T_KO^2) - 4*B_d| + delta_HS*(2*T_HS_ub + delta_HS).
5. Master STBS budget theorem: `E_phase + Delta_tr <= (1/3)*B_d -> N_D <= W_d`.
-/

namespace PolyaSTBS

section PushnitskiSTBS

variable {R : Type} [OrderedField R]

/-- Finite sum over `0 .. n-1` in an ordered field. -/
def finSum (f : Nat → R) : Nat → R
  | 0 => 0
  | n + 1 => finSum f n + f n

theorem finSum_le_finSum {f g : Nat → R} (n : Nat) (h : ∀ i, i < n → f i ≤ g i) :
    finSum f n ≤ finSum g n := by
  induction n with
  | zero => exact OrderedField.le_refl 0
  | succ k ih =>
    exact add_le_add
      (ih (fun i hi => h i (Nat.lt_succ_of_lt hi)))
      (h k (Nat.lt_succ_self k))

theorem finSum_add (f g : Nat → R) (n : Nat) :
    finSum (fun i => f i + g i) n = finSum f n + finSum g n := by
  induction n with
  | zero => rw [finSum, finSum, finSum, add_zero]
  | succ k ih =>
    simp only [finSum]
    rw [ih]; ac_rfl

theorem finSum_const_mul (c : R) (f : Nat → R) (n : Nat) :
    finSum (fun i => c * f i) n = c * finSum f n := by
  induction n with
  | zero => rw [finSum, finSum, mul_zero]
  | succ k ih => simp only [finSum]; rw [ih, OrderedField.left_distrib]

/-- Abstract finite-mode Pushnitski + Vaaler N=2 upper bound:
    from `N_D = s_ext - sum_{i < M} frac_i` and pointwise Vaaler minorant
    `a_1*(1 - c1_i) + a_2*(1 - c2_i) + b_1*s1_i + b_2*s2_i <= frac_i`,
    deduce `N_D <= s_ext - (a_1*reT1 + a_2*reT2 + b_1*imT1 + b_2*imT2)`. -/
theorem pushnitski_vaaler_n2_bound
    {M : Nat} {N_D s_ext a1 a2 b1 b2 : R}
    {frac c1 s1 c2 s2 : Nat → R}
    (h_push : N_D = s_ext - finSum frac M)
    (h_vaaler : ∀ i, i < M →
      a1 * (1 - c1 i) + a2 * (1 - c2 i) + b1 * s1 i + b2 * s2 i ≤ frac i) :
    N_D ≤ s_ext - (a1 * finSum (fun i => 1 - c1 i) M
                 + a2 * finSum (fun i => 1 - c2 i) M
                 + b1 * finSum s1 M
                 + b2 * finSum s2 M) := by
  have hsum : finSum (fun i => a1 * (1 - c1 i) + a2 * (1 - c2 i) + b1 * s1 i + b2 * s2 i) M
              ≤ finSum frac M := finSum_le_finSum M h_vaaler
  rw [finSum_add, finSum_add, finSum_add,
      finSum_const_mul, finSum_const_mul, finSum_const_mul, finSum_const_mul] at hsum
  rw [h_push]
  exact sub_le_sub (OrderedField.le_refl s_ext) hsum

/-- Exact algebraic remainder decomposition (uniform across all dimensions `d >= 2`):
    with `B_d` the second Weyl term `omega_{d-1} |dOmega| / (4 (2*pi)^{d-1}) * k^{d-1}`,
    `s_ext = W_d + B_d + E_phase`, `reT1 = 4*B_d + E_ext1`, `reT2 = 4*B_d + E_ext2`,
    and `a_1 = 2/9`, `a_2 = 1/9`:
      STBS_N2 - W_d = -(1/3)*B_d + E_phase - a_1*E_ext1 - a_2*E_ext2 - b_1*E_im1 - b_2*E_im2. -/
theorem stbs_n2_exact_decomposition
    (W_d B_d E_phase E_ext1 E_ext2 E_im1 E_im2 b1 b2 : R) :
    ((W_d + B_d + E_phase)
      - (vaalerA1 * (ofNatF 4 * B_d + E_ext1)
         + vaalerA2 * (ofNatF 4 * B_d + E_ext2)
         + b1 * E_im1 + b2 * E_im2)) - W_d
      = -(1 / ofNatF 3) * B_d + E_phase
        - vaalerA1 * E_ext1 - vaalerA2 * E_ext2 - b1 * E_im1 - b2 * E_im2 := by
  have hcoeff : (1 : R) * B_d - ofNatF 4 * (vaalerA1 + vaalerA2) * B_d = -(1 / ofNatF 3) * B_d := by
    rw [← right_distrib_sub, vaaler_surplus_coeff]
  rw [OrderedField.one_mul] at hcoeff
  have h4 : vaalerA1 * (ofNatF 4 * B_d) + vaalerA2 * (ofNatF 4 * B_d)
            = ofNatF 4 * (vaalerA1 + vaalerA2) * B_d := by
    rw [← right_distrib]; ac_rfl
  rw [OrderedField.left_distrib vaalerA1, OrderedField.left_distrib vaalerA2]
  -- Cancel W_d and collect B_d terms
  have h1 : W_d + B_d + E_phase -
      (vaalerA1 * (ofNatF 4 * B_d) + vaalerA1 * E_ext1 +
       (vaalerA2 * (ofNatF 4 * B_d) + vaalerA2 * E_ext2) + b1 * E_im1 + b2 * E_im2) - W_d
      = (B_d - (vaalerA1 * (ofNatF 4 * B_d) + vaalerA2 * (ofNatF 4 * B_d)))
        + E_phase - vaalerA1 * E_ext1 - vaalerA2 * E_ext2 - b1 * E_im1 - b2 * E_im2 := by
    simp only [sub_eq_add_neg, neg_add]
    have hW : W_d + B_d + E_phase +
        (-(vaalerA1 * (ofNatF 4 * B_d)) + -(vaalerA1 * E_ext1) +
         (-(vaalerA2 * (ofNatF 4 * B_d)) + -(vaalerA2 * E_ext2)) +
         -(b1 * E_im1) + -(b2 * E_im2)) + -W_d
        = (W_d + -W_d) +
          ((B_d + (-(vaalerA1 * (ofNatF 4 * B_d)) + -(vaalerA2 * (ofNatF 4 * B_d)))) +
           E_phase + -(vaalerA1 * E_ext1) + -(vaalerA2 * E_ext2) + -(b1 * E_im1) + -(b2 * E_im2)) := by
      ac_rfl
    rw [hW, add_right_neg, OrderedField.zero_add]
  rw [h1, h4, hcoeff]

/-- Exact complex trace bound for `I - S^2 = 2*T - T^2`:
    given `|a_1*E_ext1 + b_1*E_im1| <= W_1 * err_T1`,
    `|a_2*E_ext2 + b_2*E_im2| <= W_2 * err_S2`, and
    `err_S2 <= 2 * err_T1 + err_T2` (from `(I - S^2) - 4*B_d = 2*(T - 4*B_d) - (T^2 - 4*B_d)`),
    we obtain `-(a_1*E_ext1 + a_2*E_ext2 + b_1*E_im1 + b_2*E_im2) <= (W_1 + 2*W_2)*err_T1 + W_2*err_T2`. -/
theorem stbs_trace_error_bound
    {E_ext1 E_ext2 E_im1 E_im2 b1 b2 W1 W2 err_T1 err_S2 err_T2 : R}
    (hW2 : (0 : R) ≤ W2)
    (h1 : -(vaalerA1 * E_ext1 + b1 * E_im1) ≤ W1 * err_T1)
    (h2 : -(vaalerA2 * E_ext2 + b2 * E_im2) ≤ W2 * err_S2)
    (hS2 : err_S2 ≤ ofNatF 2 * err_T1 + err_T2) :
    -(vaalerA1 * E_ext1 + vaalerA2 * E_ext2 + b1 * E_im1 + b2 * E_im2)
      ≤ (W1 + ofNatF 2 * W2) * err_T1 + W2 * err_T2 := by
  have hsplit : -(vaalerA1 * E_ext1 + vaalerA2 * E_ext2 + b1 * E_im1 + b2 * E_im2)
      = -(vaalerA1 * E_ext1 + b1 * E_im1) + -(vaalerA2 * E_ext2 + b2 * E_im2) := by
    rw [← neg_add]; congr 1; ac_rfl
  rw [hsplit]
  have h2' : W2 * err_S2 ≤ W2 * (ofNatF 2 * err_T1 + err_T2) :=
    mul_le_mul_of_nonneg_left hS2 hW2
  have hsum := add_le_add h1 (OrderedField.le_trans h2 h2')
  have hrhs : W1 * err_T1 + W2 * (ofNatF 2 * err_T1 + err_T2)
      = (W1 + ofNatF 2 * W2) * err_T1 + W2 * err_T2 := by
    rw [OrderedField.left_distrib, right_distrib, OrderedField.add_assoc,
        OrderedField.mul_comm W2 (ofNatF 2 * err_T1), OrderedField.mul_assoc (ofNatF 2),
        OrderedField.mul_comm err_T1 W2, ← OrderedField.mul_assoc (ofNatF 2),
        ← OrderedField.add_assoc]
  rwa [hrhs] at hsum

/-- Unitary Hilbert-Schmidt propagation bound:
    from `||T||_HS <= T_HS_ub` (obtained from `||T||_HS^2 = 2 Re Tr(T) <= 8*B_d + 2*eps_1`),
    `||T_KO||_HS <= ||T||_HS + delta_HS`, and
    `|Tr(T^2) - 4*B_d| <= |Tr(T_KO^2) - 4*B_d| + delta_HS * (||T||_HS + ||T_KO||_HS)`:
      |Tr(T^2) - 4*B_d| <= |Tr(T_KO^2) - 4*B_d| + delta_HS * (2*T_HS_ub + delta_HS). -/
theorem hs_propagation_bound
    {err_T2 err_TKO2 norm_T norm_TKO T_HS_ub delta_HS : R}
    (hdelta : (0 : R) ≤ delta_HS)
    (hT : norm_T ≤ T_HS_ub)
    (hTKO : norm_TKO ≤ norm_T + delta_HS)
    (hcs : err_T2 ≤ err_TKO2 + delta_HS * (norm_T + norm_TKO)) :
    err_T2 ≤ err_TKO2 + delta_HS * (ofNatF 2 * T_HS_ub + delta_HS) := by
  have hsum : norm_T + norm_TKO ≤ ofNatF 2 * T_HS_ub + delta_HS := by
    have h1 : norm_T + norm_TKO ≤ norm_T + (norm_T + delta_HS) :=
      OrderedField.add_le_add_left _ _ norm_T hTKO
    have h2 : norm_T + (norm_T + delta_HS) = (norm_T + norm_T) + delta_HS :=
      (OrderedField.add_assoc _ _ _).symm
    have h3 : norm_T + norm_T ≤ T_HS_ub + T_HS_ub := add_le_add hT hT
    have h2T : T_HS_ub + T_HS_ub = ofNatF 2 * T_HS_ub := by
      change T_HS_ub + T_HS_ub = (1 + 1) * T_HS_ub
      rw [right_distrib, OrderedField.one_mul]
    rw [h2T] at h3
    exact OrderedField.le_trans h1 (h2 ▸ add_le_add_right h3 delta_HS)
  exact OrderedField.le_trans hcs
    (OrderedField.add_le_add_left _ _ err_TKO2 (mul_le_mul_of_nonneg_left hsum hdelta))

/-- Master STBS budget closure:
    if `N_D <= W_d - (1/3)*B_d + E_phase + Delta_tr` and `E_phase + Delta_tr <= (1/3)*B_d`,
    then Dirichlet Polya `N_D <= W_d` holds. -/
theorem polya_from_stbs_budget
    {N_D W_d B_d E_phase Delta_tr : R}
    (hstbs : N_D ≤ W_d - (1 / ofNatF 3) * B_d + E_phase + Delta_tr)
    (hbud : E_phase + Delta_tr ≤ (1 / ofNatF 3) * B_d) :
    N_D ≤ W_d := by
  have hre : W_d - (1 / ofNatF 3) * B_d + E_phase + Delta_tr
      = W_d + ((E_phase + Delta_tr) - (1 / ofNatF 3) * B_d) := by
    simp only [sub_eq_add_neg]; ac_rfl
  rw [hre] at hstbs
  have hnonpos : (E_phase + Delta_tr) - (1 / ofNatF 3) * B_d ≤ 0 := by
    have h1 := add_le_add_right hbud (-((1 / ofNatF 3) * B_d))
    rwa [add_right_neg] at h1
  have hle := OrderedField.add_le_add_left _ _ W_d hnonpos
  rw [add_zero] at hle
  exact OrderedField.le_trans hstbs hle

end PushnitskiSTBS

end PolyaSTBS
