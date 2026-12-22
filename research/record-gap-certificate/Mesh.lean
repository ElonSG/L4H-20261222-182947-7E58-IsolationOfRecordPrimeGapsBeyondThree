import Target
import Mathlib.Order.Interval.Finset.Nat

namespace RecordGapResearch

noncomputable abbrev p (i : ℕ) : ℕ := Nat.nth Nat.Prime i

theorem next_le_of_prime {i q : ℕ} (hq : q.Prime) (hi : p i < q) :
    p (i + 1) ≤ q := by
  by_contra! h
  exact (not_le_of_gt hi) (Nat.le_nth_of_lt_nth_succ h hq)

/-- A sparse list of prime landmarks covering an interval with steps at most w.
The landmarks need not be consecutive primes. -/
inductive Mesh (w : ℕ) : ℕ → ℕ → Prop
  | point (a : ℕ) (ha : a.Prime) : Mesh w a a
  | step {a b c : ℕ} (ha : a.Prime) (hb : b.Prime) (hab : a < b)
      (hwidth : b - a ≤ w) (rest : Mesh w b c) : Mesh w a c

theorem Mesh.join {w a b c : ℕ} (left : Mesh w a b) (right : Mesh w b c) :
    Mesh w a c := by
  induction left with
  | point _ _ => exact right
  | step ha hb hab hwidth _ ih =>
    exact Mesh.step ha hb hab hwidth (ih right)

theorem Mesh.bound {w a b : ℕ} (mesh : Mesh w a b) (i : ℕ)
    (ha : a ≤ p i) (hb : p i < b) : consecutivePrimeGap i ≤ w := by
  induction mesh with
  | point _ _ => omega
  | @step a c b hpa hpc hac hw rest ih =>
    by_cases h : p i < c
    · have hnext := next_le_of_prime hpc h
      unfold consecutivePrimeGap
      change p (i + 1) - p i ≤ w
      omega
    · exact ih (by omega) hb

theorem Mesh.noRecord {w a b : ℕ} (mesh : Mesh w a b) {i j : ℕ}
    (hj : j < i) (hw : w ≤ consecutivePrimeGap j)
    (ha : a ≤ p i) (hb : p i < b) : ¬ strictPrimeGapRecord i := by
  intro h
  have hgap := mesh.bound i ha hb
  have hstrict := h j hj
  omega

theorem Mesh.noAdjacentRecords {j i b : ℕ}
    (mesh : Mesh (consecutivePrimeGap j) (p (j + 1)) b)
    (hne : p (j + 1) < b) (hji : j ≤ i) (hi : p i < b) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) := by
  intro h
  by_cases heq : i = j
  · subst i
    exact mesh.noRecord (Nat.lt_succ_self j) (le_refl _) (le_refl _) hne h.2
  · have hlt : j < i := by omega
    have hstart : p (j + 1) ≤ p i :=
      (Nat.nth_le_nth Nat.infinite_setOfPred_prime).2 (by omega)
    exact mesh.noRecord hlt (le_refl _) hstart hi h.1

def primePair (a b : ℕ) : Prop :=
  a.Prime ∧ b.Prime ∧ a < b ∧ ∀ x ∈ Finset.Ioo a b, ¬ x.Prime

theorem consecutive_of_pair {a b : ℕ} (h : primePair a b) :
    ∃ j, p j = a ∧ p (j + 1) = b := by
  obtain ⟨ha, hb, hab, hinside⟩ := h
  let j := Nat.count Nat.Prime a
  have hj : p j = a := Nat.nth_count ha
  have hnext : p (j + 1) ≤ b := next_le_of_prime hb (by simpa [hj] using hab)
  have hlt : a < p (j + 1) := by
    rw [← hj]
    exact (Nat.nth_lt_nth Nat.infinite_setOfPred_prime).2 (Nat.lt_succ_self j)
  have hp : (p (j + 1)).Prime :=
    Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime (j + 1)
  have heq : p (j + 1) = b := by
    by_contra! hn
    exact hinside (p (j + 1)) (Finset.mem_Ioo.mpr ⟨hlt, by omega⟩) hp
  exact ⟨j, hj, heq⟩

/-- A prime gap supplies the width for a cover of the following interval.
It need not itself be certified to be a record. -/
theorem intervalCertificate {a b c i : ℕ} (pair : primePair a b)
    (mesh : Mesh (b - a) b c) (hbc : b < c)
    (ha : a ≤ p i) (hc : p i < c) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) := by
  obtain ⟨j, hj, hnext⟩ := consecutive_of_pair pair
  have hji : j ≤ i :=
    (Nat.nth_le_nth Nat.infinite_setOfPred_prime).1 (by simpa [hj] using ha)
  have hgap : consecutivePrimeGap j = b - a := by
    unfold consecutivePrimeGap
    change p (j + 1) - p j = b - a
    rw [hj, hnext]
  rw [← hgap, ← hnext] at mesh
  exact mesh.noAdjacentRecords (by simpa [hnext] using hbc) hji hc

def meshCheck (w a : ℕ) : List ℕ → ℕ → Bool
  | [], c => decide (a = c ∧ Nat.Prime a)
  | b :: rest, c =>
      decide (a.Prime ∧ b.Prime ∧ a < b ∧ b - a ≤ w) &&
        meshCheck w b rest c

theorem meshCheck_sound {w a c : ℕ} {xs : List ℕ}
    (h : meshCheck w a xs c = true) : Mesh w a c := by
  induction xs generalizing a with
  | nil =>
    have h' : a = c ∧ Nat.Prime a := of_decide_eq_true h
    obtain ⟨rfl, hp⟩ := h'
    exact Mesh.point a hp
  | cons b rest ih =>
    simp only [meshCheck, Bool.and_eq_true, decide_eq_true_eq] at h
    exact Mesh.step h.1.1 h.1.2.1 h.1.2.2.1 h.1.2.2.2 (ih h.2)

end RecordGapResearch

#print axioms RecordGapResearch.Mesh.bound
#print axioms RecordGapResearch.intervalCertificate
#print axioms RecordGapResearch.meshCheck_sound
