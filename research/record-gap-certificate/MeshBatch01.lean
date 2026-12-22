import Mesh
import Mathlib.Tactic.NormNum.Prime

namespace RecordGapResearch

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block4_mesh0 : Mesh 14 127 523 := by
  have h0 : Nat.Prime 127 := by norm_num
  have h1 : Nat.Prime 139 := by norm_num
  have h2 : Nat.Prime 151 := by norm_num
  have h3 : Nat.Prime 163 := by norm_num
  have h4 : Nat.Prime 173 := by norm_num
  have h5 : Nat.Prime 181 := by norm_num
  have h6 : Nat.Prime 193 := by norm_num
  have h7 : Nat.Prime 199 := by norm_num
  have h8 : Nat.Prime 211 := by norm_num
  have h9 : Nat.Prime 223 := by norm_num
  have h10 : Nat.Prime 233 := by norm_num
  have h11 : Nat.Prime 241 := by norm_num
  have h12 : Nat.Prime 251 := by norm_num
  have h13 : Nat.Prime 263 := by norm_num
  have h14 : Nat.Prime 277 := by norm_num
  have h15 : Nat.Prime 283 := by norm_num
  have h16 : Nat.Prime 293 := by norm_num
  have h17 : Nat.Prime 307 := by norm_num
  have h18 : Nat.Prime 317 := by norm_num
  have h19 : Nat.Prime 331 := by norm_num
  have h20 : Nat.Prime 337 := by norm_num
  have h21 : Nat.Prime 349 := by norm_num
  have h22 : Nat.Prime 359 := by norm_num
  have h23 : Nat.Prime 373 := by norm_num
  have h24 : Nat.Prime 383 := by norm_num
  have h25 : Nat.Prime 397 := by norm_num
  have h26 : Nat.Prime 409 := by norm_num
  have h27 : Nat.Prime 421 := by norm_num
  have h28 : Nat.Prime 433 := by norm_num
  have h29 : Nat.Prime 443 := by norm_num
  have h30 : Nat.Prime 457 := by norm_num
  have h31 : Nat.Prime 467 := by norm_num
  have h32 : Nat.Prime 479 := by norm_num
  have h33 : Nat.Prime 491 := by norm_num
  have h34 : Nat.Prime 503 := by norm_num
  have h35 : Nat.Prime 509 := by norm_num
  have h36 : Nat.Prime 523 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.step h14 h15 (by decide) (by decide) (Mesh.step h15 h16 (by decide) (by decide) (Mesh.step h16 h17 (by decide) (by decide) (Mesh.step h17 h18 (by decide) (by decide) (Mesh.step h18 h19 (by decide) (by decide) (Mesh.step h19 h20 (by decide) (by decide) (Mesh.step h20 h21 (by decide) (by decide) (Mesh.step h21 h22 (by decide) (by decide) (Mesh.step h22 h23 (by decide) (by decide) (Mesh.step h23 h24 (by decide) (by decide) (Mesh.step h24 h25 (by decide) (by decide) (Mesh.step h25 h26 (by decide) (by decide) (Mesh.step h26 h27 (by decide) (by decide) (Mesh.step h27 h28 (by decide) (by decide) (Mesh.step h28 h29 (by decide) (by decide) (Mesh.step h29 h30 (by decide) (by decide) (Mesh.step h30 h31 (by decide) (by decide) (Mesh.step h31 h32 (by decide) (by decide) (Mesh.step h32 h33 (by decide) (by decide) (Mesh.step h33 h34 (by decide) (by decide) (Mesh.step h34 h35 (by decide) (by decide) (Mesh.step h35 h36 (by decide) (by decide) (Mesh.point 523 h36))))))))))))))))))))))))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block5_mesh0 : Mesh 18 541 887 := by
  have h0 : Nat.Prime 541 := by norm_num
  have h1 : Nat.Prime 557 := by norm_num
  have h2 : Nat.Prime 571 := by norm_num
  have h3 : Nat.Prime 587 := by norm_num
  have h4 : Nat.Prime 601 := by norm_num
  have h5 : Nat.Prime 619 := by norm_num
  have h6 : Nat.Prime 631 := by norm_num
  have h7 : Nat.Prime 647 := by norm_num
  have h8 : Nat.Prime 661 := by norm_num
  have h9 : Nat.Prime 677 := by norm_num
  have h10 : Nat.Prime 691 := by norm_num
  have h11 : Nat.Prime 709 := by norm_num
  have h12 : Nat.Prime 727 := by norm_num
  have h13 : Nat.Prime 743 := by norm_num
  have h14 : Nat.Prime 761 := by norm_num
  have h15 : Nat.Prime 773 := by norm_num
  have h16 : Nat.Prime 787 := by norm_num
  have h17 : Nat.Prime 797 := by norm_num
  have h18 : Nat.Prime 811 := by norm_num
  have h19 : Nat.Prime 829 := by norm_num
  have h20 : Nat.Prime 839 := by norm_num
  have h21 : Nat.Prime 857 := by norm_num
  have h22 : Nat.Prime 863 := by norm_num
  have h23 : Nat.Prime 881 := by norm_num
  have h24 : Nat.Prime 887 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.step h14 h15 (by decide) (by decide) (Mesh.step h15 h16 (by decide) (by decide) (Mesh.step h16 h17 (by decide) (by decide) (Mesh.step h17 h18 (by decide) (by decide) (Mesh.step h18 h19 (by decide) (by decide) (Mesh.step h19 h20 (by decide) (by decide) (Mesh.step h20 h21 (by decide) (by decide) (Mesh.step h21 h22 (by decide) (by decide) (Mesh.step h22 h23 (by decide) (by decide) (Mesh.step h23 h24 (by decide) (by decide) (Mesh.point 887 h24))))))))))))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block6_mesh0 : Mesh 20 907 1129 := by
  have h0 : Nat.Prime 907 := by norm_num
  have h1 : Nat.Prime 919 := by norm_num
  have h2 : Nat.Prime 937 := by norm_num
  have h3 : Nat.Prime 953 := by norm_num
  have h4 : Nat.Prime 971 := by norm_num
  have h5 : Nat.Prime 991 := by norm_num
  have h6 : Nat.Prime 1009 := by norm_num
  have h7 : Nat.Prime 1021 := by norm_num
  have h8 : Nat.Prime 1039 := by norm_num
  have h9 : Nat.Prime 1051 := by norm_num
  have h10 : Nat.Prime 1069 := by norm_num
  have h11 : Nat.Prime 1087 := by norm_num
  have h12 : Nat.Prime 1103 := by norm_num
  have h13 : Nat.Prime 1123 := by norm_num
  have h14 : Nat.Prime 1129 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.point 1129 h14))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block7_mesh0 : Mesh 22 1151 1327 := by
  have h0 : Nat.Prime 1151 := by norm_num
  have h1 : Nat.Prime 1171 := by norm_num
  have h2 : Nat.Prime 1193 := by norm_num
  have h3 : Nat.Prime 1213 := by norm_num
  have h4 : Nat.Prime 1231 := by norm_num
  have h5 : Nat.Prime 1249 := by norm_num
  have h6 : Nat.Prime 1259 := by norm_num
  have h7 : Nat.Prime 1279 := by norm_num
  have h8 : Nat.Prime 1301 := by norm_num
  have h9 : Nat.Prime 1321 := by norm_num
  have h10 : Nat.Prime 1327 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.point 1327 h10))))))))))

end RecordGapResearch
