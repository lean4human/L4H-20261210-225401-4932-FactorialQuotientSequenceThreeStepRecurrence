import Mathlib

def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℚ,
    a 0 = 1 →
    a 1 = 1 →
    (∀ n : ℕ,
      a (n + 2) = (Nat.factorial (2 * (n + 2)) : ℚ) / (a (n + 1) * a n)) →
    ∀ n : ℕ, 3 ≤ n →
      a n = 2 * (n : ℚ) * (2 * (n : ℚ) - 1) * a (n - 3)
