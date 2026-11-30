module

public import W10CertifiedGrid20
public import W10EPInfimum

@[expose] public section
open W10EPDensity W10EPFirstStage W10EPBandCost
open scoped SchwartzMap
namespace W10CMREnd
noncomputable section

def cStar : ℝ := 13200964896831/10000000000000

theorem schwartz (f : 𝓢(ℝ,ℝ)) (ha : Admissible f) : cStar * f 0 ≤ cost f := by
  exact W10CertifiedGrid20.schwartz_lower f ha.2.1 ha.2.2.1 ha.2.2.2.2.2

theorem normalized_schwartz (f : 𝓢(ℝ,ℝ)) (he : Function.Even (⇑f)) (hp : ∀ x, 0 ≤ f x)
    (h0 : f 0 = 1) (hout : ∀ u : ℝ, 1 ≤ |u| → hat f u ≤ 0) : cStar ≤ cost f := by
  have ha : Admissible f := ⟨f.continuous,he,hp,f.integrable,by rw [h0]; norm_num,hout⟩
  simpa only [h0,mul_one] using schwartz f ha

theorem full_EP1 (f : ℝ → ℝ) (ha : Admissible f) : cStar * f 0 ≤ cost f :=
  W10EPDensity.full_class cStar schwartz f ha

theorem infimum_lower : cStar ≤ W10EPInfimum.C₁ :=
  W10EPInfimum.infimum_lower cStar schwartz

theorem percentage_exact : 100*(2-cStar) = (6799035103169:ℝ)/10^11 := by norm_num [cStar]

end
end W10CMREnd
