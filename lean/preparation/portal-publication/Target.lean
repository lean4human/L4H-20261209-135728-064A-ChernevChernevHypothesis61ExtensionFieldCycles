import Mathlib

/-- The successor of an ordered pair in the structure graph. -/
def ChernevExtensionFieldCycles.phi {R : Type*} [Ring R] (v : R × R) : R × R :=
  (v.1 + v.2, v.1 * v.2)

/-- The structure graph has a directed edge from each pair to its successor. -/
def ChernevExtensionFieldCycles.structureGraph (R : Type*) [Ring R] : Digraph (R × R) where
  Adj v w := ChernevExtensionFieldCycles.phi v = w

/-- A cyclic list of distinct vertices with a directed edge to each successor. -/
def ChernevExtensionFieldCycles.IsDirectedCycle {V : Type*}
    (G : Digraph V) (r : ℕ) (v : Fin r → V) : Prop :=
  0 < r ∧ Function.Injective v ∧
    ∀ i j : Fin r, j.val = (i.val + 1) % r → G.Adj (v i) (v j)

/-- Chernev–Chernev, Hypothesis 6.1. -/
def wishpool_target_prop : Prop :=
  ∀ (K : Type) [Field K] [Fintype K] (p n : ℕ),
    Nat.Prime p → 1 < n → Fintype.card K = p ^ n → Fintype.card K ≠ 4 →
      ∃ (r : ℕ) (v : Fin r → K × K),
        1 < r ∧ ChernevExtensionFieldCycles.IsDirectedCycle
          (ChernevExtensionFieldCycles.structureGraph K) r v
