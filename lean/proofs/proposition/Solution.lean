-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.SpectralGraph.LinearKTreeResistance

open Matrix
open D5.S3.Combinatorics.SpectralGraph.LinearKTreeResistance

-- The Kirchhoff equation is independent of the decidability instances used to form it.
private theorem kirchhoffEquation_congr {n : ℕ} (G H : SimpleGraph (Fin n))
    (sameGraph : G = H) (eqG eqH : DecidableEq (Fin n))
    (adjG : DecidableRel G.Adj) (adjH : DecidableRel H.Adj)
    (V : Fin n → ℝ) (source sink : Fin n) :
    (letI := eqG; letI := adjG;
      G.lapMatrix ℝ *ᵥ V = Pi.single source (1 : ℝ) - Pi.single sink (1 : ℝ)) =
    (letI := eqH; letI := adjH;
      H.lapMatrix ℝ *ᵥ V = Pi.single source (1 : ℝ) - Pi.single sink (1 : ℝ)) := by
  subst H
  cases Subsingleton.elim eqG eqH
  cases Subsingleton.elim adjG adjH
  rfl

private theorem resistanceSequence_iff (k : ℕ) (R : ℕ → ℝ) :
    straightLinearKTreeIsResistanceSequence k R ↔ IsResistanceSequence k R := by
  unfold straightLinearKTreeIsResistanceSequence IsResistanceSequence
  constructor
  all_goals
    intro h t
    obtain ⟨V, hV, hDrop⟩ := h t
    refine ⟨V, Eq.mp ?_ hV, hDrop⟩
    apply kirchhoffEquation_congr
    rfl

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro k hk
  have upstream : claim := result
  unfold claim at upstream
  obtain ⟨⟨R, hR⟩, hLimit⟩ := upstream k hk
  refine ⟨⟨R, (resistanceSequence_iff k R).mpr hR⟩, ?_⟩
  intro S hS
  exact hLimit S ((resistanceSequence_iff k S).mp hS)
