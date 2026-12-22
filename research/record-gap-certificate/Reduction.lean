import Mesh

namespace RecordGapResearch

theorem adjacent_records_iff (i : ℕ) :
    strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1) ↔
      strictPrimeGapRecord i ∧ consecutivePrimeGap i < consecutivePrimeGap (i + 1) := by
  constructor
  · rintro ⟨hi, hj⟩
    exact ⟨hi, hj i (Nat.lt_succ_self i)⟩
  · rintro ⟨hi, hlt⟩
    refine ⟨hi, ?_⟩
    intro j hj
    by_cases heq : j = i
    · simpa [heq] using hlt
    · exact lt_trans (hi j (by omega)) hlt

theorem reflected_interval (i : ℕ) :
    consecutivePrimeGap (i + 1) ≤ consecutivePrimeGap i ↔
      ∃ r : ℕ, r.Prime ∧ p (i + 1) < r ∧
        r ≤ p (i + 1) + consecutivePrimeGap i := by
  have hnext : p (i + 1) < p (i + 1 + 1) :=
    (Nat.nth_lt_nth Nat.infinite_setOfPred_prime).2 (Nat.lt_succ_self (i + 1))
  constructor
  · intro h
    refine ⟨p (i + 1 + 1), Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime _, hnext, ?_⟩
    change p (i + 1 + 1) - p (i + 1) ≤ consecutivePrimeGap i at h
    omega
  · rintro ⟨r, hp, hgt, hle⟩
    have hn := next_le_of_prime hp hgt
    change p (i + 1 + 1) - p (i + 1) ≤ consecutivePrimeGap i
    omega

theorem exact_reduction :
    wishpool_target_prop ↔
      ∀ i : ℕ, 3 < p i → strictPrimeGapRecord i →
        ∃ r : ℕ, r.Prime ∧ p (i + 1) < r ∧
          r ≤ p (i + 1) + consecutivePrimeGap i := by
  constructor
  · intro h i hp hi
    apply (reflected_interval i).1
    by_contra! hlt
    exact h i hp ((adjacent_records_iff i).2 ⟨hi, hlt⟩)
  · intro h i hp hrecords
    obtain ⟨hi, hlt⟩ := (adjacent_records_iff i).1 hrecords
    have hle := (reflected_interval i).2 (h i hp hi)
    omega

theorem localWitness {a b r i : ℕ} (pair : primePair a b)
    (hr : r.Prime) (hbr : b < r) (hle : r ≤ b + (b-a))
    (hi : p i = a) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) := by
  obtain ⟨j, hj, hjnext⟩ := consecutive_of_pair pair
  have heq : j = i :=
    (Nat.nth_injective Nat.infinite_setOfPred_prime) (hj.trans hi.symm)
  subst j
  have hwidth : consecutivePrimeGap i = b - a := by
    unfold consecutivePrimeGap
    change p (i + 1) - p i = b-a
    rw [hi, hjnext]
  intro h
  have hlt := ((adjacent_records_iff i).1 h).2
  have hle' := (reflected_interval i).2 ⟨r, hr, by simpa [hjnext] using hbr,
    by simpa [hjnext, hwidth] using hle⟩
  omega

end RecordGapResearch

#print axioms RecordGapResearch.exact_reduction
#print axioms RecordGapResearch.localWitness
