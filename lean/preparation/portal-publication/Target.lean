import Mathlib

private def erdos1011Thresholds (r n : ℕ) : Set ℕ :=
  {m | ∀ G : SimpleGraph (Fin n),
    m ≤ G.edgeSet.ncard → r ≤ G.chromaticNumber → ¬ G.CliqueFree 3}

def wishpool_target_prop : Prop :=
  IsLeast (erdos1011Thresholds 5 22) 73 ∧
  IsLeast (erdos1011Thresholds 5 23) 81 ∧
  IsLeast (erdos1011Thresholds 5 24) 89
