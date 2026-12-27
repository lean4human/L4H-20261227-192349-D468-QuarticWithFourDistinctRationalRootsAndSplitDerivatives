import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Splits
import Mathlib.Data.Rat.Defs

def wishpool_target_prop : Prop :=
  ¬ ∃ p : Polynomial ℚ, p.natDegree = 4 ∧ p.roots.toFinset.card = 4 ∧
    ∀ k : ℕ, (Polynomial.derivative^[k] p) ≠ 0 →
      (Polynomial.derivative^[k] p).Splits
