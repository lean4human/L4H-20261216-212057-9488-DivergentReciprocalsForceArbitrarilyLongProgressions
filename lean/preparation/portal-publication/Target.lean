import Mathlib

open scoped Classical

noncomputable def wishpool_target_prop : Prop :=
  ∀ A : Set ℕ, 0 ∉ A →
    (¬ Summable (fun n : ℕ => if n ∈ A then (n : ℝ)⁻¹ else 0)) →
    ∀ k : ℕ, 2 ≤ k →
      ∃ a d : ℕ, 0 < d ∧ ∀ i : ℕ, i < k → a + i * d ∈ A
