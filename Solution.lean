module
public import W10EPZero

@[expose] public section
open MeasureTheory

namespace EP1

/-- Real part of the Fourier transform with frequency measured in cycles. -/
noncomputable def transform (h : ℝ → ℝ) (u : ℝ) : ℝ :=
  (∫ x : ℝ, Complex.exp (((-2 * Real.pi * x * u : ℝ) : ℂ) * Complex.I) *
    (h x : ℂ)).re

/-- Lebesgue cost on the closed unit frequency band. -/
noncomputable def cost (h : ℝ → ℝ) : ℝ :=
  transform h 0 + ∫ u in Set.Icc (-1 : ℝ) 1, |u| * transform h u

/-- The original even, nonnegative, continuous L¹ test class. -/
def Admissible (h : ℝ → ℝ) : Prop :=
  Continuous h ∧ Integrable h ∧ (∀ x, h (-x) = h x) ∧
    (∀ x, 0 ≤ h x) ∧ ∀ u, 1 ≤ |u| → transform h u ≤ 0

/-- Attainable normalized costs. Positivity is required only for the divisor. -/
def ratios : Set ℝ := {z | ∃ h : ℝ → ℝ, Admissible h ∧ 0 < h 0 ∧ cost h / h 0 = z}

/-- Explicit meaning of each public helper, included as Comparator theorems. -/
theorem transform_spec (h : ℝ → ℝ) (u : ℝ) :
    transform h u = (∫ x : ℝ,
      Complex.exp (((-2 * Real.pi * x * u : ℝ) : ℂ) * Complex.I) * (h x : ℂ)).re := rfl

theorem cost_spec (h : ℝ → ℝ) :
    cost h = transform h 0 + ∫ u in Set.Icc (-1 : ℝ) 1, |u| * transform h u := rfl

theorem admissible_spec (h : ℝ → ℝ) :
    Admissible h ↔ Continuous h ∧ Integrable h ∧ (∀ x, h (-x) = h x) ∧
      (∀ x, 0 ≤ h x) ∧ ∀ u, 1 ≤ |u| → transform h u ≤ 0 := Iff.rfl

theorem ratios_spec (z : ℝ) :
    z ∈ ratios ↔ ∃ h : ℝ → ℝ, Admissible h ∧ 0 < h 0 ∧ cost h / h 0 = z := Iff.rfl

private theorem transform_eq (h : ℝ → ℝ) (u : ℝ) :
    transform h u = W10EPFirstStage.hat h u :=
  (W10EPRaw.fourier_integral h u).symm

private theorem cost_eq (h : ℝ → ℝ) :
    cost h = W10EPDensity.cost h := by
  unfold cost W10EPDensity.cost W10EPBandCost.objective
  simp only [transform_eq, intervalIntegral.integral_of_le (by norm_num : (-1 : ℝ) ≤ 1),
    integral_Icc_eq_integral_Ioc]

private theorem ratios_eq : ratios = W10EPInfimum.ratios := by
  ext z
  constructor
  · rintro ⟨h, ⟨hc, hi, he, hn, hs⟩, h0, hz⟩
    exact ⟨h, ⟨hc, he, hn, hi, h0, fun u hu => by simpa only [← transform_eq] using hs u hu⟩,
      by simpa only [cost_eq] using hz⟩
  · rintro ⟨h, ⟨hc, he, hn, hi, h0, hs⟩, hz⟩
    exact ⟨h, ⟨hc, hi, he, hn, fun u hu => by simpa only [transform_eq] using hs u hu⟩,
      h0, by simpa only [cost_eq] using hz⟩

/-- The periodic dual certificate applies also when the test vanishes at zero. -/
theorem homogeneous_lower (h : ℝ → ℝ) (hh : Admissible h) :
    (13200964896831 / 10^13 : ℝ) * h 0 ≤ cost h := by
  rcases hh with ⟨hc, hi, he, hn, hs⟩
  have raw := W10EPZero.full_integral h hc he hn hi hs
  have zero : transform h 0 = ∫ x : ℝ, h x :=
    (transform_eq h 0).trans (W10EPFour.hat_zero h)
  unfold cost
  rw [zero, integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by norm_num : (-1 : ℝ) ≤ 1)]
  exact raw

/-- The infimum is taken over a nonempty set of real ratios bounded below. -/
theorem normalized_lower :
    ratios.Nonempty ∧ BddBelow ratios ∧ (13200964896831 / 10^13 : ℝ) ≤ sInf ratios := by
  rw [ratios_eq]
  exact ⟨W10EPInfimum.ratios_nonempty, W10EPInfimum.ratios_bdd,
    by simpa only [W10EPRaw.decimal_denominator, W10EPInfimum.C₁] using W10CMREnd.infimum_lower⟩

end EP1
