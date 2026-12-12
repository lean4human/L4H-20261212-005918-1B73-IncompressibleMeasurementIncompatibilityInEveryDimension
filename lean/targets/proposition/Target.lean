import Mathlib

open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop := by
  classical
  let SquareMatrix (k : ℕ) := Matrix (Fin k) (Fin k) ℂ
  let IsPOVM (k : ℕ) (ι : Type) [Fintype ι] (effects : ι → SquareMatrix k) : Prop :=
    (∀ a, Matrix.PosSemidef (effects a)) ∧ (∑ a, effects a) = 1
  let JointlyMeasurable (k s : ℕ) (outcomes : Fin s → ℕ)
      (M : (x : Fin s) → Fin (outcomes x) → SquareMatrix k) : Prop :=
    ∃ G : ((x : Fin s) → Fin (outcomes x)) → SquareMatrix k,
      IsPOVM k ((x : Fin s) → Fin (outcomes x)) G ∧
        ∀ (x : Fin s) (b : Fin (outcomes x)),
          (∑ a with a x = b, G a) = M x b
  exact ∀ d n : ℕ, 2 ≤ n → n < d →
    ∃ (s : ℕ) (outcomes : Fin s → ℕ)
      (M : (x : Fin s) → Fin (outcomes x) → SquareMatrix d),
      (∀ x, IsPOVM d (Fin (outcomes x)) (M x)) ∧
        ¬ JointlyMeasurable d s outcomes M ∧
        ∀ V : Matrix (Fin d) (Fin n) ℂ, V.conjTranspose * V = 1 →
          JointlyMeasurable n s outcomes (fun x b => V.conjTranspose * M x b * V)
