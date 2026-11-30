module
public import Mathlib.Analysis.Fourier.FourierTransform
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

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

/-- The periodic dual certificate applies also when the test vanishes at zero. -/
theorem homogeneous_lower (h : ℝ → ℝ) (hh : Admissible h) :
    (13200964896831 / 10^13 : ℝ) * h 0 ≤ cost h := by
  sorry

/-- The infimum is taken over a nonempty set of real ratios bounded below. -/
theorem normalized_lower :
    ratios.Nonempty ∧ BddBelow ratios ∧ (13200964896831 / 10^13 : ℝ) ≤ sInf ratios := by
  sorry

end EP1
