import Mathlib

/-- The real-valued function from Definition 4.2 of Fan–Kobayashi–Molnar. -/
noncomputable def fanKobayashiMolnarCriticalF (κ x a : ℝ) : ℝ :=
  Real.log (((x ^ (a + 1) - 1) ^ κ - (x ^ a - 1) ^ κ) /
    ((x ^ (a + 1) - x) ^ κ - (x ^ a - x) ^ κ)) / (κ * Real.log x)

/-- Section 8, the first question following equation (73). -/
def wishpool_target_prop : Prop :=
  ∀ p q : ℕ, p.Prime → q.Prime → p ≠ q →
    ∃ κ : ℝ, 1 < κ ∧ ∃ i j : ℕ, 1 ≤ i ∧ 1 ≤ j ∧
      fanKobayashiMolnarCriticalF κ (p : ℝ) (i : ℝ) =
        fanKobayashiMolnarCriticalF κ (q : ℝ) (j : ℝ)
