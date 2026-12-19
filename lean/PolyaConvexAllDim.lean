import PolyaSTBS.OrderedField
import PolyaSTBS.VaalerN2
import PolyaSTBS.PushnitskiSTBS
import PolyaSTBS.AssemblyAllDim

/-!
# PolyaConvexAllDim

Root module for the standalone zero-Mathlib Lean 4 (`v4.36.0`) conditional
algebraic assembly accompanying *Asymptotic Dirichlet Polya Inequality for
Strictly Convex Domains in All Dimensions via Exterior Scattering and Vaaler
Minorants* (`paper.md`).

## Modules

1. `PolyaSTBS.OrderedField` - Standalone ordered-field foundation and exact
   rational model `ExactRat.Q` (zero external dependencies).
2. `PolyaSTBS.VaalerN2` - Exact degree-2 Vaaler trigonometric minorant
   coefficients (`a_1 = 2/9`, `a_2 = 1/9`), surplus `-1/3`, touch-node
   evaluations, derivative zero factorization, and conditional global minorant.
3. `PolyaSTBS.PushnitskiSTBS` - Abstract inside-outside duality plus Vaaler
   degree-2 reduction, exact remainder decomposition
   `W + B - 4(a_1 + a_2) B = W - (1/3) B`, and master budget closure.
4. `PolyaSTBS.AssemblyAllDim` - Certified **non-effective, all-dimension
   (`d >= 2`)** conditional algebraic assembly of Theorem A:
   `theorem_A_all_dim_one_sided_weyl` (`N_D <= W_d - (1/3) B_d + o(k^{d-1})`)
   and `theorem_A_all_dim_strict_polya` (`exists K_0 > 0, forall k >= K_0, N_D < W_d`),
   plus a constructive `ExactRat.Q` satisfiability witness for all `d >= 2`.

## Scope Guardrail

This package machine-checks the **conditional algebraic assembly** from the
unformalized analytic hypotheses bundled in `AllDimTheoremAInputs` (inside-outside
duality, degree-2 Vaaler summation, classical two-term exterior scattering-phase
asymptotics, and classical scattering-matrix trace asymptotics for `p = 1, 2`).
It does not formalize the analytic PDE or scattering theorems proved in `paper.md`.
-/
