# Provenance

This file records how the manuscript and accompanying artifacts were produced. Numerical checks and figures can be reproduced from `code/`, and the conditional algebraic formalization from `lean/`.

## Timeline

| Date | Step |
|:--|:--|
| 2026-12-19 | Initial manuscript (Version 1.0), companion introduction, publication figures, 25-point C++17 unit-ball sanity check (`d = 2..6`), and standalone zero-Mathlib Lean 4 (`v4.36.0`) conditional algebraic assembly (`PolyaConvexAllDim`, 2,110 lines, zero `sorry`, `leanchecker` exit `0`). |
| 2026-12-19 | Version 1.0.1 stamped the Zenodo DOI (`10.5281/zenodo.25422489`) and bibliographic metadata. |
| 2026-12-26 | Retrospective independent AI proof review identified two gaps in the Version 1.0.1 arguments: (i) the essential-spectrum phase lift and energy smoothness of the spectral shift function along the delta-shell coupling path in Theorem 1 (along with an antilinear-first-slot sign slip in Step 1), and (ii) the Gaussian derivative rate, non-trapping exterior lift, frame recomputation, and iteration dependence in Lemma 3. |
| 2026-12-26 | Version 1.1 drafted with full unconditional repairs to Theorem 1 (uniform forbidden-arc form comparison, holomorphic functional calculus, Yafaev 2007 Theorem 2.6 and Corollary 2.7 `L^1` stability at resolvent power `m > d + 2`, and boundary resolvent-power trace smoothness of the `m`-th derivative of the spectral shift function) and Lemma 3 (pointwise application of Gell-Redman and Ingremeau 2019 Proposition 3.3 on transverse rays only, time reversal `S* = J S J` avoiding iteration for `p = 2`, explicitly normalized rotational-cap frame, dominated convergence on bounded impact sets, and angular integration by parts plus a compact cutoff lift and non-trapping resolvent estimate on missing lines). All theorem statements remain unchanged and unconditional. |

## Scope and not done

- No human referee has examined the proof.
- The Lean 4 package certifies only the conditional algebraic assembly from the five named analytic inputs proved in `paper.md`; the PDE, scattering, and spectral shift theorems themselves are proved analytically in `paper.md` rather than inside Lean.
- The C++17 unit-ball calculation is a double-precision constants-and-sign sanity check on spheres, not an interval certificate and not evidence for general non-spherical domains.
- Theorem A is strictly non-effective with an `o(k^{d-1})` remainder; no explicit `K_0(Omega)` is claimed.

## Authorship

Michaël Perreault is the sole named author and directs the work. The use of AI tools under that direction is disclosed in the `Use of AI` section of `paper.md`.
