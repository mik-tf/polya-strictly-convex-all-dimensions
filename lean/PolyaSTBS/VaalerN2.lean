import PolyaSTBS.OrderedField

/-!
# PolyaSTBS.VaalerN2

Exact algebraic properties of the degree-2 Vaaler trigonometric minorant used in
the Scattering-Trace Beurling-Selberg (`STBS`) reduction for the Dirichlet
counting function:

  a_1 = 2/9,   a_2 = 1/9,
  b_1 = 1/(3*pi) + 2/(9*sqrt(3)),   b_2 = 1/(3*pi) - 1/(9*sqrt(3)).

We prove over any `OrderedField R`:
1. Exact coefficient sums `a_1 + a_2 = 1/3` and surplus coefficient
   `1 - 4*(a_1 + a_2) = -1/3`.
2. Exact Fock-Airy phase cancellation `a_1 - sqrt(3)*b_1 = -sqrt(3)/(3*pi)`.
3. Strict positivity of `a_1, a_2, b_1, b_2` (for `0 < pi < 3*sqrt(3)`).
4. Exact contact at the double-touch nodes `theta = 2*pi/3` (`2/3`) and
   `theta = 4*pi/3` (`1/3`), strict interior gap `4/9 <= 1/2` at `theta = pi`,
   and the exact derivative factorization showing `2*cos(theta) + 1` divides
   `g'(theta)` identically (forcing `g'(2*pi/3) = g'(4*pi/3) = 0`).
5. Norm bounds `W_1 <= a_1 + b_1` and `W_2 <= a_2 + b_2`.
-/

namespace PolyaSTBS

section VaalerN2

variable {R : Type} [OrderedField R]

def vaalerA1 : R := ofNatF 2 / ofNatF 9
def vaalerA2 : R := ofNatF 1 / ofNatF 9
def vaalerB1 (pi s3 : R) : R := 1 / (ofNatF 3 * pi) + ofNatF 2 / (ofNatF 9 * s3)
def vaalerB2 (pi s3 : R) : R := 1 / (ofNatF 3 * pi) - 1 / (ofNatF 9 * s3)

/-- The degree-2 Vaaler minorant evaluated at `(cos theta, sin theta, cos 2theta, sin 2theta)`. -/
def vaalerMinorant (pi s3 c1 s1 c2 s2 : R) : R :=
  vaalerA1 * (1 - c1) + vaalerA2 * (1 - c2) + vaalerB1 pi s3 * s1 + vaalerB2 pi s3 * s2

/-- Derivative of the Vaaler gap `g(theta) = (2*pi - theta)/(2*pi) - vaalerMinorant(theta)`
    expressed in `(c, s) = (cos theta, sin theta)`. -/
def vaalerGapDeriv (pi s3 c s : R) : R :=
  -(1 / (ofNatF 2 * pi))
  - vaalerA1 * s
  - ofNatF 2 * vaalerA2 * (ofNatF 2 * s * c)
  - vaalerB1 pi s3 * c
  - ofNatF 2 * vaalerB2 pi s3 * (ofNatF 2 * c * c - 1)

private theorem ofNatF_two : ofNatF (R := R) 2 = 1 + 1 := rfl
private theorem ofNatF_three : ofNatF (R := R) 3 = ofNatF 2 + 1 := rfl
private theorem ofNatF_nine_eq : ofNatF (R := R) 9 = ofNatF 3 * ofNatF 3 := by
  rw [← ofNatF_mul]
private theorem ofNatF_six_eq : ofNatF (R := R) 6 = ofNatF 2 * ofNatF 3 := by
  rw [← ofNatF_mul]

/-- Exact sum `a_1 + a_2 = 1/3`. -/
theorem vaaler_a_sum : (vaalerA1 : R) + vaalerA2 = 1 / ofNatF 3 := by
  unfold vaalerA1 vaalerA2
  rw [← add_div, ← ofNatF_add]
  have h3 : ofNatF (R := R) 3 ≠ 0 := ofNatF_ne_zero (by decide)
  have h9 : ofNatF (R := R) 9 = ofNatF 3 * ofNatF 3 := ofNatF_nine_eq
  rw [show (2 + 1 : Nat) = 3 from rfl, h9]
  rw [← div_div _ _ _ h3 h3, div_self _ h3]

/-- Exact STBS surplus coefficient: `1 - 4*(a_1 + a_2) = -(1/3)`. -/
theorem vaaler_surplus_coeff :
    (1 : R) - ofNatF 4 * (vaalerA1 + vaalerA2) = -(1 / ofNatF 3) := by
  rw [vaaler_a_sum]
  have h3 : ofNatF (R := R) 3 ≠ 0 := ofNatF_ne_zero (by decide)
  have h4 : ofNatF (R := R) 4 * (1 / ofNatF 3) = ofNatF 4 / ofNatF 3 := by
    rw [div_eq_mul_inv, div_eq_mul_inv, ← OrderedField.mul_assoc, mul_one]
  have hdiff : ofNatF (R := R) 3 / ofNatF 3 - ofNatF 4 / ofNatF 3 = -(1 / ofNatF 3) := by
    rw [← sub_div]
    have hsub : ofNatF (R := R) 3 - ofNatF 4 = -1 := by
      have h4eq : ofNatF (R := R) 4 = ofNatF 3 + 1 := rfl
      rw [h4eq, sub_eq_add_neg, neg_add, ← OrderedField.add_assoc, add_right_neg, OrderedField.zero_add]
    rw [hsub, neg_div]
  rw [h4]
  rwa [div_self _ h3] at hdiff

/-- Exact Fock-Airy phase cancellation `a_1 - sqrt(3)*b_1 = -sqrt(3)/(3*pi)`. -/
theorem vaaler_airy_cancellation {pi s3 : R} (_hpi : pi ≠ 0) (hs3 : s3 ≠ 0) :
    vaalerA1 - s3 * vaalerB1 pi s3 = -(s3 / (ofNatF 3 * pi)) := by
  unfold vaalerA1 vaalerB1
  have h9 : ofNatF (R := R) 9 ≠ 0 := ofNatF_ne_zero (by decide)
  have h3 : ofNatF (R := R) 3 ≠ 0 := ofNatF_ne_zero (by decide)
  have h9s3 : ofNatF (R := R) 9 * s3 ≠ 0 := by
    intro h
    have := congrArg (fun x => OrderedField.inv (ofNatF 9) * x) h
    rw [← OrderedField.mul_assoc, inv_mul_cancel _ h9, OrderedField.one_mul, mul_zero] at this
    exact hs3 this
  have hterm1 : s3 * (1 / (ofNatF 3 * pi)) = s3 / (ofNatF 3 * pi) := by
    rw [div_eq_mul_inv, div_eq_mul_inv, ← OrderedField.mul_assoc, mul_one]
  have hterm2 : s3 * (ofNatF 2 / (ofNatF 9 * s3)) = ofNatF 2 / ofNatF 9 := by
    rw [div_eq_mul_inv, inv_mul _ _ h9 hs3]
    have hre : s3 * (ofNatF 2 * (OrderedField.inv (ofNatF 9) * OrderedField.inv s3))
        = (ofNatF 2 * OrderedField.inv (ofNatF 9)) * (s3 * OrderedField.inv s3) := by ac_rfl
    rw [hre, OrderedField.mul_inv_cancel s3 hs3, mul_one, ← div_eq_mul_inv]
  rw [OrderedField.left_distrib, hterm1, hterm2]
  rw [sub_eq_add_neg, neg_add, OrderedField.add_comm (-(s3 / (ofNatF 3 * pi))),
      ← OrderedField.add_assoc, add_right_neg, OrderedField.zero_add]

