import Mathlib

open scoped BigOperators Classical

/-- Square-summable amplitudes in the Slater basis of the N-particle sector. -/
noncomputable abbrev Christiansen2025.Occupation (N : ℕ) :=
  lp (fun _ : {s : Finset ℕ // s.card = N} => ℂ) 2

/-- Coordinate of the ordered double annihilation, with the Slater sign. -/
noncomputable def Christiansen2025.pairCoordinate {N : ℕ}
    (ψ : Christiansen2025.Occupation N) (i j : ℕ) (R : Finset ℕ) : ℂ :=
  if h : i ≠ j ∧ i ∉ R ∧ j ∉ R ∧ (insert i (insert j R)).card = N then
    (-1 : ℂ) ^ ((R.filter fun k => k < j).card +
      ((insert j R).filter fun k => k < i).card) *
      ψ ⟨insert i (insert j R), h.2.2.2⟩
  else 0

/-- The expectation of the physical two-body RDM by equation (2.4).
The canonical pair at index i uses modes 2*i and 2*i+1. -/
noncomputable def Christiansen2025.rayleigh {N : ℕ} (coeff : ℕ → ℝ)
    (ψ : Christiansen2025.Occupation N) : ℝ :=
  2 * ∑' R : {s : Finset ℕ // s.card = N - 2},
    ‖∑' i, (coeff i : ℂ) * Christiansen2025.pairCoordinate ψ (2 * i) (2 * i + 1) R.val‖ ^ 2

/-- Christiansen's Conjecture 3 in countable occupation coordinates. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧
    ∀ (m : ℕ), 1 ≤ m →
    ∀ (coeff : ℕ → ℝ), (∀ i, 0 ≤ coeff i) →
      Summable (fun i => coeff i ^ 2) → (∑' i, coeff i ^ 2) = 1 →
    ∀ (lambdaMax : ℝ), IsGreatest (Set.range coeff) lambdaMax →
      (2 * (m : ℝ)) * lambdaMax ^ 2 ≤ 1 →
    ∀ ψ : Christiansen2025.Occupation (2 * m), ‖ψ‖ = 1 →
      Christiansen2025.rayleigh coeff ψ ≤
        (2 * (m : ℝ)) *
          (1 - ((m : ℝ) - 1) * (∑' i, coeff i ^ 4) + C * ((2 * (m : ℝ)) * lambdaMax ^ 2) ^ 2)
