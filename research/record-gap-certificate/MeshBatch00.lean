import Mesh
import Mathlib.Tactic.NormNum.Prime

namespace RecordGapResearch

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block0_mesh0 : Mesh 2 5 7 := by
  have h0 : Nat.Prime 5 := by norm_num
  have h1 : Nat.Prime 7 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.point 7 h1)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block1_mesh0 : Mesh 4 11 23 := by
  have h0 : Nat.Prime 11 := by norm_num
  have h1 : Nat.Prime 13 := by norm_num
  have h2 : Nat.Prime 17 := by norm_num
  have h3 : Nat.Prime 19 := by norm_num
  have h4 : Nat.Prime 23 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.point 23 h4))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block2_mesh0 : Mesh 6 29 89 := by
  have h0 : Nat.Prime 29 := by norm_num
  have h1 : Nat.Prime 31 := by norm_num
  have h2 : Nat.Prime 37 := by norm_num
  have h3 : Nat.Prime 43 := by norm_num
  have h4 : Nat.Prime 47 := by norm_num
  have h5 : Nat.Prime 53 := by norm_num
  have h6 : Nat.Prime 59 := by norm_num
  have h7 : Nat.Prime 61 := by norm_num
  have h8 : Nat.Prime 67 := by norm_num
  have h9 : Nat.Prime 73 := by norm_num
  have h10 : Nat.Prime 79 := by norm_num
  have h11 : Nat.Prime 83 := by norm_num
  have h12 : Nat.Prime 89 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.point 89 h12))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block3_mesh0 : Mesh 8 97 113 := by
  have h0 : Nat.Prime 97 := by norm_num
  have h1 : Nat.Prime 103 := by norm_num
  have h2 : Nat.Prime 109 := by norm_num
  have h3 : Nat.Prime 113 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.point 113 h3)))

end RecordGapResearch
