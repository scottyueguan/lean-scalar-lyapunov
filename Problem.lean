import Mathlib

namespace ScalarDecay

/-- Every trajectory of the scalar recursion with factor of absolute value less than one tends to zero. -/
def Problem : Prop :=
  ∀ a : ℝ, |a| < 1 → ∀ x : ℕ → ℝ, (∀ k, x (k + 1) = a * x k) →
    Filter.Tendsto x Filter.atTop (nhds 0)

end ScalarDecay
