# PolyaConvexAllDim (Lean 4 Formal Algebraic Assembly)

Standalone, zero-Mathlib Lean 4 (`v4.36.0`) formalization verifying the
conditional algebraic assembly of Theorem A in *Asymptotic Dirichlet Polya
Inequality for Strictly Convex Domains in All Dimensions via Exterior
Scattering and Vaaler Minorants*.

## Scope Boundary

- **Machine-checked in Lean 4:** ordered-field arithmetic and exact rationals
  (`OrderedField.lean`), exact degree-2 Vaaler minorant algebra and derivative
  factorization (`VaalerN2.lean`; `vaaler_n2_global_minorant` is conditional on
  the uninstantiated hypothesis structure `VaalerGlobalEnv`), exact finite-mode
  scattering-trace reduction and boundary-surplus cancellation
  `W + B - 4(2/9 + 1/9) B = W - (1/3) B` (`PushnitskiSTBS.lean`), the
  epsilon-threshold `o(k^{d-1})` conditional assembly of both parts of
  Theorem A parametrized by an abstract exponent `dim >= 2` (with arbitrary
  `b1`, `b2`), and a constructive `ExactRat.Q` satisfiability witness showing
  the hypothesis bundle is non-vacuous (`AssemblyAllDim.lean`).
- **Proved analytically in `paper.md` (unformalized in Lean):** inside-outside
  spectral duality (Theorem 1), unconditional real-analytic positivity of the
  Vaaler gap (Theorem 2), classical two-term exterior scattering-phase
  asymptotics (Theorem 3), and coherent-state scattering-matrix trace
  asymptotics for `p = 1, 2` (Lemmas 1-3, adapting Gell-Redman and Ingremeau's
  Proposition 4.1 framework).

## Build and Verification

```bash
lake clean && lake build
lake env lean AxiomsCheck.lean
lake env leanchecker PolyaConvexAllDim
```

All 9 exported theorems depend only on standard Lean 4 kernel axioms
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry` and zero
`native_decide`. Archived outputs are in `axioms_check.txt` and `leanchecker.txt`.