theorem vaaler_a1_pos : (0 : R) < vaalerA1 :=
  div_pos (ofNatF_pos (by decide)) (ofNatF_pos (by decide))

theorem vaaler_a2_pos : (0 : R) < vaalerA2 :=
  div_pos (ofNatF_pos (by decide)) (ofNatF_pos (by decide))

theorem vaaler_b1_pos {pi s3 : R} (hpi : (0 : R) < pi) (hs3 : (0 : R) < s3) :
    (0 : R) < vaalerB1 pi s3 := by
  unfold vaalerB1
  exact add_pos
    (div_pos zero_lt_one (mul_pos (ofNatF_pos (by decide)) hpi))
    (div_pos (ofNatF_pos (by decide)) (mul_pos (ofNatF_pos (by decide)) hs3))

/-- `b_2 > 0` whenever `0 < pi < 3 * sqrt(3)` (holds since `pi < 3.15 < 5.19 < 3*sqrt(3)`). -/
theorem vaaler_b2_pos {pi s3 : R} (hpi : (0 : R) < pi) (hs3 : (0 : R) < s3)
    (hlt : pi < ofNatF 3 * s3) :
    (0 : R) < vaalerB2 pi s3 := by
  unfold vaalerB2
  apply sub_pos_of_lt
  have h3 : (0 : R) < ofNatF 3 := ofNatF_pos (by decide)
  have h3pi : (0 : R) < ofNatF 3 * pi := mul_pos h3 hpi
  have h9s3 : (0 : R) < ofNatF 9 * s3 := mul_pos (ofNatF_pos (by decide)) hs3
  rw [div_lt_iff h9s3, div_eq_mul_inv, OrderedField.one_mul]
  have h9eq : ofNatF (R := R) 9 * s3 = ofNatF 3 * (ofNatF 3 * s3) := by
    rw [ofNatF_nine_eq, OrderedField.mul_assoc]
  have hlt' : ofNatF 3 * pi < ofNatF 9 * s3 := by
    rw [h9eq]; exact mul_lt_mul_of_pos_left hlt h3
  have hm := mul_lt_mul_of_pos_left hlt' (inv_pos h3pi)
  rwa [inv_mul_cancel _ (ne_zero_of_pos h3pi)] at hm

/-- Exact evaluation at `theta = 0`: `vaalerMinorant(0) = 0 <= 1`. -/
theorem vaaler_node_zero (pi s3 : R) :
    vaalerMinorant pi s3 1 0 1 0 = 0 := by
  unfold vaalerMinorant
  rw [sub_self, mul_zero, mul_zero, mul_zero, mul_zero, add_zero, add_zero, add_zero]

/-- Exact evaluation at `theta = pi`: `vaalerMinorant(pi) = 4/9 < 1/2`. -/
theorem vaaler_node_pi (pi s3 : R) :
    vaalerMinorant pi s3 (-1) 0 1 0 = ofNatF 4 / ofNatF 9 := by
  unfold vaalerMinorant vaalerA1
  rw [sub_self, mul_zero, mul_zero, mul_zero, add_zero, add_zero, add_zero]
  have h1m : (1 : R) - (-1) = ofNatF 2 := by
    rw [sub_eq_add_neg, neg_neg, ofNatF_two]
  rw [h1m, div_eq_mul_inv, OrderedField.mul_assoc,
      OrderedField.mul_comm (OrderedField.inv (ofNatF 9)) (ofNatF 2),
      ← OrderedField.mul_assoc, ← ofNatF_mul, ← div_eq_mul_inv]

theorem vaaler_node_pi_le_half (pi s3 : R) :
    vaalerMinorant pi s3 (-1) 0 1 0 ≤ 1 / ofNatF 2 := by
  rw [vaaler_node_pi]
  have h9 : (0 : R) < ofNatF 9 := ofNatF_pos (by decide)
  have h2 : (0 : R) < ofNatF 2 := ofNatF_pos (by decide)
  rw [div_le_iff h9, div_eq_mul_inv, OrderedField.one_mul,
      OrderedField.mul_comm, ← div_eq_mul_inv, le_div_iff h2, ← ofNatF_mul]
  exact ofNatF_le_ofNatF (by decide)

/-- Exact contact at `theta = 2*pi/3`: `vaalerMinorant(2*pi/3) = 2/3`. -/
theorem vaaler_node_two_thirds_pi {pi s3 : R} (_hpi : pi ≠ 0) (hs3 : s3 ≠ 0) :
    vaalerMinorant pi s3 (-(1 / ofNatF 2)) (s3 / ofNatF 2) (-(1 / ofNatF 2)) (-(s3 / ofNatF 2))
      = ofNatF 2 / ofNatF 3 := by
  unfold vaalerMinorant vaalerA1 vaalerA2 vaalerB1 vaalerB2
  have h2 : ofNatF (R := R) 2 ≠ 0 := ofNatF_ne_zero (by decide)
  have h3 : ofNatF (R := R) 3 ≠ 0 := ofNatF_ne_zero (by decide)
  have h9 : ofNatF (R := R) 9 ≠ 0 := ofNatF_ne_zero (by decide)
  have h1p : (1 : R) - -(1 / ofNatF 2) = ofNatF 3 / ofNatF 2 := by
    rw [sub_eq_add_neg, neg_neg]
    have hsum : ofNatF (R := R) 2 / ofNatF 2 + 1 / ofNatF 2 = ofNatF 3 / ofNatF 2 := by
      rw [← add_div, ← ofNatF_one, ← ofNatF_add]
    rwa [div_self _ h2] at hsum
  rw [h1p]
  -- Cosine part: (2/9)*(3/2) + (1/9)*(3/2) = 3/9 * 3/2 = 1/2
  have hcos : (ofNatF 2 / ofNatF 9) * (ofNatF 3 / ofNatF 2) +
              (ofNatF 1 / ofNatF 9) * (ofNatF 3 / ofNatF 2) = (1 : R) / ofNatF 2 := by
    rw [← right_distrib, ← add_div, ← ofNatF_add, div_mul_div _ _ _ _ h9 h2]
    have hnum : ofNatF (R := R) (2 + 1) * ofNatF 3 = ofNatF 9 := by
      rw [← ofNatF_mul]
    rw [hnum, ← div_div _ _ _ h9 h2, div_self _ h9]
  -- Sine part: (b1 - b2) * (s3 / 2) = (3/(9*s3)) * (s3/2) = 1/6
  have hsin : (1 / (ofNatF 3 * pi) + ofNatF 2 / (ofNatF 9 * s3)) * (s3 / ofNatF 2) +
              (1 / (ofNatF 3 * pi) - 1 / (ofNatF 9 * s3)) * -(s3 / ofNatF 2)
                = (1 : R) / ofNatF 6 := by
    rw [mul_neg, ← sub_eq_add_neg, ← right_distrib_sub]
    have hdiff : (1 / (ofNatF 3 * pi) + ofNatF 2 / (ofNatF 9 * s3)) -
                 (1 / (ofNatF 3 * pi) - 1 / (ofNatF 9 * s3)) = ofNatF 3 / (ofNatF 9 * s3) := by
      rw [sub_eq_add_neg, sub_eq_add_neg, neg_add, neg_neg]
      have hre : 1 / (ofNatF 3 * pi) + ofNatF 2 / (ofNatF 9 * s3) +
          (-(1 / (ofNatF 3 * pi)) + 1 / (ofNatF 9 * s3))
          = (1 / (ofNatF 3 * pi) + -(1 / (ofNatF 3 * pi)))
            + (ofNatF 2 / (ofNatF 9 * s3) + 1 / (ofNatF 9 * s3)) := by ac_rfl
      rw [hre, add_right_neg, OrderedField.zero_add, ← add_div, ← ofNatF_one, ← ofNatF_add]
    rw [hdiff]
    have h9s3 : ofNatF (R := R) 9 * s3 ≠ 0 := by
      intro h
      have := congrArg (fun x => OrderedField.inv (ofNatF 9) * x) h
      rw [← OrderedField.mul_assoc, inv_mul_cancel _ h9, OrderedField.one_mul, mul_zero] at this
      exact hs3 this
    rw [div_mul_div _ _ _ _ h9s3 h2]
    have hden : ofNatF (R := R) 9 * s3 * ofNatF 2 = (ofNatF 3 * s3) * ofNatF 6 := by
      have h96 : ofNatF (R := R) 9 * ofNatF 2 = ofNatF 3 * ofNatF 6 := by
        rw [← ofNatF_mul, ← ofNatF_mul]
      calc ofNatF 9 * s3 * ofNatF 2
        _ = (ofNatF 9 * ofNatF 2) * s3 := mul_right_comm _ _ _
        _ = (ofNatF 3 * ofNatF 6) * s3 := by rw [h96]
        _ = (ofNatF 3 * s3) * ofNatF 6 := mul_right_comm _ _ _
    have h3s3 : ofNatF (R := R) 3 * s3 ≠ 0 := by
      intro h
      have := congrArg (fun x => OrderedField.inv (ofNatF 3) * x) h
      rw [← OrderedField.mul_assoc, inv_mul_cancel _ h3, OrderedField.one_mul, mul_zero] at this
      exact hs3 this
    have h6 : ofNatF (R := R) 6 ≠ 0 := ofNatF_ne_zero (by decide)
    rw [hden, ← div_div _ _ _ h3s3 h6, div_self _ h3s3]
  rw [OrderedField.add_assoc (ofNatF 2 / ofNatF 9 * (ofNatF 3 / ofNatF 2) +
        ofNatF 1 / ofNatF 9 * (ofNatF 3 / ofNatF 2)), hcos, hsin]
  -- 1/2 + 1/6 = 4/6 = 2/3
  have h6 : ofNatF (R := R) 6 ≠ 0 := ofNatF_ne_zero (by decide)
  have hhalf : (1 : R) / ofNatF 2 = ofNatF 3 / ofNatF 6 := by
    rw [ofNatF_six_eq, OrderedField.mul_comm (ofNatF 2) (ofNatF 3),
        ← div_div _ _ _ h3 h2, div_self _ h3]
  have htwo3 : ofNatF (R := R) 2 / ofNatF 3 = ofNatF 4 / ofNatF 6 := by
    have h4eq : ofNatF (R := R) 4 = ofNatF 2 * ofNatF 2 := by rw [← ofNatF_mul]
    rw [h4eq, ofNatF_six_eq, ← div_div _ _ _ h2 h3,
        OrderedField.mul_comm (ofNatF 2) (ofNatF 2), mul_div_cancel _ _ h2]
  rw [hhalf, ← add_div, ← ofNatF_one, ← ofNatF_add, htwo3]

