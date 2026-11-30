module

public import W10CMREnd

@[expose] public section

noncomputable section
open Filter MeasureTheory Set FourierTransform
open scoped SchwartzMap Topology

namespace W10EPRaw

theorem decimal_denominator : W10CMREnd.cStar = (13200964896831 / (10:ℝ)^13) := by
  norm_num [W10CMREnd.cStar]

/-- The actual Fourier convention written without bundled transform notation. -/
theorem fourier_integral (h : ℝ → ℝ) (u : ℝ) :
    W10EPFirstStage.hat h u =
      (∫ x : ℝ, Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re := by
  change (𝓕 (fun x : ℝ => (h x : ℂ)) u).re = _
  rw [Real.fourier_real_eq_integral_exp_smul]
  rfl

/-- The lower bound on each admissible function, with the Fourier integral and cost expanded. -/
theorem full_integral (h : ℝ → ℝ) (hc : Continuous h) (he : ∀ x, h (-x) = h x)
    (hn : ∀ x, 0 ≤ h x) (hi : Integrable h) (h0 : 0 < h 0)
    (outside : ∀ u : ℝ, 1 ≤ |u| →
      (∫ x : ℝ, Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re ≤ 0) :
    (13200964896831 / 10^13 : ℝ) * h 0 ≤
      (∫ x : ℝ, h x) + ∫ u in (-1:ℝ)..1, |u| *
      (∫ x : ℝ, Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re := by
  have ha : W10EPDensity.Admissible h := ⟨hc, he, hn, hi, h0, fun u hu => by
    rw [fourier_integral]; exact outside u hu⟩
  have lower := W10CMREnd.full_EP1 h ha
  rw [decimal_denominator] at lower
  change (13200964896831 / 10^13 : ℝ) * h 0 ≤ W10EPFirstStage.hat h 0 +
    ∫ u in (-1:ℝ)..1, |u| * W10EPFirstStage.hat h u at lower
  have hzero : W10EPFirstStage.hat h 0 = ∫ x, h x := W10EPFour.hat_zero h
  rw [hzero] at lower
  simpa only [fourier_integral] using lower

def ratios : Set ℝ := {z | ∃ h : ℝ → ℝ, Continuous h ∧ (∀ x, h (-x) = h x) ∧
        (∀ x, 0 ≤ h x) ∧ Integrable h ∧ 0 < h 0 ∧
        (∀ u : ℝ, 1 ≤ |u| → (∫ x : ℝ, Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re ≤ 0) ∧
        ((∫ x : ℝ, h x) + ∫ u in (-1:ℝ)..1, |u| * (∫ x : ℝ,
          Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re) / h 0 = z}

theorem ratios_eq : ratios = W10EPInfimum.ratios := by
  ext z
  change (∃ h : ℝ → ℝ, _) ↔ (∃ h, W10EPDensity.Admissible h ∧ W10EPDensity.cost h / h 0 = z)
  constructor
  · rintro ⟨h, hc, he, hn, hi, h0, ho, hm⟩
    refine ⟨h, ⟨hc, he, hn, hi, h0, fun u hu => by rw [fourier_integral]; exact ho u hu⟩, ?_⟩
    change (W10EPFirstStage.hat h 0 + _) / h 0 = z
    rw [show W10EPFirstStage.hat h 0 = _ from W10EPFour.hat_zero h]
    simpa only [fourier_integral] using hm
  · rintro ⟨h, ⟨hc, he, hn, hi, h0, ho⟩, hm⟩
    refine ⟨h, hc, he, hn, hi, h0, fun u hu => ?_, ?_⟩
    · simpa only [fourier_integral] using ho u hu
    · change (W10EPFirstStage.hat h 0 + _) / h 0 = z at hm
      rw [show W10EPFirstStage.hat h 0 = _ from W10EPFour.hat_zero h] at hm
      simpa only [fourier_integral] using hm

/-- The real sInf over exactly the positive-denominator class of CMR equation (2.3). -/
theorem infimum_integral :
    let F := fun (h : ℝ → ℝ) (u : ℝ) =>
      (∫ x : ℝ, Complex.exp ((↑(-2*Real.pi*x*u) : ℂ) * Complex.I) * (h x : ℂ)).re
    (13200964896831 / 10^13 : ℝ) ≤
      sInf {z : ℝ | ∃ h : ℝ → ℝ, Continuous h ∧ (∀ x, h (-x) = h x) ∧
        (∀ x, 0 ≤ h x) ∧ Integrable h ∧ 0 < h 0 ∧ (∀ u : ℝ, 1 ≤ |u| → F h u ≤ 0) ∧
        ((∫ x : ℝ, h x) + ∫ u in (-1:ℝ)..1, |u| * F h u) / h 0 = z} := by
  change _ ≤ sInf ratios
  rw [ratios_eq]
  rw [← decimal_denominator]
  exact W10CMREnd.infimum_lower

end W10EPRaw
