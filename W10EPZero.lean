module

public import W10EPRaw

@[expose] public section

noncomputable section
open Filter MeasureTheory Set FourierTransform
open scoped SchwartzMap Topology
open W10EPFour W10EPFirstStage W10EPDensity W10EPBandCost

namespace W10EPZero

/-- The objective is nonnegative even if the physical value at zero vanishes. -/
theorem cost_nonnegative (h : ℝ → ℝ) (he : Function.Even h) (hn : ∀ x, 0 ≤ h x)
    (hi : Integrable h) : 0 ≤ cost h := by
  let H := hat h 0
  let w := hat h
  have hw : Continuous w := hat_continuous _ hi he
  have le (u : ℝ) : -H ≤ w u := (abs_le.mp (W10EPInfimum.hat_abs_bound hn u)).1
  have hI : (∫ u in (-1 : ℝ)..1, |u| * (-H)) ≤ ∫ u in (-1 : ℝ)..1, |u| * w u := by
    apply intervalIntegral.integral_mono_on (by norm_num)
      ((continuous_abs.mul continuous_const).intervalIntegrable _ _)
      ((continuous_abs.mul hw).intervalIntegrable _ _)
    intro u _
    exact mul_le_mul_of_nonneg_left (le _) (abs_nonneg _)
  have intAbs : (∫ u in (-1:ℝ)..1, |u|) = 1 := by
    rw [← intervalIntegral.integral_add_adjacent_intervals
      (continuous_abs.intervalIntegrable (-1:ℝ) 0) (continuous_abs.intervalIntegrable 0 1)]
    have left : (∫ u in (-1:ℝ)..0, |u|) = ∫ u in (-1:ℝ)..0, -u := by
      apply intervalIntegral.integral_congr
      intro u hu
      exact abs_of_nonpos ((show u ∈ Icc (-1:ℝ) 0 by simpa [uIcc_of_le (by norm_num : (-1:ℝ) ≤ 0)] using hu).2)
    have right : (∫ u in (0:ℝ)..1, |u|) = ∫ u in (0:ℝ)..1, u := by
      apply intervalIntegral.integral_congr
      intro u hu
      exact abs_of_nonneg ((show u ∈ Icc (0:ℝ) 1 by simpa [uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)] using hu).1)
    rw [left, right, intervalIntegral.integral_neg, integral_id, integral_id]
    norm_num
  rw [intervalIntegral.integral_mul_const, intAbs, one_mul] at hI
  change 0 ≤ H + ∫ u in (-1:ℝ)..1, |u| * w u
  linarith


/-- CMR (2.1) includes the zero-denominator functions; their homogeneous bound
follows from cost nonnegativity and does not form a ratio. -/
theorem full_class (h : ℝ → ℝ) (hc : Continuous h) (he : Function.Even h)
    (hn : ∀ x, 0 ≤ h x) (hi : Integrable h) (hs : ∀ u, 1 ≤ |u| → hat h u ≤ 0) :
    W10CMREnd.cStar * h 0 ≤ cost h := by
  rcases (hn 0).eq_or_lt with hz | hp
  · rw [← hz, mul_zero]
    exact cost_nonnegative h he hn hi
  · exact W10CMREnd.full_EP1 h ⟨hc, he, hn, hi, hp, hs⟩

/-- Raw all-admissible result written with the conventional Fourier integral
and quantified over all continuous real inputs in (2.1). -/
theorem full_integral (h : ℝ → ℝ) (hc : Continuous h) (he : ∀ x, h (-x) = h x)
    (hn : ∀ x, 0 ≤ h x) (hi : Integrable h)
    (outside : ∀ u : ℝ, 1 ≤ |u| →
      (∫ x : ℝ, Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re ≤ 0) :
    (13200964896831 / 10^13 : ℝ) * h 0 ≤
      (∫ x : ℝ, h x) + ∫ u in (-1:ℝ)..1, |u| *
      (∫ x : ℝ, Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re := by
  have bound := full_class h hc he hn hi (fun u hu => by
    rw [W10EPRaw.fourier_integral]; exact outside u hu)
  rw [W10EPRaw.decimal_denominator] at bound
  change _ ≤ hat h 0 + ∫ u in (-1:ℝ)..1, |u| * hat h u at bound
  rw [show hat h 0 = _ from W10EPFour.hat_zero h] at bound
  simpa only [W10EPRaw.fourier_integral] using bound

end W10EPZero
