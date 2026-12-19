import PolyaConvexAllDim

/-!
# Axiom Audit for PolyaConvexAllDim

Verifies that every exported theorem in the standalone all-dimension (`d >= 2`)
Theorem A conditional algebraic assembly depends ONLY on standard Lean 4 kernel
axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorryAx` and
zero custom axioms.
-/

#print axioms PolyaSTBS.vaaler_surplus_coeff
#print axioms PolyaSTBS.vaaler_gap_deriv_factorization
#print axioms PolyaSTBS.vaaler_deriv_zero_at_touch_nodes
#print axioms PolyaSTBS.vaaler_n2_global_minorant
#print axioms PolyaSTBS.pushnitski_vaaler_n2_bound
#print axioms PolyaSTBS.stbs_n2_exact_decomposition
#print axioms PolyaSTBS.theorem_A_all_dim_one_sided_weyl
#print axioms PolyaSTBS.theorem_A_all_dim_strict_polya
#print axioms PolyaSTBS.witnessAllDim_satisfies_theorem_A
