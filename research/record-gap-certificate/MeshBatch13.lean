import Mesh
import Mathlib.Tactic.NormNum.Prime

namespace RecordGapResearch

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block12_mesh28 : Mesh 72 147221 151429 := by
  have h0 : Nat.Prime 147221 := by norm_num
  have h1 : Nat.Prime 147293 := by norm_num
  have h2 : Nat.Prime 147353 := by norm_num
  have h3 : Nat.Prime 147419 := by norm_num
  have h4 : Nat.Prime 147487 := by norm_num
  have h5 : Nat.Prime 147557 := by norm_num
  have h6 : Nat.Prime 147629 := by norm_num
  have h7 : Nat.Prime 147689 := by norm_num
  have h8 : Nat.Prime 147761 := by norm_num
  have h9 : Nat.Prime 147827 := by norm_num
  have h10 : Nat.Prime 147881 := by norm_num
  have h11 : Nat.Prime 147949 := by norm_num
  have h12 : Nat.Prime 148021 := by norm_num
  have h13 : Nat.Prime 148091 := by norm_num
  have h14 : Nat.Prime 148157 := by norm_num
  have h15 : Nat.Prime 148229 := by norm_num
  have h16 : Nat.Prime 148301 := by norm_num
  have h17 : Nat.Prime 148367 := by norm_num
  have h18 : Nat.Prime 148439 := by norm_num
  have h19 : Nat.Prime 148501 := by norm_num
  have h20 : Nat.Prime 148573 := by norm_num
  have h21 : Nat.Prime 148639 := by norm_num
  have h22 : Nat.Prime 148711 := by norm_num
  have h23 : Nat.Prime 148783 := by norm_num
  have h24 : Nat.Prime 148853 := by norm_num
  have h25 : Nat.Prime 148921 := by norm_num
  have h26 : Nat.Prime 148991 := by norm_num
  have h27 : Nat.Prime 149059 := by norm_num
  have h28 : Nat.Prime 149119 := by norm_num
  have h29 : Nat.Prime 149183 := by norm_num
  have h30 : Nat.Prime 149251 := by norm_num
  have h31 : Nat.Prime 149323 := by norm_num
  have h32 : Nat.Prime 149393 := by norm_num
  have h33 : Nat.Prime 149459 := by norm_num
  have h34 : Nat.Prime 149531 := by norm_num
  have h35 : Nat.Prime 149603 := by norm_num
  have h36 : Nat.Prime 149629 := by norm_num
  have h37 : Nat.Prime 149689 := by norm_num
  have h38 : Nat.Prime 149759 := by norm_num
  have h39 : Nat.Prime 149827 := by norm_num
  have h40 : Nat.Prime 149899 := by norm_num
  have h41 : Nat.Prime 149971 := by norm_num
  have h42 : Nat.Prime 150041 := by norm_num
  have h43 : Nat.Prime 150107 := by norm_num
  have h44 : Nat.Prime 150169 := by norm_num
  have h45 : Nat.Prime 150239 := by norm_num
  have h46 : Nat.Prime 150301 := by norm_num
  have h47 : Nat.Prime 150373 := by norm_num
  have h48 : Nat.Prime 150439 := by norm_num
  have h49 : Nat.Prime 150503 := by norm_num
  have h50 : Nat.Prime 150571 := by norm_num
  have h51 : Nat.Prime 150617 := by norm_num
  have h52 : Nat.Prime 150659 := by norm_num
  have h53 : Nat.Prime 150721 := by norm_num
  have h54 : Nat.Prime 150791 := by norm_num
  have h55 : Nat.Prime 150847 := by norm_num
  have h56 : Nat.Prime 150919 := by norm_num
  have h57 : Nat.Prime 150991 := by norm_num
  have h58 : Nat.Prime 151057 := by norm_num
  have h59 : Nat.Prime 151121 := by norm_num
  have h60 : Nat.Prime 151189 := by norm_num
  have h61 : Nat.Prime 151253 := by norm_num
  have h62 : Nat.Prime 151303 := by norm_num
  have h63 : Nat.Prime 151357 := by norm_num
  have h64 : Nat.Prime 151429 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.step h14 h15 (by decide) (by decide) (Mesh.step h15 h16 (by decide) (by decide) (Mesh.step h16 h17 (by decide) (by decide) (Mesh.step h17 h18 (by decide) (by decide) (Mesh.step h18 h19 (by decide) (by decide) (Mesh.step h19 h20 (by decide) (by decide) (Mesh.step h20 h21 (by decide) (by decide) (Mesh.step h21 h22 (by decide) (by decide) (Mesh.step h22 h23 (by decide) (by decide) (Mesh.step h23 h24 (by decide) (by decide) (Mesh.step h24 h25 (by decide) (by decide) (Mesh.step h25 h26 (by decide) (by decide) (Mesh.step h26 h27 (by decide) (by decide) (Mesh.step h27 h28 (by decide) (by decide) (Mesh.step h28 h29 (by decide) (by decide) (Mesh.step h29 h30 (by decide) (by decide) (Mesh.step h30 h31 (by decide) (by decide) (Mesh.step h31 h32 (by decide) (by decide) (Mesh.step h32 h33 (by decide) (by decide) (Mesh.step h33 h34 (by decide) (by decide) (Mesh.step h34 h35 (by decide) (by decide) (Mesh.step h35 h36 (by decide) (by decide) (Mesh.step h36 h37 (by decide) (by decide) (Mesh.step h37 h38 (by decide) (by decide) (Mesh.step h38 h39 (by decide) (by decide) (Mesh.step h39 h40 (by decide) (by decide) (Mesh.step h40 h41 (by decide) (by decide) (Mesh.step h41 h42 (by decide) (by decide) (Mesh.step h42 h43 (by decide) (by decide) (Mesh.step h43 h44 (by decide) (by decide) (Mesh.step h44 h45 (by decide) (by decide) (Mesh.step h45 h46 (by decide) (by decide) (Mesh.step h46 h47 (by decide) (by decide) (Mesh.step h47 h48 (by decide) (by decide) (Mesh.step h48 h49 (by decide) (by decide) (Mesh.step h49 h50 (by decide) (by decide) (Mesh.step h50 h51 (by decide) (by decide) (Mesh.step h51 h52 (by decide) (by decide) (Mesh.step h52 h53 (by decide) (by decide) (Mesh.step h53 h54 (by decide) (by decide) (Mesh.step h54 h55 (by decide) (by decide) (Mesh.step h55 h56 (by decide) (by decide) (Mesh.step h56 h57 (by decide) (by decide) (Mesh.step h57 h58 (by decide) (by decide) (Mesh.step h58 h59 (by decide) (by decide) (Mesh.step h59 h60 (by decide) (by decide) (Mesh.step h60 h61 (by decide) (by decide) (Mesh.step h61 h62 (by decide) (by decide) (Mesh.step h62 h63 (by decide) (by decide) (Mesh.step h63 h64 (by decide) (by decide) (Mesh.point 151429 h64))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block12_mesh29 : Mesh 72 151429 155521 := by
  have h0 : Nat.Prime 151429 := by norm_num
  have h1 : Nat.Prime 151499 := by norm_num
  have h2 : Nat.Prime 151561 := by norm_num
  have h3 : Nat.Prime 151631 := by norm_num
  have h4 : Nat.Prime 151703 := by norm_num
  have h5 : Nat.Prime 151771 := by norm_num
  have h6 : Nat.Prime 151841 := by norm_num
  have h7 : Nat.Prime 151909 := by norm_num
  have h8 : Nat.Prime 151969 := by norm_num
  have h9 : Nat.Prime 152041 := by norm_num
  have h10 : Nat.Prime 152111 := by norm_num
  have h11 : Nat.Prime 152183 := by norm_num
  have h12 : Nat.Prime 152249 := by norm_num
  have h13 : Nat.Prime 152311 := by norm_num
  have h14 : Nat.Prime 152381 := by norm_num
  have h15 : Nat.Prime 152443 := by norm_num
  have h16 : Nat.Prime 152501 := by norm_num
  have h17 : Nat.Prime 152567 := by norm_num
  have h18 : Nat.Prime 152639 := by norm_num
  have h19 : Nat.Prime 152681 := by norm_num
  have h20 : Nat.Prime 152753 := by norm_num
  have h21 : Nat.Prime 152821 := by norm_num
  have h22 : Nat.Prime 152879 := by norm_num
  have h23 : Nat.Prime 152947 := by norm_num
  have h24 : Nat.Prime 153001 := by norm_num
  have h25 : Nat.Prime 153073 := by norm_num
  have h26 : Nat.Prime 153137 := by norm_num
  have h27 : Nat.Prime 153191 := by norm_num
  have h28 : Nat.Prime 153259 := by norm_num
  have h29 : Nat.Prime 153319 := by norm_num
  have h30 : Nat.Prime 153379 := by norm_num
  have h31 : Nat.Prime 153449 := by norm_num
  have h32 : Nat.Prime 153521 := by norm_num
  have h33 : Nat.Prime 153589 := by norm_num
  have h34 : Nat.Prime 153649 := by norm_num
  have h35 : Nat.Prime 153719 := by norm_num
  have h36 : Nat.Prime 153763 := by norm_num
  have h37 : Nat.Prime 153817 := by norm_num
  have h38 : Nat.Prime 153889 := by norm_num
  have h39 : Nat.Prime 153953 := by norm_num
  have h40 : Nat.Prime 154001 := by norm_num
  have h41 : Nat.Prime 154073 := by norm_num
  have h42 : Nat.Prime 154127 := by norm_num
  have h43 : Nat.Prime 154183 := by norm_num
  have h44 : Nat.Prime 154247 := by norm_num
  have h45 : Nat.Prime 154313 := by norm_num
  have h46 : Nat.Prime 154373 := by norm_num
  have h47 : Nat.Prime 154439 := by norm_num
  have h48 : Nat.Prime 154501 := by norm_num
  have h49 : Nat.Prime 154573 := by norm_num
  have h50 : Nat.Prime 154643 := by norm_num
  have h51 : Nat.Prime 154699 := by norm_num
  have h52 : Nat.Prime 154769 := by norm_num
  have h53 : Nat.Prime 154841 := by norm_num
  have h54 : Nat.Prime 154897 := by norm_num
  have h55 : Nat.Prime 154943 := by norm_num
  have h56 : Nat.Prime 155009 := by norm_num
  have h57 : Nat.Prime 155081 := by norm_num
  have h58 : Nat.Prime 155153 := by norm_num
  have h59 : Nat.Prime 155219 := by norm_num
  have h60 : Nat.Prime 155291 := by norm_num
  have h61 : Nat.Prime 155333 := by norm_num
  have h62 : Nat.Prime 155399 := by norm_num
  have h63 : Nat.Prime 155461 := by norm_num
  have h64 : Nat.Prime 155521 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.step h6 h7 (by decide) (by decide) (Mesh.step h7 h8 (by decide) (by decide) (Mesh.step h8 h9 (by decide) (by decide) (Mesh.step h9 h10 (by decide) (by decide) (Mesh.step h10 h11 (by decide) (by decide) (Mesh.step h11 h12 (by decide) (by decide) (Mesh.step h12 h13 (by decide) (by decide) (Mesh.step h13 h14 (by decide) (by decide) (Mesh.step h14 h15 (by decide) (by decide) (Mesh.step h15 h16 (by decide) (by decide) (Mesh.step h16 h17 (by decide) (by decide) (Mesh.step h17 h18 (by decide) (by decide) (Mesh.step h18 h19 (by decide) (by decide) (Mesh.step h19 h20 (by decide) (by decide) (Mesh.step h20 h21 (by decide) (by decide) (Mesh.step h21 h22 (by decide) (by decide) (Mesh.step h22 h23 (by decide) (by decide) (Mesh.step h23 h24 (by decide) (by decide) (Mesh.step h24 h25 (by decide) (by decide) (Mesh.step h25 h26 (by decide) (by decide) (Mesh.step h26 h27 (by decide) (by decide) (Mesh.step h27 h28 (by decide) (by decide) (Mesh.step h28 h29 (by decide) (by decide) (Mesh.step h29 h30 (by decide) (by decide) (Mesh.step h30 h31 (by decide) (by decide) (Mesh.step h31 h32 (by decide) (by decide) (Mesh.step h32 h33 (by decide) (by decide) (Mesh.step h33 h34 (by decide) (by decide) (Mesh.step h34 h35 (by decide) (by decide) (Mesh.step h35 h36 (by decide) (by decide) (Mesh.step h36 h37 (by decide) (by decide) (Mesh.step h37 h38 (by decide) (by decide) (Mesh.step h38 h39 (by decide) (by decide) (Mesh.step h39 h40 (by decide) (by decide) (Mesh.step h40 h41 (by decide) (by decide) (Mesh.step h41 h42 (by decide) (by decide) (Mesh.step h42 h43 (by decide) (by decide) (Mesh.step h43 h44 (by decide) (by decide) (Mesh.step h44 h45 (by decide) (by decide) (Mesh.step h45 h46 (by decide) (by decide) (Mesh.step h46 h47 (by decide) (by decide) (Mesh.step h47 h48 (by decide) (by decide) (Mesh.step h48 h49 (by decide) (by decide) (Mesh.step h49 h50 (by decide) (by decide) (Mesh.step h50 h51 (by decide) (by decide) (Mesh.step h51 h52 (by decide) (by decide) (Mesh.step h52 h53 (by decide) (by decide) (Mesh.step h53 h54 (by decide) (by decide) (Mesh.step h54 h55 (by decide) (by decide) (Mesh.step h55 h56 (by decide) (by decide) (Mesh.step h56 h57 (by decide) (by decide) (Mesh.step h57 h58 (by decide) (by decide) (Mesh.step h58 h59 (by decide) (by decide) (Mesh.step h59 h60 (by decide) (by decide) (Mesh.step h60 h61 (by decide) (by decide) (Mesh.step h61 h62 (by decide) (by decide) (Mesh.step h62 h63 (by decide) (by decide) (Mesh.step h63 h64 (by decide) (by decide) (Mesh.point 155521 h64))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem block12_mesh30 : Mesh 72 155521 155921 := by
  have h0 : Nat.Prime 155521 := by norm_num
  have h1 : Nat.Prime 155593 := by norm_num
  have h2 : Nat.Prime 155663 := by norm_num
  have h3 : Nat.Prime 155731 := by norm_num
  have h4 : Nat.Prime 155801 := by norm_num
  have h5 : Nat.Prime 155863 := by norm_num
  have h6 : Nat.Prime 155921 := by norm_num
  exact Mesh.step h0 h1 (by decide) (by decide) (Mesh.step h1 h2 (by decide) (by decide) (Mesh.step h2 h3 (by decide) (by decide) (Mesh.step h3 h4 (by decide) (by decide) (Mesh.step h4 h5 (by decide) (by decide) (Mesh.step h5 h6 (by decide) (by decide) (Mesh.point 155921 h6))))))

end RecordGapResearch
