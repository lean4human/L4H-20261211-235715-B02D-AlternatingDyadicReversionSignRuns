import Mathlib

def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℤ,
    PowerSeries.constantCoeff A = 0 →
    PowerSeries.coeff 1 A = 1 →
    PowerSeries.subst A (A - PowerSeries.X) = A ^ 2 →
    ∀ n : ℕ, 7 < n →
      ∃ start length : ℕ, ∃ sign : ℤ,
        8 ≤ start ∧
        start ≤ n ∧ n < start + length ∧
        (length = 9 ∨ length = 10) ∧
        (sign = 1 ∨ sign = -1) ∧
        (∀ j : ℕ, start ≤ j → j < start + length →
          0 < sign * PowerSeries.coeff j A) ∧
        (start = 8 ∨ sign * PowerSeries.coeff (start - 1) A < 0) ∧
        sign * PowerSeries.coeff (start + length) A < 0
