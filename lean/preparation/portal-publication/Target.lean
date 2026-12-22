import Mathlib.NumberTheory.PrimeCounting

noncomputable def consecutivePrimeGap (i : ℕ) : ℕ :=
  Nat.nth Nat.Prime (i + 1) - Nat.nth Nat.Prime i

def strictPrimeGapRecord (i : ℕ) : Prop :=
  ∀ j < i, consecutivePrimeGap j < consecutivePrimeGap i

def wishpool_target_prop : Prop :=
  ∀ i : ℕ, 3 < Nat.nth Nat.Prime i →
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1))
