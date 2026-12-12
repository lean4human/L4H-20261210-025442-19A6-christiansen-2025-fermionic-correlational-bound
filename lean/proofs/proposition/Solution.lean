-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.FermionicCorrelationalBound.CompletedCorrelationalBound

open D5.S3.Quantum.FermionicCorrelationalBound

theorem wishpool_solution : wishpool_target_prop := by
  refine ⟨(5 / 8 : ℝ), by norm_num, ?_⟩
  intro m hm coeff hnonneg hsum hmass lambdaMax hmax hsmall ψ hψ
  let c : OccupationHilbertContractions.CanonicalSequence := ⟨coeff, hnonneg, hsum, hmass⟩
  have hcap (i : ℕ) : c.coeff i ^ 2 ≤ lambdaMax ^ 2 := by
    have hi : coeff i ≤ lambdaMax := hmax.2 ⟨i, rfl⟩
    change coeff i ^ 2 ≤ lambdaMax ^ 2
    nlinarith [mul_nonneg (sub_nonneg.mpr hi)
      (add_nonneg (hnonneg i) (le_trans (hnonneg i) hi))]
  have hb := CompletedCorrelationalBound.completed_result m hm c (lambdaMax ^ 2)
    hcap hsmall ψ hψ
  rw [CanonicalRdmAndPadding.completed_identity_2_4 c m ψ,
    ← CanonicalRdmAndPadding.countable_identity_2_4 c m ψ] at hb
  simpa only [OccupationHilbertContractions.canonicalRayleigh,
    OccupationHilbertContractions.pairCoordinate, Christiansen2025.rayleigh,
    Christiansen2025.pairCoordinate, Christiansen2025.Occupation, c] using hb
