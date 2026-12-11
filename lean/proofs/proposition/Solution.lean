-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S1.Recurrence.Invariants.FactorialQuotientRecurrence

open D5.S1.Recurrence.Invariants

theorem wishpool_solution : wishpool_target_prop := by
  intro s hzero hone hstep
  have hsame (k : ℕ) : s k = FactorialQuotientRecurrence.a k := by
    induction k using Nat.twoStepInduction with
    | zero => simpa [FactorialQuotientRecurrence.a] using hzero
    | one => simpa [FactorialQuotientRecurrence.a] using hone
    | more k hk hk1 =>
      calc
        s (k + 2) = (Nat.factorial (2 * (k + 2)) : ℚ) / (s (k + 1) * s k) :=
          hstep k
        _ = (Nat.factorial (2 * (k + 2)) : ℚ) /
            (FactorialQuotientRecurrence.a (k + 1) * FactorialQuotientRecurrence.a k) := by
          rw [hk1, hk]
        _ = FactorialQuotientRecurrence.a (k + 2) := by
          rw [FactorialQuotientRecurrence.a]
  intro n hn
  rw [hsame n, hsame (n - 3)]
  exact FactorialQuotientRecurrence.mathar_recurrence n hn
