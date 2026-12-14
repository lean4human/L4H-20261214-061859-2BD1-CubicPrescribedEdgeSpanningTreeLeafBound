import Mathlib

open SimpleGraph

def graphCubic {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∀ v : Fin n, (G.neighborSet v).ncard = 3

noncomputable def graphLeafCount {n : ℕ} (T : SimpleGraph (Fin n)) : ℕ := by
  classical
  exact (Finset.univ.filter (fun v => (T.neighborSet v).ncard = 1)).card

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), 10 ≤ n → graphCubic G → G.Connected →
    ∀ f ∈ G.edgeSet, ∃ T : SimpleGraph (Fin n),
      T ≤ G ∧ T.IsTree ∧ f ∈ T.edgeSet ∧ graphLeafCount T ≤ (n + 2) / 6
