import Mathlib

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k →
    ∃ threshold : ℕ,
      ∀ n : ℕ, ∀ G : SimpleGraph (Fin n),
        (threshold : ℕ∞) ≤ G.chromaticNumber →
          ∃ (v : Fin n) (cycle : G.Walk v v),
            cycle.IsCycle ∧ Odd cycle.length ∧
              (k : ℕ∞) ≤ (G.induce {x | x ∈ cycle.support}).chromaticNumber
