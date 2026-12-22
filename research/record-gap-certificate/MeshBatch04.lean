import Mesh
import Mathlib.Tactic.NormNum.Prime

namespace RecordGapResearch

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block9_mesh3 : Mesh 36 15497 15683 := by
  have h0 : Nat.Prime 15497 := by norm_num
  have h1 : Nat.Prime 15527 := by norm_num
  have h2 : Nat.Prime 15559 := by norm_num
  have h3 : Nat.Prime 15583 := by norm_num
  have h4 : Nat.Prime 15619 := by norm_num
  have h5 : Nat.Prime 15649 := by norm_num
  have h6 : Nat.Prime 15683 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.point 15683 h6))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block10_mesh0 : Mesh 44 15727 18049 := by
  have h0 : Nat.Prime 15727 := by norm_num
  have h1 : Nat.Prime 15767 := by norm_num
  have h2 : Nat.Prime 15809 := by norm_num
  have h3 : Nat.Prime 15823 := by norm_num
  have h4 : Nat.Prime 15859 := by norm_num
  have h5 : Nat.Prime 15901 := by norm_num
  have h6 : Nat.Prime 15937 := by norm_num
  have h7 : Nat.Prime 15973 := by norm_num
  have h8 : Nat.Prime 16007 := by norm_num
  have h9 : Nat.Prime 16033 := by norm_num
  have h10 : Nat.Prime 16073 := by norm_num
  have h11 : Nat.Prime 16111 := by norm_num
  have h12 : Nat.Prime 16141 := by norm_num
  have h13 : Nat.Prime 16183 := by norm_num
  have h14 : Nat.Prime 16223 := by norm_num
  have h15 : Nat.Prime 16267 := by norm_num
  have h16 : Nat.Prime 16301 := by norm_num
  have h17 : Nat.Prime 16339 := by norm_num
  have h18 : Nat.Prime 16381 := by norm_num
  have h19 : Nat.Prime 16421 := by norm_num
  have h20 : Nat.Prime 16453 := by norm_num
  have h21 : Nat.Prime 16493 := by norm_num
  have h22 : Nat.Prime 16529 := by norm_num
  have h23 : Nat.Prime 16573 := by norm_num
  have h24 : Nat.Prime 16607 := by norm_num
  have h25 : Nat.Prime 16651 := by norm_num
  have h26 : Nat.Prime 16693 := by norm_num
  have h27 : Nat.Prime 16729 := by norm_num
  have h28 : Nat.Prime 16763 := by norm_num
  have h29 : Nat.Prime 16787 := by norm_num
  have h30 : Nat.Prime 16831 := by norm_num
  have h31 : Nat.Prime 16871 := by norm_num
  have h32 : Nat.Prime 16903 := by norm_num
  have h33 : Nat.Prime 16943 := by norm_num
  have h34 : Nat.Prime 16987 := by norm_num
  have h35 : Nat.Prime 17029 := by norm_num
  have h36 : Nat.Prime 17053 := by norm_num
  have h37 : Nat.Prime 17093 := by norm_num
  have h38 : Nat.Prime 17137 := by norm_num
  have h39 : Nat.Prime 17167 := by norm_num
  have h40 : Nat.Prime 17209 := by norm_num
  have h41 : Nat.Prime 17239 := by norm_num
  have h42 : Nat.Prime 17257 := by norm_num
  have h43 : Nat.Prime 17299 := by norm_num
  have h44 : Nat.Prime 17341 := by norm_num
  have h45 : Nat.Prime 17383 := by norm_num
  have h46 : Nat.Prime 17419 := by norm_num
  have h47 : Nat.Prime 17449 := by norm_num
  have h48 : Nat.Prime 17491 := by norm_num
  have h49 : Nat.Prime 17519 := by norm_num
  have h50 : Nat.Prime 17551 := by norm_num
  have h51 : Nat.Prime 17581 := by norm_num
  have h52 : Nat.Prime 17623 := by norm_num
  have h53 : Nat.Prime 17659 := by norm_num
  have h54 : Nat.Prime 17683 := by norm_num
  have h55 : Nat.Prime 17713 := by norm_num
  have h56 : Nat.Prime 17749 := by norm_num
  have h57 : Nat.Prime 17791 := by norm_num
  have h58 : Nat.Prime 17827 := by norm_num
  have h59 : Nat.Prime 17863 := by norm_num
  have h60 : Nat.Prime 17903 := by norm_num
  have h61 : Nat.Prime 17939 := by norm_num
  have h62 : Nat.Prime 17981 := by norm_num
  have h63 : Nat.Prime 18013 := by norm_num
  have h64 : Nat.Prime 18049 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.step h14 h15 (by decide) (by decide) (Mesh.step h15 h16 (by decide) (by decide) (Mesh.step h16 h17 (by decide) (by decide) (Mesh.step h17 h18 (by decide) (by decide) (Mesh.step h18 h19 (by decide) (by decide) (Mesh.step h19 h20 (by decide) (by decide) (Mesh.step h20 h21 (by decide) (by decide) (Mesh.step h21 h22 (by decide) (by decide) (Mesh.step h22 h23 (by decide) (by decide) (Mesh.step h23 h24 (by decide) (by decide) (Mesh.step h24 h25 (by decide) (by decide) (Mesh.step h25 h26 (by decide) (by decide) (Mesh.step h26 h27 (by decide) (by decide) (Mesh.step h27 h28 (by decide) (by decide) (Mesh.step h28 h29 (by decide) (by decide) (Mesh.step h29 h30 (by decide) (by decide) (Mesh.step h30 h31 (by decide) (by decide) (Mesh.step h31 h32 (by decide) (by decide) (Mesh.step h32 h33 (by decide) (by decide) (Mesh.step h33 h34 (by decide) (by decide) (Mesh.step h34 h35 (by decide) (by decide) (Mesh.step h35 h36 (by decide) (by decide) (Mesh.step h36 h37 (by decide) (by decide) (Mesh.step h37 h38 (by decide) (by decide) (Mesh.step h38 h39 (by decide) (by decide) (Mesh.step h39 h40 (by decide) (by decide) (Mesh.step h40 h41 (by decide) (by decide) (Mesh.step h41 h42 (by decide) (by decide) (Mesh.step h42 h43 (by decide) (by decide) (Mesh.step h43 h44 (by decide) (by decide) (Mesh.step h44 h45 (by decide) (by decide) (Mesh.step h45 h46 (by decide) (by decide) (Mesh.step h46 h47 (by decide) (by decide) (Mesh.step h47 h48 (by decide) (by decide) (Mesh.step h48 h49 (by decide) (by decide) (Mesh.step h49 h50 (by decide) (by decide) (Mesh.step h50 h51 (by decide) (by decide) (Mesh.step h51 h52 (by decide) (by decide) (Mesh.step h52 h53 (by decide) (by decide) (Mesh.step h53 h54 (by decide) (by decide) (Mesh.step h54 h55 (by decide) (by decide) (Mesh.step h55 h56 (by decide) (by decide) (Mesh.step h56 h57 (by decide) (by decide) (Mesh.step h57 h58 (by decide) (by decide) (Mesh.step h58 h59 (by decide) (by decide) (Mesh.step h59 h60 (by decide) (by decide) (Mesh.step h60 h61 (by decide) (by decide) (Mesh.step h61 h62 (by decide) (by decide) (Mesh.step h62 h63 (by decide) (by decide) (Mesh.step h63 h64 (by decide) (by decide) (Mesh.point 18049 h64))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block10_mesh1 : Mesh 44 18049 19609 := by
  have h0 : Nat.Prime 18049 := by norm_num
  have h1 : Nat.Prime 18089 := by norm_num
  have h2 : Nat.Prime 18133 := by norm_num
  have h3 : Nat.Prime 18169 := by norm_num
  have h4 : Nat.Prime 18211 := by norm_num
  have h5 : Nat.Prime 18253 := by norm_num
  have h6 : Nat.Prime 18289 := by norm_num
  have h7 : Nat.Prime 18329 := by norm_num
  have h8 : Nat.Prime 18371 := by norm_num
  have h9 : Nat.Prime 18413 := by norm_num
  have h10 : Nat.Prime 18457 := by norm_num
  have h11 : Nat.Prime 18493 := by norm_num
  have h12 : Nat.Prime 18523 := by norm_num
  have h13 : Nat.Prime 18553 := by norm_num
  have h14 : Nat.Prime 18593 := by norm_num
  have h15 : Nat.Prime 18637 := by norm_num
  have h16 : Nat.Prime 18679 := by norm_num
  have h17 : Nat.Prime 18719 := by norm_num
  have h18 : Nat.Prime 18757 := by norm_num
  have h19 : Nat.Prime 18797 := by norm_num
  have h20 : Nat.Prime 18839 := by norm_num
  have h21 : Nat.Prime 18869 := by norm_num
  have h22 : Nat.Prime 18913 := by norm_num
  have h23 : Nat.Prime 18947 := by norm_num
  have h24 : Nat.Prime 18979 := by norm_num
  have h25 : Nat.Prime 19013 := by norm_num
  have h26 : Nat.Prime 19051 := by norm_num
  have h27 : Nat.Prime 19087 := by norm_num
  have h28 : Nat.Prime 19121 := by norm_num
  have h29 : Nat.Prime 19163 := by norm_num
  have h30 : Nat.Prime 19207 := by norm_num
  have h31 : Nat.Prime 19249 := by norm_num
  have h32 : Nat.Prime 19289 := by norm_num
  have h33 : Nat.Prime 19333 := by norm_num
  have h34 : Nat.Prime 19373 := by norm_num
  have h35 : Nat.Prime 19417 := by norm_num
  have h36 : Nat.Prime 19457 := by norm_num
  have h37 : Nat.Prime 19501 := by norm_num
  have h38 : Nat.Prime 19543 := by norm_num
  have h39 : Nat.Prime 19583 := by norm_num
  have h40 : Nat.Prime 19609 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.step h14 h15 (by decide) (by decide) (Mesh.step h15 h16 (by decide) (by decide) (Mesh.step h16 h17 (by decide) (by decide) (Mesh.step h17 h18 (by decide) (by decide) (Mesh.step h18 h19 (by decide) (by decide) (Mesh.step h19 h20 (by decide) (by decide) (Mesh.step h20 h21 (by decide) (by decide) (Mesh.step h21 h22 (by decide) (by decide) (Mesh.step h22 h23 (by decide) (by decide) (Mesh.step h23 h24 (by decide) (by decide) (Mesh.step h24 h25 (by decide) (by decide) (Mesh.step h25 h26 (by decide) (by decide) (Mesh.step h26 h27 (by decide) (by decide) (Mesh.step h27 h28 (by decide) (by decide) (Mesh.step h28 h29 (by decide) (by decide) (Mesh.step h29 h30 (by decide) (by decide) (Mesh.step h30 h31 (by decide) (by decide) (Mesh.step h31 h32 (by decide) (by decide) (Mesh.step h32 h33 (by decide) (by decide) (Mesh.step h33 h34 (by decide) (by decide) (Mesh.step h34 h35 (by decide) (by decide) (Mesh.step h35 h36 (by decide) (by decide) (Mesh.step h36 h37 (by decide) (by decide) (Mesh.step h37 h38 (by decide) (by decide) (Mesh.step h38 h39 (by decide) (by decide) (Mesh.step h39 h40 (by decide) (by decide) (Mesh.point 19609 h40))))))))))))))))))))))))))))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block11_mesh0 : Mesh 52 19661 22483 := by
  have h0 : Nat.Prime 19661 := by norm_num
  have h1 : Nat.Prime 19709 := by norm_num
  have h2 : Nat.Prime 19759 := by norm_num
  have h3 : Nat.Prime 19801 := by norm_num
  have h4 : Nat.Prime 19853 := by norm_num
  have h5 : Nat.Prime 19891 := by norm_num
  have h6 : Nat.Prime 19937 := by norm_num
  have h7 : Nat.Prime 19979 := by norm_num
  have h8 : Nat.Prime 20029 := by norm_num
  have h9 : Nat.Prime 20071 := by norm_num
  have h10 : Nat.Prime 20123 := by norm_num
  have h11 : Nat.Prime 20173 := by norm_num
  have h12 : Nat.Prime 20219 := by norm_num
  have h13 : Nat.Prime 20269 := by norm_num
  have h14 : Nat.Prime 20297 := by norm_num
  have h15 : Nat.Prime 20347 := by norm_num
  have h16 : Nat.Prime 20399 := by norm_num
  have h17 : Nat.Prime 20443 := by norm_num
  have h18 : Nat.Prime 20483 := by norm_num
  have h19 : Nat.Prime 20533 := by norm_num
  have h20 : Nat.Prime 20563 := by norm_num
  have h21 : Nat.Prime 20611 := by norm_num
  have h22 : Nat.Prime 20663 := by norm_num
  have h23 : Nat.Prime 20707 := by norm_num
  have h24 : Nat.Prime 20759 := by norm_num
  have h25 : Nat.Prime 20809 := by norm_num
  have h26 : Nat.Prime 20857 := by norm_num
  have h27 : Nat.Prime 20903 := by norm_num
  have h28 : Nat.Prime 20947 := by norm_num
  have h29 : Nat.Prime 20983 := by norm_num
  have h30 : Nat.Prime 21031 := by norm_num
  have h31 : Nat.Prime 21067 := by norm_num
  have h32 : Nat.Prime 21107 := by norm_num
  have h33 : Nat.Prime 21157 := by norm_num
  have h34 : Nat.Prime 21193 := by norm_num
  have h35 : Nat.Prime 21227 := by norm_num
  have h36 : Nat.Prime 21277 := by norm_num
  have h37 : Nat.Prime 21323 := by norm_num
  have h38 : Nat.Prime 21347 := by norm_num
  have h39 : Nat.Prime 21397 := by norm_num
  have h40 : Nat.Prime 21433 := by norm_num
  have h41 : Nat.Prime 21481 := by norm_num
  have h42 : Nat.Prime 21529 := by norm_num
  have h43 : Nat.Prime 21577 := by norm_num
  have h44 : Nat.Prime 21617 := by norm_num
  have h45 : Nat.Prime 21661 := by norm_num
  have h46 : Nat.Prime 21713 := by norm_num
  have h47 : Nat.Prime 21757 := by norm_num
  have h48 : Nat.Prime 21803 := by norm_num
  have h49 : Nat.Prime 21851 := by norm_num
  have h50 : Nat.Prime 21893 := by norm_num
  have h51 : Nat.Prime 21943 := by norm_num
  have h52 : Nat.Prime 21991 := by norm_num
  have h53 : Nat.Prime 22039 := by norm_num
  have h54 : Nat.Prime 22091 := by norm_num
  have h55 : Nat.Prime 22133 := by norm_num
  have h56 : Nat.Prime 22171 := by norm_num
  have h57 : Nat.Prime 22193 := by norm_num
  have h58 : Nat.Prime 22229 := by norm_num
  have h59 : Nat.Prime 22279 := by norm_num
  have h60 : Nat.Prime 22307 := by norm_num
  have h61 : Nat.Prime 22349 := by norm_num
  have h62 : Nat.Prime 22397 := by norm_num
  have h63 : Nat.Prime 22447 := by norm_num
  have h64 : Nat.Prime 22483 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.step h14 h15 (by decide) (by decide) (Mesh.step h15 h16 (by decide) (by decide) (Mesh.step h16 h17 (by decide) (by decide) (Mesh.step h17 h18 (by decide) (by decide) (Mesh.step h18 h19 (by decide) (by decide) (Mesh.step h19 h20 (by decide) (by decide) (Mesh.step h20 h21 (by decide) (by decide) (Mesh.step h21 h22 (by decide) (by decide) (Mesh.step h22 h23 (by decide) (by decide) (Mesh.step h23 h24 (by decide) (by decide) (Mesh.step h24 h25 (by decide) (by decide) (Mesh.step h25 h26 (by decide) (by decide) (Mesh.step h26 h27 (by decide) (by decide) (Mesh.step h27 h28 (by decide) (by decide) (Mesh.step h28 h29 (by decide) (by decide) (Mesh.step h29 h30 (by decide) (by decide) (Mesh.step h30 h31 (by decide) (by decide) (Mesh.step h31 h32 (by decide) (by decide) (Mesh.step h32 h33 (by decide) (by decide) (Mesh.step h33 h34 (by decide) (by decide) (Mesh.step h34 h35 (by decide) (by decide) (Mesh.step h35 h36 (by decide) (by decide) (Mesh.step h36 h37 (by decide) (by decide) (Mesh.step h37 h38 (by decide) (by decide) (Mesh.step h38 h39 (by decide) (by decide) (Mesh.step h39 h40 (by decide) (by decide) (Mesh.step h40 h41 (by decide) (by decide) (Mesh.step h41 h42 (by decide) (by decide) (Mesh.step h42 h43 (by decide) (by decide) (Mesh.step h43 h44 (by decide) (by decide) (Mesh.step h44 h45 (by decide) (by decide) (Mesh.step h45 h46 (by decide) (by decide) (Mesh.step h46 h47 (by decide) (by decide) (Mesh.step h47 h48 (by decide) (by decide) (Mesh.step h48 h49 (by decide) (by decide) (Mesh.step h49 h50 (by decide) (by decide) (Mesh.step h50 h51 (by decide) (by decide) (Mesh.step h51 h52 (by decide) (by decide) (Mesh.step h52 h53 (by decide) (by decide) (Mesh.step h53 h54 (by decide) (by decide) (Mesh.step h54 h55 (by decide) (by decide) (Mesh.step h55 h56 (by decide) (by decide) (Mesh.step h56 h57 (by decide) (by decide) (Mesh.step h57 h58 (by decide) (by decide) (Mesh.step h58 h59 (by decide) (by decide) (Mesh.step h59 h60 (by decide) (by decide) (Mesh.step h60 h61 (by decide) (by decide) (Mesh.step h61 h62 (by decide) (by decide) (Mesh.step h62 h63 (by decide) (by decide) (Mesh.step h63 h64 (by decide) (by decide) (Mesh.point 22483 h64))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

end RecordGapResearch
