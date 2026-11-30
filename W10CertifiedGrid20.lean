module

public import W10Grid20All
public import W10DualCells
public import W10GridSchwartz
public import W10BandLattice
public import W10DualActualModes
public import W10VertexCellSupport

@[expose] public section

namespace W10CertifiedGrid20
noncomputable section
open W10DualFixedPoint W10DualCells W10DualWholePairing W10DualRealPairing
open MeasureTheory Set TopologicalSpace
open scoped SchwartzMap

def atoms := weight (N:=400) W8Dual.atoms20 200000000000
def knots := weight (N:=400) W8Dual.knots20 200000000000
def cell := W10DualGridPeriod.cell
    (fun j => W10DualVertex.base (atoms j) (knots j) (1/20)) (1/20) 20

theorem actual_coefficient (m : ℤ) : (coeff 20 cell m).re =
    W10DualModes.unscaled atoms knots (1/20) m / 20 := by
  apply W10DualActualModes.identify (by decide)
  · intro j; unfold atoms weight; positivity
  · intro j; unfold knots weight; positivity
  · norm_num
  · norm_num
  · norm_num

theorem all_fourier_nonnegative (m : ℤ) : 0 ≤ (coeff 20 cell m).re := by
  rw [actual_coefficient]
  exact W10Grid20.coefficients_nonnegative m

theorem origin_mass : (coeff 20 cell 0).re = 13200964896831/10000000000000 := by
  rw [actual_coefficient]; exact W10DualCells.mass20

theorem schwartz_lower (h : 𝓢(ℝ,ℝ)) (he : Function.Even (⇑h)) (hn : ∀ x, 0 ≤ h x)
    (hs : ∀ u : ℝ, 1 ≤ |u| → freq h u ≤ 0) :
    (13200964896831/10000000000000 : ℝ) * h 0 ≤ freq h 0 + ∫ u in (-1:ℝ)..1, |u| * freq h u := by
  haveI : IsFiniteMeasure cell := W10CellSupport.vertex_cell_finite atoms knots (1/20) 20 (by norm_num)
  obtain ⟨K,hK⟩ := W10CellSupport.vertex_cell_compact atoms knots (1/20) 20 (by norm_num) (by norm_num)
  have hb := W10BandMesh.spectral_restriction20
  have eqv : W10BandMesh.vertex 400 20 200000000000 Grid20.atoms Grid20.knots =
      fun j => W10DualVertex.base (atoms j) (knots j) (1/20) := by
    funext j
    simp only [W10BandMesh.vertex,W10Grid20.original_atom,W10Grid20.original_knot,
      atoms,knots,weight,Nat.cast_ofNat]
  rw [eqv] at hb
  rw [← origin_mass]
  exact W10GridSchwartz.lower 20 (by norm_num) cell K hK all_fourier_nonnegative hb h he hn hs
end
end W10CertifiedGrid20
