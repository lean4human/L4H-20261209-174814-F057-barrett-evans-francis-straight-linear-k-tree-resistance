import Mathlib

open Matrix
open scoped Classical

/-- Vertex i in Fin n represents vertex i + 1 in Definition 43. -/
def straightLinearKTree (n k : ℕ) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel (fun i j : Fin n => Nat.dist i.val j.val ≤ k)

/-- R t is the endpoint voltage drop for one unit of current on the graph of size t + 2. -/
noncomputable def straightLinearKTreeIsResistanceSequence (k : ℕ) (R : ℕ → ℝ) : Prop := by
  classical
  exact ∀ t : ℕ, ∃ V : Fin (t + 2) → ℝ,
    (straightLinearKTree (t + 2) k).lapMatrix ℝ *ᵥ V =
      Pi.single 0 (1 : ℝ) - Pi.single (Fin.last (t + 1)) (1 : ℝ) ∧
    R t = V 0 - V (Fin.last (t + 1))

/-- Barrett–Evans–Francis, arXiv:1712.05883v1, Conjecture 44. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    (∃ R : ℕ → ℝ, straightLinearKTreeIsResistanceSequence k R) ∧
    ∀ R : ℕ → ℝ, straightLinearKTreeIsResistanceSequence k R →
      Filter.Tendsto (fun t : ℕ => R (t + 1) - R t) Filter.atTop
        (nhds ((6 : ℝ) / ((k : ℝ) * ((k : ℝ) + 1) * (2 * (k : ℝ) + 1))))