/-- Exact contact at `theta = 4*pi/3`: `vaalerMinorant(4*pi/3) = 1/3`. -/
theorem vaaler_node_four_thirds_pi {pi s3 : R} (_hpi : pi ≠ 0) (hs3 : s3 ≠ 0) :
    vaalerMinorant pi s3 (-(1 / ofNatF 2)) (-(s3 / ofNatF 2)) (-(1 / ofNatF 2)) (s3 / ofNatF 2)
      = 1 / ofNatF 3 := by
  unfold vaalerMinorant vaalerA1 vaalerA2 vaalerB1 vaalerB2
  have h2 : ofNatF (R := R) 2 ≠ 0 := ofNatF_ne_zero (by decide)
  have h3 : ofNatF (R := R) 3 ≠ 0 := ofNatF_ne_zero (by decide)
  have h6 : ofNatF (R := R) 6 ≠ 0 := ofNatF_ne_zero (by decide)
  have h9 : ofNatF (R := R) 9 ≠ 0 := ofNatF_ne_zero (by decide)
  have h1p : (1 : R) - -(1 / ofNatF 2) = ofNatF 3 / ofNatF 2 := by
    rw [sub_eq_add_neg, neg_neg]
    have hsum : ofNatF (R := R) 2 / ofNatF 2 + 1 / ofNatF 2 = ofNatF 3 / ofNatF 2 := by
      rw [← add_div, ← ofNatF_one, ← ofNatF_add]
    rwa [div_self _ h2] at hsum
  rw [h1p]
  have hcos : (ofNatF 2 / ofNatF 9) * (ofNatF 3 / ofNatF 2) +
              (ofNatF 1 / ofNatF 9) * (ofNatF 3 / ofNatF 2) = (1 : R) / ofNatF 2 := by
    rw [← right_distrib, ← add_div, ← ofNatF_add, div_mul_div _ _ _ _ h9 h2]
    have hnum : ofNatF (R := R) (2 + 1) * ofNatF 3 = ofNatF 9 := by rw [← ofNatF_mul]
    rw [hnum, ← div_div _ _ _ h9 h2, div_self _ h9]
  have hsin : (1 / (ofNatF 3 * pi) + ofNatF 2 / (ofNatF 9 * s3)) * -(s3 / ofNatF 2) +
              (1 / (ofNatF 3 * pi) - 1 / (ofNatF 9 * s3)) * (s3 / ofNatF 2)
                = -((1 : R) / ofNatF 6) := by
    rw [mul_neg, OrderedField.add_comm, ← sub_eq_add_neg, ← right_distrib_sub]
    have hdiff : (1 / (ofNatF 3 * pi) - 1 / (ofNatF 9 * s3)) -
                 (1 / (ofNatF 3 * pi) + ofNatF 2 / (ofNatF 9 * s3)) = -(ofNatF 3 / (ofNatF 9 * s3)) := by
      rw [sub_eq_add_neg, sub_eq_add_neg, neg_add]
      have hre : 1 / (ofNatF 3 * pi) + -(1 / (ofNatF 9 * s3)) +
          (-(1 / (ofNatF 3 * pi)) + -(ofNatF 2 / (ofNatF 9 * s3)))
          = (1 / (ofNatF 3 * pi) + -(1 / (ofNatF 3 * pi)))
            + -(1 / (ofNatF 9 * s3) + ofNatF 2 / (ofNatF 9 * s3)) := by
        rw [neg_add]; ac_rfl
      rw [hre, add_right_neg, OrderedField.zero_add, ← add_div, ← ofNatF_one, ← ofNatF_add]
    rw [hdiff, neg_mul]
    congr 1
    have h9s3 : ofNatF (R := R) 9 * s3 ≠ 0 := by
      intro h
      have := congrArg (fun x => OrderedField.inv (ofNatF 9) * x) h
      rw [← OrderedField.mul_assoc, inv_mul_cancel _ h9, OrderedField.one_mul, mul_zero] at this
      exact hs3 this
    rw [div_mul_div _ _ _ _ h9s3 h2]
    have hden : ofNatF (R := R) 9 * s3 * ofNatF 2 = (ofNatF 3 * s3) * ofNatF 6 := by
      have h96 : ofNatF (R := R) 9 * ofNatF 2 = ofNatF 3 * ofNatF 6 := by
        rw [← ofNatF_mul, ← ofNatF_mul]
      calc ofNatF 9 * s3 * ofNatF 2
        _ = (ofNatF 9 * ofNatF 2) * s3 := mul_right_comm _ _ _
        _ = (ofNatF 3 * ofNatF 6) * s3 := by rw [h96]
        _ = (ofNatF 3 * s3) * ofNatF 6 := mul_right_comm _ _ _
    have h3s3 : ofNatF (R := R) 3 * s3 ≠ 0 := by
      intro h
      have := congrArg (fun x => OrderedField.inv (ofNatF 3) * x) h
      rw [← OrderedField.mul_assoc, inv_mul_cancel _ h3, OrderedField.one_mul, mul_zero] at this
      exact hs3 this
    rw [hden, ← div_div _ _ _ h3s3 h6, div_self _ h3s3]
  rw [OrderedField.add_assoc (ofNatF 2 / ofNatF 9 * (ofNatF 3 / ofNatF 2) +
        ofNatF 1 / ofNatF 9 * (ofNatF 3 / ofNatF 2)), hcos, hsin]
  have hhalf : (1 : R) / ofNatF 2 = ofNatF 3 / ofNatF 6 := by
    rw [ofNatF_six_eq, OrderedField.mul_comm (ofNatF 2) (ofNatF 3),
        ← div_div _ _ _ h3 h2, div_self _ h3]
  have hone3 : (1 : R) / ofNatF 3 = ofNatF 2 / ofNatF 6 := by
    rw [ofNatF_six_eq, ← div_div _ _ _ h2 h3, div_self _ h2]
  rw [hhalf, ← sub_eq_add_neg, ← sub_div, hone3]
  have h3m1 : ofNatF (R := R) 3 - 1 = ofNatF 2 := by
    rw [ofNatF_three, add_sub_cancel]
  rw [h3m1]

