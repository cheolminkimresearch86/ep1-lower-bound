module

public import W10GridDFT
public import W10RGrid20Margins

@[expose] public section
open W10DualFixedPoint W10DualCells W10DualModes W10DualRealBounds
namespace W10Grid20
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 5000000
theorem original_atom (j : Fin 400) :
    Grid20.atoms[foldIndex 400 j.val]! = numerator W8Dual.atoms20 j := by
  revert j
  decide +kernel
theorem original_knot (j : Fin 400) :
    Grid20.knots[foldIndex 400 j.val]! = numerator W8Dual.knots20 j := by
  revert j
  decide +kernel

theorem finite_coefficients (r : ℕ) (hr : 0<r) (hh : 2*r≤400) :
    0 ≤ gridDFT (weight (N:=400) W8Dual.atoms20 200000000000) r ∧
    0 ≤ unscaled (weight (N:=400) W8Dual.atoms20 200000000000) (weight W8Dual.knots20 200000000000) (1/20) r :=
  W10GridSound.from_integer_checks (n:=400) (s:=20) (den:=200000000000) (by decide) hr (by decide) (by decide) hh
    Grid20.atoms Grid20.knots Grid20.centers W8Dual.atoms20 W8Dual.knots20
    original_atom original_knot stored_half_lower_400 (Grid20.margins_all r hr (by omega))

theorem coefficients_nonnegative (m : ℤ) :
    0 ≤ unscaled (weight (N:=400) W8Dual.atoms20 200000000000) (weight W8Dual.knots20 200000000000) (1/20) m / 20 := by
  apply div_nonneg _ (by norm_num)
  apply all_integer_coefficients (by decide) _ _ _ (by norm_num) _ _ finite_coefficients m
  · intro j; unfold weight; positivity
  · intro j; unfold weight; positivity
end
end W10Grid20
