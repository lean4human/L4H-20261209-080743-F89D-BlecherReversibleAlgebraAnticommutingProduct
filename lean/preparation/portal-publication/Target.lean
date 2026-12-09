import Mathlib.Analysis.CStarAlgebra.Matrix

open scoped Matrix.Norms.L2Operator

/-- The opposite multiplication has a completely isometric finite matrix representation. -/
def blecherHasReversedMatrixRepresentation {n : ℕ}
    (A : Submodule ℂ (Matrix (Fin n) (Fin n) ℂ)) : Prop :=
  ∃ m : ℕ, 0 < m ∧
    ∃ ρ : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin m) (Fin m) ℂ,
      (∀ x ∈ A, ∀ y ∈ A, ρ (y * x) = ρ x * ρ y) ∧
      ∀ k (X : Matrix (Fin k) (Fin k) (Matrix (Fin n) (Fin n) ℂ)),
        (∀ i j, X i j ∈ A) →
        ‖Matrix.comp _ _ _ _ ℂ (fun i j => ρ (X i j))‖ = ‖Matrix.comp _ _ _ _ ℂ X‖

/-- The proposed necessity of a nonzero anticommuting product in Blecher's Example 5.5. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∀ A : Submodule ℂ (Matrix (Fin n) (Fin n) ℂ),
    (∀ x ∈ A, ∀ y ∈ A, x * y ∈ A) →
    (∃ x ∈ A, ∃ y ∈ A, x * y ≠ y * x) →
    blecherHasReversedMatrixRepresentation A →
    ∃ x ∈ A, ∃ y ∈ A, x * y = -(y * x) ∧ x * y ≠ 0