/-- Exact derivative factorization of the Vaaler gap `g(theta)`:
    defining the pure degree-1 trigonometric factor
      h(c, s) = (2/9)*s + (4*c - 1)/(6*pi) - 2*(c - 1)/(9*sqrt(3)),
    we prove identically for ALL `(c, s)` in any `OrderedField R`:
      vaalerGapDeriv pi s3 c s = -(2*c + 1) * vaalerH pi s3 c s. -/
def vaalerH (pi s3 c s : R) : R :=
  (ofNatF 2 / ofNatF 9) * s
  + (ofNatF 4 * c - 1) / (ofNatF 6 * pi)
  - ofNatF 2 * (c - 1) / (ofNatF 9 * s3)

theorem vaaler_gap_deriv_factorization {pi s3 c s : R}
    (hpi : pi ≠ 0) (hs3 : s3 ≠ 0) :
    vaalerGapDeriv pi s3 c s = -(ofNatF 2 * c + 1) * vaalerH pi s3 c s := by
  have h2 : ofNatF (R := R) 2 ≠ 0 := ofNatF_ne_zero (by decide)
  have h3 : ofNatF (R := R) 3 ≠ 0 := ofNatF_ne_zero (by decide)
  have h6 : ofNatF (R := R) 6 ≠ 0 := ofNatF_ne_zero (by decide)
  have h9 : ofNatF (R := R) 9 ≠ 0 := ofNatF_ne_zero (by decide)
  have h6pi : ofNatF (R := R) 6 * pi ≠ 0 := by
    intro h
    have := congrArg (fun x => OrderedField.inv (ofNatF 6) * x) h
    rw [← OrderedField.mul_assoc, inv_mul_cancel _ h6, OrderedField.one_mul, mul_zero] at this
    exact hpi this
  have h9s3 : ofNatF (R := R) 9 * s3 ≠ 0 := by
    intro h
    have := congrArg (fun x => OrderedField.inv (ofNatF 9) * x) h
    rw [← OrderedField.mul_assoc, inv_mul_cancel _ h9, OrderedField.one_mul, mul_zero] at this
    exact hs3 this
  -- Split into three independent channel identities (s-part, 1/pi-part, 1/s3-part):
  -- (1) s-part: -(2/9)*s - 2*(1/9)*(2*s*c) = -(2*c + 1) * ((2/9)*s)
  have hs_part : -(vaalerA1 * s) - ofNatF 2 * vaalerA2 * (ofNatF 2 * s * c)
      = -(ofNatF 2 * c + 1) * ((ofNatF 2 / ofNatF 9) * s) := by
    unfold vaalerA1 vaalerA2
    have h4eq : ofNatF (R := R) 2 * (ofNatF 1 / ofNatF 9) * (ofNatF 2 * s * c)
        = (ofNatF 2 * c) * ((ofNatF 2 / ofNatF 9) * s) := by
      rw [div_eq_mul_inv (ofNatF 1), div_eq_mul_inv (ofNatF 2), ofNatF_one, OrderedField.one_mul]
      ac_rfl
    rw [h4eq, neg_mul, right_distrib, OrderedField.one_mul, neg_add, sub_eq_add_neg,
        OrderedField.add_comm]
  -- (2) 1/pi-part: -1/(2*pi) - (1/(3*pi))*c - 2*(1/(3*pi))*(2*c^2 - 1) = -(2*c + 1)*((4*c - 1)/(6*pi))
  have hpi_part : -(1 / (ofNatF 2 * pi))
      - (1 / (ofNatF 3 * pi)) * c
      - ofNatF 2 * (1 / (ofNatF 3 * pi)) * (ofNatF 2 * c * c - 1)
      = -(ofNatF 2 * c + 1) * ((ofNatF 4 * c - 1) / (ofNatF 6 * pi)) := by
    have h2pi_eq : (1 : R) / (ofNatF 2 * pi) = ofNatF 3 / (ofNatF 6 * pi) := by
      have h623 : ofNatF (R := R) 6 * pi = ofNatF 3 * (ofNatF 2 * pi) := by
        have h632 : ofNatF (R := R) 6 = ofNatF 3 * ofNatF 2 := by rw [← ofNatF_mul]
        rw [h632, OrderedField.mul_assoc]
      have h2pi : ofNatF (R := R) 2 * pi ≠ 0 := by
        intro h
        have := congrArg (fun x => OrderedField.inv (ofNatF 2) * x) h
        rw [← OrderedField.mul_assoc, inv_mul_cancel _ h2, OrderedField.one_mul, mul_zero] at this
        exact hpi this
      rw [h623, ← div_div _ _ _ h3 h2pi, div_self _ h3]
    have h3pi_eq : (1 : R) / (ofNatF 3 * pi) = ofNatF 2 / (ofNatF 6 * pi) := by
      have h623 : ofNatF (R := R) 6 * pi = ofNatF 2 * (ofNatF 3 * pi) := by
        have h623' : ofNatF (R := R) 6 = ofNatF 2 * ofNatF 3 := by rw [← ofNatF_mul]
        rw [h623', OrderedField.mul_assoc]
      have h3pi : ofNatF (R := R) 3 * pi ≠ 0 := by
        intro h
        have := congrArg (fun x => OrderedField.inv (ofNatF 3) * x) h
        rw [← OrderedField.mul_assoc, inv_mul_cancel _ h3, OrderedField.one_mul, mul_zero] at this
        exact hpi this
      rw [h623, ← div_div _ _ _ h2 h3pi, div_self _ h2]
    rw [h2pi_eq, h3pi_eq]
    -- Clear denominator 6*pi on both sides
    have hnum : -(ofNatF (R := R) 3) - ofNatF 2 * c - ofNatF 2 * ofNatF 2 * (ofNatF 2 * c * c - 1)
        = -(ofNatF 2 * c + 1) * (ofNatF 4 * c - 1) := by
      have h4 : ofNatF (R := R) 2 * ofNatF 2 = ofNatF 4 := by rw [← ofNatF_mul]
      have h8 : ofNatF (R := R) 4 * ofNatF 2 = ofNatF 8 := by rw [← ofNatF_mul]
      have h8' : ofNatF (R := R) 2 * ofNatF 4 = ofNatF 8 := by rw [← ofNatF_mul]
      have h8cc : ofNatF 4 * (ofNatF 2 * c * c) = ofNatF 8 * c * c := by
        rw [← h8]; ac_rfl
      rw [h4, left_distrib_sub, mul_one, h8cc]
      rw [neg_mul, right_distrib, left_distrib_sub, left_distrib_sub, mul_one, OrderedField.one_mul]
      have e1 : ofNatF 2 * c * (ofNatF 4 * c) = ofNatF 8 * c * c := by
        rw [← h8']; ac_rfl
      rw [e1]
      -- LHS: -3 - 2c - (8c^2 - 4) = -8c^2 - 2c + 1
      -- RHS: -(8c^2 - 2c + 4c - 1) = -8c^2 - 2c + 1
      have h34 : -(ofNatF (R := R) 3) + ofNatF 4 = 1 := by
        have h4eq : ofNatF (R := R) 4 = ofNatF 3 + 1 := rfl
        rw [h4eq, ← OrderedField.add_assoc, OrderedField.add_left_neg, OrderedField.zero_add]
      have h42 : -(ofNatF 2 * c) + ofNatF 4 * c = ofNatF 2 * c := by
        have h4eq : ofNatF (R := R) 4 = ofNatF 2 + ofNatF 2 := by rw [← ofNatF_add]
        rw [h4eq, right_distrib, ← OrderedField.add_assoc, OrderedField.add_left_neg, OrderedField.zero_add]
      simp only [sub_eq_add_neg, neg_add, neg_neg]
      have hL : -(ofNatF 3) + -(ofNatF 2 * c) + (-(ofNatF 8 * c * c) + ofNatF 4)
          = -(ofNatF 8 * c * c) + -(ofNatF 2 * c) + (-(ofNatF 3) + ofNatF 4) := by ac_rfl
      have hR : -(ofNatF 8 * c * c) + ofNatF 2 * c + (-(ofNatF 4 * c) + 1)
          = -(ofNatF 8 * c * c) + -(-(ofNatF 2 * c) + ofNatF 4 * c) + 1 := by
        rw [neg_add, neg_neg]; ac_rfl
      rw [mul_one, hL, hR, h34, h42]
    have hmul_inv := congrArg (fun x => x * OrderedField.inv (ofNatF 6 * pi)) hnum
    have hL_split : (-(ofNatF 3) - ofNatF 2 * c - ofNatF 2 * ofNatF 2 * (ofNatF 2 * c * c - 1))
        * OrderedField.inv (ofNatF 6 * pi)
        = -(ofNatF 3 / (ofNatF 6 * pi))
          - ofNatF 2 / (ofNatF 6 * pi) * c
          - ofNatF 2 * (ofNatF 2 / (ofNatF 6 * pi)) * (ofNatF 2 * c * c - 1) := by
      rw [right_distrib_sub, right_distrib_sub, neg_mul, ← div_eq_mul_inv (ofNatF 3)]
      congr 1; congr 1
      · rw [div_eq_mul_inv]; ac_rfl
      · rw [div_eq_mul_inv]; ac_rfl
    have hR_split : (-(ofNatF 2 * c + 1) * (ofNatF 4 * c - 1)) * OrderedField.inv (ofNatF 6 * pi)
        = -(ofNatF 2 * c + 1) * ((ofNatF 4 * c - 1) / (ofNatF 6 * pi)) := by
      rw [div_eq_mul_inv, OrderedField.mul_assoc]
    rw [hL_split, hR_split] at hmul_inv
    exact hmul_inv
  -- (3) 1/s3-part: -(2/(9*s3))*c + 2*(1/(9*s3))*(2*c^2 - 1) = (2*c + 1)*(2*(c - 1)/(9*s3))
  have hs3_part : -((ofNatF 2 / (ofNatF 9 * s3)) * c)
      + ofNatF 2 * (1 / (ofNatF 9 * s3)) * (ofNatF 2 * c * c - 1)
      = -(ofNatF 2 * c + 1) * (-(ofNatF 2 * (c - 1) / (ofNatF 9 * s3))) := by
    have hnum : -(ofNatF (R := R) 2 * c) + ofNatF 2 * (ofNatF 2 * c * c - 1)
        = (ofNatF 2 * c + 1) * (ofNatF 2 * (c - 1)) := by
      have h4 : ofNatF (R := R) 2 * ofNatF 2 = ofNatF 4 := by rw [← ofNatF_mul]
      have h4cc : ofNatF 2 * (ofNatF 2 * c * c) = ofNatF 4 * c * c := by
        rw [← h4]; ac_rfl
      rw [left_distrib_sub, mul_one, h4cc]
      rw [left_distrib_sub, mul_one, right_distrib, left_distrib_sub, OrderedField.one_mul]
      have e1 : ofNatF 2 * c * (ofNatF 2 * c) = ofNatF 4 * c * c := by
        rw [← h4]; ac_rfl
      have e2 : ofNatF 2 * c * ofNatF 2 = ofNatF 4 * c := by
        rw [← h4]; ac_rfl
      rw [e1, e2]
      have h24 : -(ofNatF 4 * c) + ofNatF 2 * c = -(ofNatF 2 * c) := by
        have h4eq : ofNatF (R := R) 4 = ofNatF 2 + ofNatF 2 := by rw [← ofNatF_add]
        rw [h4eq, right_distrib, neg_add, OrderedField.add_assoc, OrderedField.add_left_neg, add_zero]
      simp only [sub_eq_add_neg]
      have hR : ofNatF 4 * c * c + -(ofNatF 4 * c) + (ofNatF 2 * c + -(ofNatF 2))
          = ofNatF 4 * c * c + (-(ofNatF 4 * c) + ofNatF 2 * c) + -(ofNatF 2) := by ac_rfl
      rw [hR, h24]; ac_rfl
    have hmul_inv := congrArg (fun x => x * OrderedField.inv (ofNatF 9 * s3)) hnum
    rw [right_distrib, neg_mul] at hmul_inv
    have eL1 : (ofNatF 2 * c) * OrderedField.inv (ofNatF 9 * s3) = ofNatF 2 / (ofNatF 9 * s3) * c := by
      rw [div_eq_mul_inv, mul_right_comm]
    have eL2 : ofNatF 2 * (ofNatF 2 * c * c - 1) * OrderedField.inv (ofNatF 9 * s3)
        = ofNatF 2 * (1 / (ofNatF 9 * s3)) * (ofNatF 2 * c * c - 1) := by
      rw [div_eq_mul_inv, OrderedField.one_mul]; ac_rfl
    have eR : (ofNatF 2 * c + 1) * (ofNatF 2 * (c - 1)) * OrderedField.inv (ofNatF 9 * s3)
        = (ofNatF 2 * c + 1) * (ofNatF 2 * (c - 1) / (ofNatF 9 * s3)) := by
      rw [div_eq_mul_inv, OrderedField.mul_assoc]
    rw [neg_mul_neg, ← eR, ← hmul_inv, eL1, eL2]
  -- Sum the three channels to get vaalerGapDeriv = -(2*c + 1) * vaalerH
  unfold vaalerGapDeriv vaalerH vaalerB1 vaalerB2
  rw [left_distrib_sub (-(ofNatF 2 * c + 1)), OrderedField.left_distrib (-(ofNatF 2 * c + 1)),
      sub_eq_add_neg (-(ofNatF 2 * c + 1) * _ + _),
      ← mul_neg (-(ofNatF 2 * c + 1)), ← hs_part, ← hpi_part, ← hs3_part]
  rw [right_distrib (1 / (ofNatF 3 * pi)), left_distrib_sub (ofNatF 2),
      right_distrib_sub (ofNatF 2 * (1 / (ofNatF 3 * pi)))]
  simp only [sub_eq_add_neg, neg_add, neg_neg]
  ac_rfl

/-- Corollary: `vaalerGapDeriv(pi, s3, c, s) = 0` whenever `2 * c + 1 = 0`
    (covering both touch nodes `theta = 2*pi/3` and `theta = 4*pi/3`). -/
theorem vaaler_deriv_zero_at_touch_nodes {pi s3 c s : R}
    (hpi : pi ≠ 0) (hs3 : s3 ≠ 0) (hc : ofNatF 2 * c + 1 = 0) :
    vaalerGapDeriv pi s3 c s = 0 := by
  rw [vaaler_gap_deriv_factorization hpi hs3, hc, neg_zero, zero_mul]

/-- Calculus bridge interface for the global degree-2 Vaaler trigonometric
    minorant inequality `P_2(x) <= {x}` on `(0, 2*pi)` (aligned with Pushnitski's
    `{-theta/(2*pi)} = (2*pi - theta)/(2*pi)`).
    Records only standard elementary monotonicity of a differentiable function
    `g` on closed intervals (`g' <= 0 => antitone`, `g' >= 0 => monotone`) and
    the two simple roots `th1 in (2*pi/3, 4*pi/3)`, `th2 in (4*pi/3, 2*pi)` of
    the pure degree-1 cosine wave `vaalerH(cos theta, sin theta)`. -/
structure VaalerGlobalEnv (R : Type) [OrderedField R] where
  pi : R
  s3 : R
  hpi_pos : (0 : R) < pi
  hs3_pos : (0 : R) < s3
  cosF : R → R
  sinF : R → R
  th1 : R
  th2 : R
  hth1_lo : ofNatF 2 * pi / ofNatF 3 ≤ th1
  hth1_hi : th1 ≤ ofNatF 4 * pi / ofNatF 3
  hth2_lo : ofNatF 4 * pi / ofNatF 3 ≤ th2
  hth2_hi : th2 ≤ ofNatF 2 * pi
  /-- Exact trig values at the touch/endpoint nodes `2*pi/3`, `4*pi/3`, `2*pi`. -/
  cos_2pi3 : cosF (ofNatF 2 * pi / ofNatF 3) = -(1 / ofNatF 2)
  sin_2pi3 : sinF (ofNatF 2 * pi / ofNatF 3) = s3 / ofNatF 2
  cos_4pi3 : cosF (ofNatF 4 * pi / ofNatF 3) = -(1 / ofNatF 2)
  sin_4pi3 : sinF (ofNatF 4 * pi / ofNatF 3) = -(s3 / ofNatF 2)
  cos_2pi : cosF (ofNatF 2 * pi) = 1
  sin_2pi : sinF (ofNatF 2 * pi) = 0
  /-- Sign of `2*cos(theta) + 1` on the three standard arcs of `(0, 2*pi)`. -/
  two_cos_pos_1 : ∀ th, (0 : R) ≤ th → th ≤ ofNatF 2 * pi / ofNatF 3 →
    (0 : R) ≤ ofNatF 2 * cosF th + 1
  two_cos_neg_2 : ∀ th, ofNatF 2 * pi / ofNatF 3 ≤ th → th ≤ ofNatF 4 * pi / ofNatF 3 →
    ofNatF 2 * cosF th + 1 ≤ 0
  two_cos_pos_3 : ∀ th, ofNatF 4 * pi / ofNatF 3 ≤ th → th ≤ ofNatF 2 * pi →
    (0 : R) ≤ ofNatF 2 * cosF th + 1
  /-- Sign of the degree-1 wave `vaalerH(cos theta, sin theta)` relative to its two zeros `th1, th2`. -/
  h_nonneg_1 : ∀ th, (0 : R) ≤ th → th ≤ th1 →
    (0 : R) ≤ vaalerH pi s3 (cosF th) (sinF th)
  h_nonpos_2 : ∀ th, th1 ≤ th → th ≤ th2 →
    vaalerH pi s3 (cosF th) (sinF th) ≤ 0
  h_nonneg_3 : ∀ th, th2 ≤ th → th ≤ ofNatF 2 * pi →
    (0 : R) ≤ vaalerH pi s3 (cosF th) (sinF th)
  /-- Elementary interval monotonicity from derivative sign (`g' <= 0` antitone, `g' >= 0` monotone). -/
  antitone_of_deriv_nonpos : ∀ a b, a ≤ b →
    (∀ th, a ≤ th → th ≤ b → vaalerGapDeriv pi s3 (cosF th) (sinF th) ≤ 0) →
    ((ofNatF 2 * pi - b) / (ofNatF 2 * pi) -
      vaalerMinorant pi s3 (cosF b) (sinF b)
        (ofNatF 2 * cosF b * cosF b - 1) (ofNatF 2 * sinF b * cosF b))
    ≤ ((ofNatF 2 * pi - a) / (ofNatF 2 * pi) -
      vaalerMinorant pi s3 (cosF a) (sinF a)
        (ofNatF 2 * cosF a * cosF a - 1) (ofNatF 2 * sinF a * cosF a))
  monotone_of_deriv_nonneg : ∀ a b, a ≤ b →
    (∀ th, a ≤ th → th ≤ b → (0 : R) ≤ vaalerGapDeriv pi s3 (cosF th) (sinF th)) →
    ((ofNatF 2 * pi - a) / (ofNatF 2 * pi) -
      vaalerMinorant pi s3 (cosF a) (sinF a)
        (ofNatF 2 * cosF a * cosF a - 1) (ofNatF 2 * sinF a * cosF a))
    ≤ ((ofNatF 2 * pi - b) / (ofNatF 2 * pi) -
      vaalerMinorant pi s3 (cosF b) (sinF b)
        (ofNatF 2 * cosF b * cosF b - 1) (ofNatF 2 * sinF b * cosF b))

/-- Exact Vaaler gap function `g(theta) = (2*pi - theta)/(2*pi) - vaalerMinorant(theta)`. -/
def vaalerGap (E : VaalerGlobalEnv R) (th : R) : R :=
  (ofNatF 2 * E.pi - th) / (ofNatF 2 * E.pi)
  - vaalerMinorant E.pi E.s3 (E.cosF th) (E.sinF th)
      (ofNatF 2 * E.cosF th * E.cosF th - 1) (ofNatF 2 * E.sinF th * E.cosF th)

/-- **Conditional Global Degree-2 Vaaler Trigonometric Minorant (`P_2(x) <= {x}`):**
    Conditional on an environment `E : VaalerGlobalEnv R` (which packages the analytic
    trigonometric zero locations `th1, th2`, sign pattern of `vaalerH`, and interval
    monotonicity from derivative sign), proves that for every `theta` in `[0, 2*pi]`,
      a_1*(1 - cos theta) + a_2*(1 - cos 2*theta) + b_1*sin theta + b_2*sin 2*theta
        <= (2*pi - theta) / (2*pi),
    using our unconditional algebraic factorization `g'(theta) = -(2*cos theta + 1) * h(theta)`
    and exact zeros `g(2*pi/3) = g(4*pi/3) = g(2*pi) = 0`.
    NOTE: No instance of `VaalerGlobalEnv` is constructed inside this zero-Mathlib Lean package;
    the unconditional real-analytic proof of the global minorant is given in Theorem 2
    of the accompanying manuscript (`paper.md`). -/
theorem vaaler_n2_global_minorant (E : VaalerGlobalEnv R) (th : R)
    (hlo : (0 : R) ≤ th) (hhi : th ≤ ofNatF 2 * E.pi) :
    vaalerMinorant E.pi E.s3 (E.cosF th) (E.sinF th)
      (ofNatF 2 * E.cosF th * E.cosF th - 1) (ofNatF 2 * E.sinF th * E.cosF th)
    ≤ (ofNatF 2 * E.pi - th) / (ofNatF 2 * E.pi) := by
  apply le_of_sub_nonneg
  change (0 : R) ≤ vaalerGap E th
  have hpi_ne : E.pi ≠ 0 := ne_zero_of_pos E.hpi_pos
  have hs3_ne : E.s3 ≠ 0 := ne_zero_of_pos E.hs3_pos
  have h2ne : ofNatF (R := R) 2 ≠ 0 := ofNatF_ne_zero (by decide)
  have h3ne : ofNatF (R := R) 3 ≠ 0 := ofNatF_ne_zero (by decide)
  have h2pi_ne : ofNatF (R := R) 2 * E.pi ≠ 0 :=
    ne_zero_of_pos (mul_pos (ofNatF_pos (by decide)) E.hpi_pos)
  -- Helper: double-angle identities at the three nodes
  have h2half : ofNatF (R := R) 2 * (1 / ofNatF 2) = 1 := by
    rw [div_eq_mul_inv, OrderedField.one_mul, OrderedField.mul_inv_cancel _ h2ne]
  have hc2_neg_half : ofNatF 2 * (-(1 / ofNatF (R := R) 2)) * (-(1 / ofNatF 2)) - 1 = -(1 / ofNatF 2) := by
    rw [mul_neg (ofNatF 2), neg_mul_neg, h2half, OrderedField.one_mul]
    have hdiff : (1 : R) / ofNatF 2 - ofNatF 2 / ofNatF 2 = -(1 / ofNatF 2) := by
      rw [← sub_div]
      have h1m2 : (1 : R) - ofNatF 2 = -1 := by
        rw [ofNatF_two, sub_eq_add_neg, neg_add, ← OrderedField.add_assoc, add_right_neg, OrderedField.zero_add]
      rw [h1m2, neg_div]
    rwa [div_self _ h2ne] at hdiff
  have hs2_2pi3 : ofNatF 2 * (E.s3 / ofNatF 2) * (-(1 / ofNatF 2)) = -(E.s3 / ofNatF 2) := by
    rw [mul_neg]
    congr 1
    have hre : ofNatF 2 * (E.s3 / ofNatF 2) * (1 / ofNatF 2) = (ofNatF 2 * (1 / ofNatF 2)) * (E.s3 / ofNatF 2) := by ac_rfl
    rw [hre, h2half, OrderedField.one_mul]
  have hs2_4pi3 : ofNatF 2 * (-(E.s3 / ofNatF 2)) * (-(1 / ofNatF 2)) = E.s3 / ofNatF 2 := by
    rw [mul_neg (ofNatF 2), neg_mul_neg]
    have hre : ofNatF 2 * (E.s3 / ofNatF 2) * (1 / ofNatF 2) = (ofNatF 2 * (1 / ofNatF 2)) * (E.s3 / ofNatF 2) := by ac_rfl
    rw [hre, h2half, OrderedField.one_mul]
  -- Exact zeros of g at 2*pi/3, 4*pi/3, and 2*pi
  have hg_2pi3 : vaalerGap E (ofNatF 2 * E.pi / ofNatF 3) = 0 := by
    unfold vaalerGap
    rw [E.cos_2pi3, E.sin_2pi3, hc2_neg_half, hs2_2pi3, vaaler_node_two_thirds_pi hpi_ne hs3_ne]
    have hfrac : (ofNatF 2 * E.pi - ofNatF 2 * E.pi / ofNatF 3) / (ofNatF 2 * E.pi)
        = ofNatF 2 / ofNatF 3 := by
      have hdiv1 : (ofNatF 2 * E.pi / ofNatF 3) / (ofNatF 2 * E.pi) = 1 / ofNatF 3 := by
        rw [div_eq_mul_inv (ofNatF 2 * E.pi / ofNatF 3), div_eq_mul_inv (ofNatF 2 * E.pi),
            div_eq_mul_inv (1 : R), OrderedField.one_mul]
        have hre : ofNatF 2 * E.pi * OrderedField.inv (ofNatF 3) * OrderedField.inv (ofNatF 2 * E.pi)
            = (ofNatF 2 * E.pi * OrderedField.inv (ofNatF 2 * E.pi)) * OrderedField.inv (ofNatF 3) := by ac_rfl
        rw [hre, OrderedField.mul_inv_cancel _ h2pi_ne, OrderedField.one_mul]
      rw [sub_div, div_self _ h2pi_ne, hdiv1]
      have hdiff : ofNatF (R := R) 3 / ofNatF 3 - 1 / ofNatF 3 = ofNatF 2 / ofNatF 3 := by
        rw [← sub_div, ofNatF_three, add_sub_cancel]
      rwa [div_self _ h3ne] at hdiff
    rw [hfrac, sub_self]
  have hg_4pi3 : vaalerGap E (ofNatF 4 * E.pi / ofNatF 3) = 0 := by
    unfold vaalerGap
    rw [E.cos_4pi3, E.sin_4pi3, hc2_neg_half, hs2_4pi3, vaaler_node_four_thirds_pi hpi_ne hs3_ne]
    have hfrac : (ofNatF 2 * E.pi - ofNatF 4 * E.pi / ofNatF 3) / (ofNatF 2 * E.pi)
        = 1 / ofNatF 3 := by
      have h42 : ofNatF (R := R) 4 * E.pi = ofNatF 2 * (ofNatF 2 * E.pi) := by
        have h42' : ofNatF (R := R) 4 = ofNatF 2 * ofNatF 2 := by rw [← ofNatF_mul]
        rw [h42', OrderedField.mul_assoc]
      have hdiv2 : (ofNatF 4 * E.pi / ofNatF 3) / (ofNatF 2 * E.pi) = ofNatF 2 / ofNatF 3 := by
        rw [h42, div_eq_mul_inv (ofNatF 2 * _ / _), div_eq_mul_inv (ofNatF 2 * _),
            div_eq_mul_inv (ofNatF 2)]
        have hre : ofNatF 2 * (ofNatF 2 * E.pi) * OrderedField.inv (ofNatF 3) * OrderedField.inv (ofNatF 2 * E.pi)
            = (ofNatF 2 * E.pi * OrderedField.inv (ofNatF 2 * E.pi)) * (ofNatF 2 * OrderedField.inv (ofNatF 3)) := by ac_rfl
        rw [hre, OrderedField.mul_inv_cancel _ h2pi_ne, OrderedField.one_mul]
      rw [sub_div, div_self _ h2pi_ne, hdiv2]
      have hdiff : ofNatF (R := R) 3 / ofNatF 3 - ofNatF 2 / ofNatF 3 = 1 / ofNatF 3 := by
        rw [← sub_div, ofNatF_three, OrderedField.add_comm (ofNatF 2), add_sub_cancel]
      rwa [div_self _ h3ne] at hdiff
    rw [hfrac, sub_self]
  have hg_2pi : vaalerGap E (ofNatF 2 * E.pi) = 0 := by
    unfold vaalerGap
    rw [sub_self, zero_div, E.cos_2pi, E.sin_2pi]
    have hc2_1 : ofNatF (R := R) 2 * 1 * 1 - 1 = 1 := by
      rw [mul_one, mul_one, ofNatF_two, add_sub_cancel]
    have hs2_0 : ofNatF (R := R) 2 * 0 * 1 = 0 := by rw [mul_zero, zero_mul]
    rw [hc2_1, hs2_0, vaaler_node_zero, sub_self]
  -- Helper lemmas for signs of products
  have prod_nonpos_of_nn_nn : ∀ a b : R, (0 : R) ≤ a → (0 : R) ≤ b → -(a) * b ≤ 0 := by
    intro a b ha hb
    rw [neg_mul]
    have h0 := neg_le_neg (OrderedField.mul_nonneg ha hb)
    rwa [neg_zero] at h0
  have prod_nonneg_of_np_nn : ∀ a b : R, a ≤ 0 → (0 : R) ≤ b → (0 : R) ≤ -(a) * b := by
    intro a b ha hb
    exact OrderedField.mul_nonneg (neg_nonneg_of_nonpos ha) hb
  have prod_nonpos_of_np_np : ∀ a b : R, a ≤ 0 → b ≤ 0 → -(a) * b ≤ 0 := by
    intro a b ha hb
    have h := OrderedField.mul_nonneg (neg_nonneg_of_nonpos ha) (neg_nonneg_of_nonpos hb)
    rw [mul_neg] at h
    have h0 := neg_le_neg h
    rwa [neg_neg, neg_zero] at h0
  have prod_nonneg_of_nn_np : ∀ a b : R, (0 : R) ≤ a → b ≤ 0 → (0 : R) ≤ -(a) * b := by
    intro a b ha hb
    have h := OrderedField.mul_nonneg ha (neg_nonneg_of_nonpos hb)
    rwa [mul_neg, ← neg_mul] at h
  -- Case split across the 5 monotone arcs:
  -- [0, 2pi/3], [2pi/3, th1], [th1, 4pi/3], [4pi/3, th2], [th2, 2pi]
  rcases OrderedField.le_total th (ofNatF 2 * E.pi / ofNatF 3) with h1 | h1
  · -- Arc 1: th in [0, 2pi/3], g' <= 0 => g(2pi/3) <= g(th), so 0 <= g(th)
    rw [← hg_2pi3]
    apply E.antitone_of_deriv_nonpos th (ofNatF 2 * E.pi / ofNatF 3) h1
    intro t ht1 ht2
    rw [vaaler_gap_deriv_factorization hpi_ne hs3_ne]
    exact prod_nonpos_of_nn_nn _ _
      (E.two_cos_pos_1 t (OrderedField.le_trans hlo ht1) ht2)
      (E.h_nonneg_1 t (OrderedField.le_trans hlo ht1) (OrderedField.le_trans ht2 E.hth1_lo))
  · rcases OrderedField.le_total th E.th1 with h2 | h2
    · -- Arc 2: th in [2pi/3, th1], g' >= 0 => g(2pi/3) <= g(th), so 0 <= g(th)
      rw [← hg_2pi3]
      apply E.monotone_of_deriv_nonneg (ofNatF 2 * E.pi / ofNatF 3) th h1
      intro t ht1 ht2
      rw [vaaler_gap_deriv_factorization hpi_ne hs3_ne]
      exact prod_nonneg_of_np_nn _ _
        (E.two_cos_neg_2 t ht1 (OrderedField.le_trans (OrderedField.le_trans ht2 h2) E.hth1_hi))
        (E.h_nonneg_1 t
          (OrderedField.le_trans
            (div_nonneg (OrderedField.mul_nonneg (ofNatF_nonneg 2) (le_of_lt E.hpi_pos)) (ofNatF_pos (by decide)))
            ht1)
          (OrderedField.le_trans ht2 h2))
    · rcases OrderedField.le_total th (ofNatF 4 * E.pi / ofNatF 3) with h3 | h3
      · -- Arc 3: th in [th1, 4pi/3], g' <= 0 => g(4pi/3) <= g(th), so 0 <= g(th)
        rw [← hg_4pi3]
        apply E.antitone_of_deriv_nonpos th (ofNatF 4 * E.pi / ofNatF 3) h3
        intro t ht1 ht2
        rw [vaaler_gap_deriv_factorization hpi_ne hs3_ne]
        exact prod_nonpos_of_np_np _ _
          (E.two_cos_neg_2 t (OrderedField.le_trans E.hth1_lo (OrderedField.le_trans h2 ht1)) ht2)
          (E.h_nonpos_2 t (OrderedField.le_trans h2 ht1) (OrderedField.le_trans ht2 E.hth2_lo))
      · rcases OrderedField.le_total th E.th2 with h4 | h4
        · -- Arc 4: th in [4pi/3, th2], g' >= 0 => g(4pi/3) <= g(th), so 0 <= g(th)
          rw [← hg_4pi3]
          apply E.monotone_of_deriv_nonneg (ofNatF 4 * E.pi / ofNatF 3) th h3
          intro t ht1 ht2
          rw [vaaler_gap_deriv_factorization hpi_ne hs3_ne]
          exact prod_nonneg_of_nn_np _ _
            (E.two_cos_pos_3 t ht1 (OrderedField.le_trans (OrderedField.le_trans ht2 h4) E.hth2_hi))
            (E.h_nonpos_2 t (OrderedField.le_trans E.hth1_hi ht1) (OrderedField.le_trans ht2 h4))
        · -- Arc 5: th in [th2, 2pi], g' <= 0 => g(2pi) <= g(th), so 0 <= g(th)
          rw [← hg_2pi]
          apply E.antitone_of_deriv_nonpos th (ofNatF 2 * E.pi) hhi
          intro t ht1 ht2
          rw [vaaler_gap_deriv_factorization hpi_ne hs3_ne]
          exact prod_nonpos_of_nn_nn _ _
            (E.two_cos_pos_3 t (OrderedField.le_trans E.hth2_lo (OrderedField.le_trans h4 ht1)) ht2)
            (E.h_nonneg_3 t (OrderedField.le_trans h4 ht1) ht2)

/-- Euclidean weight bound `W <= a + b` whenever `W >= 0`, `a >= 0`, `b >= 0`,
    and `W^2 = a^2 + b^2`. -/
theorem vaaler_weight_le_sum {a b W : R} (ha : (0 : R) ≤ a) (hb : (0 : R) ≤ b)
    (hW : (0 : R) ≤ W) (hsq : W * W = a * a + b * b) : W ≤ a + b := by
  apply le_of_sq_le_sq hW (add_nonneg ha hb)
  rw [hsq, right_distrib, OrderedField.left_distrib, OrderedField.left_distrib,
      OrderedField.mul_comm b a]
  have h2ab : (0 : R) ≤ a * b + a * b :=
    add_nonneg (OrderedField.mul_nonneg ha hb) (OrderedField.mul_nonneg ha hb)
  have hre : a * a + a * b + (a * b + b * b) = (a * a + b * b) + (a * b + a * b) := by ac_rfl
  rw [hre]
  have hle := OrderedField.add_le_add_left 0 (a * b + a * b) (a * a + b * b) h2ab
  rwa [add_zero] at hle

end VaalerN2

end PolyaSTBS
