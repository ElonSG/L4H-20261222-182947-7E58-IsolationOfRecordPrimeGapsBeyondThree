import MeshBatch00
import MeshBatch01
import MeshBatch02
import MeshBatch03
import MeshBatch04
import MeshBatch05
import MeshBatch06
import MeshBatch07
import MeshBatch08
import MeshBatch09
import MeshBatch10
import MeshBatch11
import MeshBatch12
import MeshBatch13
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum.Prime

namespace RecordGapResearch

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block0_pair : primePair 3 5 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 3 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 5 := (Finset.mem_Ioo.mp hx).2
  interval_cases x
  norm_num

private theorem block0_cover : Mesh 2 5 7 :=
  block0_mesh0

private theorem block0_safe (i : ℕ) (ha : 3 ≤ p i) (hc : p i < 7) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block0_pair block0_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block1_pair : primePair 7 11 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 7 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 11 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block1_cover : Mesh 4 11 23 :=
  block1_mesh0

private theorem block1_safe (i : ℕ) (ha : 7 ≤ p i) (hc : p i < 23) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block1_pair block1_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block2_pair : primePair 23 29 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 23 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 29 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block2_cover : Mesh 6 29 89 :=
  block2_mesh0

private theorem block2_safe (i : ℕ) (ha : 23 ≤ p i) (hc : p i < 89) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block2_pair block2_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block3_pair : primePair 89 97 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 89 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 97 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block3_cover : Mesh 8 97 113 :=
  block3_mesh0

private theorem block3_safe (i : ℕ) (ha : 89 ≤ p i) (hc : p i < 113) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block3_pair block3_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block4_pair : primePair 113 127 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 113 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 127 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block4_cover : Mesh 14 127 523 :=
  block4_mesh0

private theorem block4_safe (i : ℕ) (ha : 113 ≤ p i) (hc : p i < 523) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block4_pair block4_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block5_pair : primePair 523 541 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 523 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 541 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block5_cover : Mesh 18 541 887 :=
  block5_mesh0

private theorem block5_safe (i : ℕ) (ha : 523 ≤ p i) (hc : p i < 887) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block5_pair block5_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block6_pair : primePair 887 907 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 887 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 907 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block6_cover : Mesh 20 907 1129 :=
  block6_mesh0

private theorem block6_safe (i : ℕ) (ha : 887 ≤ p i) (hc : p i < 1129) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block6_pair block6_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block7_pair : primePair 1129 1151 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 1129 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 1151 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block7_cover : Mesh 22 1151 1327 :=
  block7_mesh0

private theorem block7_safe (i : ℕ) (ha : 1129 ≤ p i) (hc : p i < 1327) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block7_pair block7_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block8_pair : primePair 1327 1361 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 1327 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 1361 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block8_cover : Mesh 34 1361 9551 :=
  (Mesh.join (Mesh.join block8_mesh0 block8_mesh1) (Mesh.join block8_mesh2 (Mesh.join block8_mesh3 block8_mesh4)))

private theorem block8_safe (i : ℕ) (ha : 1327 ≤ p i) (hc : p i < 9551) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block8_pair block8_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block9_pair : primePair 9551 9587 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 9551 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 9587 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block9_cover : Mesh 36 9587 15683 :=
  (Mesh.join (Mesh.join block9_mesh0 block9_mesh1) (Mesh.join block9_mesh2 block9_mesh3))

private theorem block9_safe (i : ℕ) (ha : 9551 ≤ p i) (hc : p i < 15683) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block9_pair block9_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block10_pair : primePair 15683 15727 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 15683 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 15727 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block10_cover : Mesh 44 15727 19609 :=
  (Mesh.join block10_mesh0 block10_mesh1)

private theorem block10_safe (i : ℕ) (ha : 15683 ≤ p i) (hc : p i < 19609) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block10_pair block10_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block11_pair : primePair 19609 19661 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 19609 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 19661 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block11_cover : Mesh 52 19661 31397 :=
  (Mesh.join (Mesh.join block11_mesh0 block11_mesh1) (Mesh.join block11_mesh2 (Mesh.join block11_mesh3 block11_mesh4)))

private theorem block11_safe (i : ℕ) (ha : 19609 ≤ p i) (hc : p i < 31397) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block11_pair block11_cover (by decide) ha hc

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem block12_pair : primePair 31397 31469 := by
  refine ⟨by norm_num, by norm_num, by decide, ?_⟩
  intro x hx
  have hlo : 31397 < x := (Finset.mem_Ioo.mp hx).1
  have hhi : x < 31469 := (Finset.mem_Ioo.mp hx).2
  interval_cases x <;> norm_num

private theorem block12_cover : Mesh 72 31469 155921 :=
  (Mesh.join (Mesh.join (Mesh.join (Mesh.join block12_mesh0 (Mesh.join block12_mesh1 block12_mesh2)) (Mesh.join (Mesh.join block12_mesh3 block12_mesh4) (Mesh.join block12_mesh5 block12_mesh6))) (Mesh.join (Mesh.join (Mesh.join block12_mesh7 block12_mesh8) (Mesh.join block12_mesh9 block12_mesh10)) (Mesh.join (Mesh.join block12_mesh11 block12_mesh12) (Mesh.join block12_mesh13 block12_mesh14)))) (Mesh.join (Mesh.join (Mesh.join (Mesh.join block12_mesh15 block12_mesh16) (Mesh.join block12_mesh17 block12_mesh18)) (Mesh.join (Mesh.join block12_mesh19 block12_mesh20) (Mesh.join block12_mesh21 block12_mesh22))) (Mesh.join (Mesh.join (Mesh.join block12_mesh23 block12_mesh24) (Mesh.join block12_mesh25 block12_mesh26)) (Mesh.join (Mesh.join block12_mesh27 block12_mesh28) (Mesh.join block12_mesh29 block12_mesh30)))))

private theorem block12_safe (i : ℕ) (ha : 31397 ≤ p i) (hc : p i < 155921) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) :=
  intervalCertificate block12_pair block12_cover (by decide) ha hc

theorem finiteThrough155921 (i : ℕ) (hp : 3 < p i) (hstop : p i < 155921) :
    ¬ (strictPrimeGapRecord i ∧ strictPrimeGapRecord (i + 1)) := by
  by_cases h0 : p i < 7
  · exact block0_safe i (by omega) h0
  by_cases h1 : p i < 23
  · exact block1_safe i (by omega) h1
  by_cases h2 : p i < 89
  · exact block2_safe i (by omega) h2
  by_cases h3 : p i < 113
  · exact block3_safe i (by omega) h3
  by_cases h4 : p i < 523
  · exact block4_safe i (by omega) h4
  by_cases h5 : p i < 887
  · exact block5_safe i (by omega) h5
  by_cases h6 : p i < 1129
  · exact block6_safe i (by omega) h6
  by_cases h7 : p i < 1327
  · exact block7_safe i (by omega) h7
  by_cases h8 : p i < 9551
  · exact block8_safe i (by omega) h8
  by_cases h9 : p i < 15683
  · exact block9_safe i (by omega) h9
  by_cases h10 : p i < 19609
  · exact block10_safe i (by omega) h10
  by_cases h11 : p i < 31397
  · exact block11_safe i (by omega) h11
  exact block12_safe i (by omega) hstop

end RecordGapResearch

#print axioms RecordGapResearch.finiteThrough155921
