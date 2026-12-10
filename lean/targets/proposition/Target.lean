import Mathlib

/-- Avoidance of the classical pattern 132. -/
def Franklin1324321.Avoids132 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ¬ ∃ i j k : Fin n, i < j ∧ j < k ∧ π i < π k ∧ π k < π j

/-- Avoidance of the classical pattern 4321. -/
def Franklin1324321.Avoids4321 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ¬ ∃ i j k l : Fin n,
    i < j ∧ j < k ∧ k < l ∧ π l < π k ∧ π k < π j ∧ π j < π i

/-- No proper nonempty initial block is mapped to itself. -/
def Franklin1324321.SumIndecomposable {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ¬ ∃ k : ℕ, 0 < k ∧ k < n ∧
    ∀ i : Fin n, i.val < k → (π i).val < k

/-- The paper's length-indexed cardinality, using zero-based positions and values. -/
noncomputable def Franklin1324321.count (n : ℕ) : ℕ :=
  Nat.card {π : Equiv.Perm (Fin n) //
    Franklin1324321.SumIndecomposable π ∧
      Franklin1324321.Avoids132 π ∧ Franklin1324321.Avoids4321 π}

/-- Cubic order of growth for the length-indexed count. -/
def wishpool_target_prop : Prop :=
  ∃ (c C : ℝ) (N : ℕ), 0 < c ∧ 0 < C ∧ 0 < N ∧
    ∀ n : ℕ, N ≤ n →
      c * (n : ℝ) ^ 3 ≤ (Franklin1324321.count n : ℝ) ∧
        (Franklin1324321.count n : ℝ) ≤ C * (n : ℝ) ^ 3
