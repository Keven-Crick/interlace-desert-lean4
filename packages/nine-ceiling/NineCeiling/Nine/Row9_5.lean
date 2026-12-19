module
public import NineCeiling.Nine.Values
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 5 from order 8.
theorem Nb9_5_0 : Block 8 9432 [] 4874109942237862334 0 1 :=
  singleCase 8 4874109942237862334 0 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 0) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825296094216132950016) (by decide +kernel)) Nv9_635825296094216132950016) (by decide))
theorem Nb9_5_1 : Block 8 9432 [] 4874109942237862334 1 2 :=
  singleCase 8 4874109942237862334 1 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 1) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_2 : Block 8 9432 [] 4874109942237862334 2 3 :=
  singleCase 8 4874109942237862334 2 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 2) [7, 8, 7] [0, 2, 1, 3, 4, 5, 6, 8, 7] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_3 : Block 8 9432 [] 4874109942237862334 3 4 :=
  singleCase 8 4874109942237862334 3 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 3) [3, 1, 0, 2, 5, 4, 8] [1, 7, 2, 3, 6, 5, 4, 0, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_4 : Block 8 9432 [] 4874109942237862334 4 5 :=
  singleCase 8 4874109942237862334 4 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 4) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_5 : Block 8 9432 [] 4874109942237862334 5 6 :=
  singleCase 8 4874109942237862334 5 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 5) [3, 0, 6, 8] [4, 0, 7, 8, 2, 5, 6, 1, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_6 : Block 8 9432 [] 4874109942237862334 6 7 :=
  singleCase 8 4874109942237862334 6 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 6) [3, 0, 7, 8, 6] [4, 0, 8, 7, 1, 5, 6, 2, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_7 : Block 8 9432 [] 4874109942237862334 7 8 :=
  singleCase 8 4874109942237862334 7 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 7) [0, 1, 3, 6, 4, 8] [3, 4, 6, 1, 7, 2, 8, 5, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_8 : Block 8 9432 [] 4874109942237862334 8 9 :=
  singleCase 8 4874109942237862334 8 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 8) [3, 7, 3] [0, 4, 1, 8, 2, 5, 6, 3, 7] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_9 : Block 8 9432 [] 4874109942237862334 9 10 :=
  singleCase 8 4874109942237862334 9 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 9) [2, 1, 0, 3, 6, 4, 5] [1, 7, 4, 5, 2, 8, 6, 0, 3] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_10 : Block 8 9432 [] 4874109942237862334 10 11 :=
  singleCase 8 4874109942237862334 10 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 10) [3, 1, 2, 0, 7, 5, 8] [3, 4, 8, 1, 5, 6, 7, 0, 2] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_11 : Block 8 9432 [] 4874109942237862334 11 12 :=
  singleCase 8 4874109942237862334 11 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 11) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_12 : Block 8 9432 [] 4874109942237862334 12 13 :=
  singleCase 8 4874109942237862334 12 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 12) [1, 2, 4, 5, 1, 7] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_13 : Block 8 9432 [] 4874109942237862334 13 14 :=
  singleCase 8 4874109942237862334 13 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 13) [2, 3, 0, 6, 8, 2] [4, 3, 1, 2, 8, 5, 6, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_14 : Block 8 9432 [] 4874109942237862334 14 15 :=
  singleCase 8 4874109942237862334 14 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 14) [3, 0, 6, 1, 8] [4, 3, 2, 1, 7, 5, 6, 8, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_15 : Block 8 9432 [] 4874109942237862334 15 16 :=
  singleCase 8 4874109942237862334 15 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 15) [0, 1, 3, 4, 6, 8] [3, 0, 6, 8, 2, 7, 1, 5, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_16 : Block 8 9432 [] 4874109942237862334 16 17 :=
  singleCase 8 4874109942237862334 16 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 16) [6, 7, 6] [0, 5, 1, 8, 2, 4, 3, 6, 7] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_17 : Block 8 9432 [] 4874109942237862334 17 18 :=
  singleCase 8 4874109942237862334 17 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 17) [2, 1, 0, 3, 5, 4, 6] [1, 7, 5, 3, 8, 2, 4, 0, 6] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_18 : Block 8 9432 [] 4874109942237862334 18 19 :=
  singleCase 8 4874109942237862334 18 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 18) [4, 1, 2, 0, 7, 6, 8] [6, 5, 8, 1, 4, 3, 7, 0, 2] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_19 : Block 8 9432 [] 4874109942237862334 19 20 :=
  singleCase 8 4874109942237862334 19 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 19) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_20 : Block 8 9432 [] 4874109942237862334 20 21 :=
  singleCase 8 4874109942237862334 20 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 20) [3, 0, 7, 6, 8] [4, 0, 6, 7, 1, 2, 8, 5, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_21 : Block 8 9432 [] 4874109942237862334 21 22 :=
  singleCase 8 4874109942237862334 21 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 21) [0, 1, 3, 8, 4, 6] [3, 4, 8, 1, 7, 5, 6, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_22 : Block 8 9432 [] 4874109942237862334 22 23 :=
  singleCase 8 4874109942237862334 22 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 22) [0, 2, 6, 8, 3, 4] [3, 4, 7, 2, 8, 5, 6, 1, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_23 : Block 8 9432 [] 4874109942237862334 23 24 :=
  singleCase 8 4874109942237862334 23 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 23) [3, 0, 2, 5, 1, 7] [4, 0, 1, 8, 2, 5, 6, 3, 7] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_24 : Block 8 9432 [] 4874109942237862334 24 25 :=
  singleCase 8 4874109942237862334 24 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 24) [2, 1, 4, 0, 7, 3, 6] [6, 5, 3, 1, 2, 8, 7, 0, 4] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_25 : Block 8 9432 [] 4874109942237862334 25 26 :=
  singleCase 8 4874109942237862334 25 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 25) [] [0, 1, 4, 6, 5, 2, 8, 7, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_26 : Block 8 9432 [] 4874109942237862334 26 27 :=
  singleCase 8 4874109942237862334 26 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 26) [2, 0, 7] [7, 8, 3, 5, 6, 1, 0, 2, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_27 : Block 8 9432 [] 4874109942237862334 27 28 :=
  singleCase 8 4874109942237862334 27 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 27) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_5_28 : Block 8 9432 [] 4874109942237862334 28 29 :=
  singleCase 8 4874109942237862334 28 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 28) [3, 0, 8, 1, 6] [4, 3, 5, 1, 7, 2, 8, 6, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_29 : Block 8 9432 [] 4874109942237862334 29 30 :=
  singleCase 8 4874109942237862334 29 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 29) [0, 1, 3, 4, 8, 6] [3, 0, 8, 6, 5, 7, 1, 2, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_30 : Block 8 9432 [] 4874109942237862334 30 31 :=
  singleCase 8 4874109942237862334 30 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 30) [0, 2, 4, 6, 8, 3] [3, 0, 7, 6, 5, 8, 2, 1, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_31 : Block 8 9432 [] 4874109942237862334 31 32 :=
  singleCase 8 4874109942237862334 31 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 31) [0, 3] [4, 7, 2, 0, 3, 5, 6, 1, 8] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_32 : Block 8 9432 [] 4874109942237862334 32 33 :=
  singleCase 8 4874109942237862334 32 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 32) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_33 : Block 8 9432 [] 4874109942237862334 33 34 :=
  singleCase 8 4874109942237862334 33 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 33) [3, 6, 0, 8] [5, 0, 7, 8, 2, 4, 3, 1, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_34 : Block 8 9432 [] 4874109942237862334 34 35 :=
  singleCase 8 4874109942237862334 34 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 34) [3, 6, 7, 8, 0] [5, 0, 8, 7, 1, 4, 3, 2, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_35 : Block 8 9432 [] 4874109942237862334 35 36 :=
  singleCase 8 4874109942237862334 35 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 35) [0, 1, 3, 6, 5, 8] [6, 5, 3, 1, 7, 2, 8, 4, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_36 : Block 8 9432 [] 4874109942237862334 36 37 :=
  singleCase 8 4874109942237862334 36 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 36) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825314108614776649800) (by decide +kernel)) Nv9_635825314108614776649800) (by decide))
theorem Nb9_5_37 : Block 8 9432 [] 4874109942237862334 37 38 :=
  singleCase 8 4874109942237862334 37 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 37) [0, 1, 3, 6, 8, 5] [7, 1, 8, 3, 5, 6, 4, 0, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_38 : Block 8 9432 [] 4874109942237862334 38 39 :=
  singleCase 8 4874109942237862334 38 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 38) [0, 2, 3, 4, 6, 8] [8, 2, 7, 5, 3, 4, 6, 0, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_39 : Block 8 9432 [] 4874109942237862334 39 40 :=
  singleCase 8 4874109942237862334 39 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 39) [0, 3, 0, 5, 8] [2, 8, 1, 3, 6, 5, 4, 0, 7] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_40 : Block 8 9432 [] 4874109942237862334 40 41 :=
  singleCase 8 4874109942237862334 40 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 40) [6, 0, 7, 3, 8] [5, 0, 3, 7, 1, 2, 8, 4, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_41 : Block 8 9432 [] 4874109942237862334 41 42 :=
  singleCase 8 4874109942237862334 41 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 41) [0, 1, 5, 3, 6, 8] [6, 5, 8, 1, 7, 4, 3, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_42 : Block 8 9432 [] 4874109942237862334 42 43 :=
  singleCase 8 4874109942237862334 42 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 42) [0, 2, 3, 8, 6, 5] [6, 5, 7, 2, 8, 4, 3, 1, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_43 : Block 8 9432 [] 4874109942237862334 43 44 :=
  singleCase 8 4874109942237862334 43 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 43) [6, 0, 2, 4, 1, 7] [5, 0, 1, 8, 2, 4, 3, 6, 7] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_44 : Block 8 9432 [] 4874109942237862334 44 45 :=
  singleCase 8 4874109942237862334 44 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 44) [0, 3, 4, 6, 8, 2] [3, 4, 6, 7, 2, 8, 1, 0, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_45 : Block 8 9432 [] 4874109942237862334 45 46 :=
  singleCase 8 4874109942237862334 45 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 45) [5, 4, 0] [1, 6, 4, 3, 7, 8, 2, 5, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_46 : Block 8 9432 [] 4874109942237862334 46 47 :=
  singleCase 8 4874109942237862334 46 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 46) [0, 5, 4, 6] [7, 3, 6, 5, 1, 8, 2, 4, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_47 : Block 8 9432 [] 4874109942237862334 47 48 :=
  singleCase 8 4874109942237862334 47 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 47) [8, 2, 0, 3, 5, 6] [6, 5, 4, 1, 2, 8, 7, 0, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_48 : Block 8 9432 [] 4874109942237862334 48 49 :=
  singleCase 8 4874109942237862334 48 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 48) [1, 2, 4, 5, 1, 7] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_49 : Block 8 9432 [] 4874109942237862334 49 50 :=
  singleCase 8 4874109942237862334 49 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 49) [2, 3, 6, 0, 8, 2] [5, 6, 1, 2, 8, 4, 3, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_50 : Block 8 9432 [] 4874109942237862334 50 51 :=
  singleCase 8 4874109942237862334 50 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 50) [3, 1, 8, 6, 0] [5, 6, 2, 1, 7, 4, 3, 8, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_51 : Block 8 9432 [] 4874109942237862334 51 52 :=
  singleCase 8 4874109942237862334 51 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 51) [0, 1, 3, 5, 6, 8] [6, 0, 3, 8, 2, 7, 1, 4, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_52 : Block 8 9432 [] 4874109942237862334 52 53 :=
  singleCase 8 4874109942237862334 52 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 52) [0, 3, 8, 2, 5, 6] [6, 5, 3, 7, 2, 8, 1, 0, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_53 : Block 8 9432 [] 4874109942237862334 53 54 :=
  singleCase 8 4874109942237862334 53 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 53) [4, 5, 0] [1, 3, 5, 6, 7, 8, 2, 4, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_54 : Block 8 9432 [] 4874109942237862334 54 55 :=
  singleCase 8 4874109942237862334 54 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 54) [0, 4, 3, 5] [7, 6, 3, 4, 1, 8, 2, 5, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_55 : Block 8 9432 [] 4874109942237862334 55 56 :=
  singleCase 8 4874109942237862334 55 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 55) [8, 2, 0, 6, 4, 3] [3, 4, 5, 1, 2, 8, 7, 0, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_56 : Block 8 9432 [] 4874109942237862334 56 57 :=
  singleCase 8 4874109942237862334 56 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 56) [6, 0, 8, 1, 3] [5, 6, 4, 1, 7, 2, 8, 3, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_57 : Block 8 9432 [] 4874109942237862334 57 58 :=
  singleCase 8 4874109942237862334 57 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 57) [0, 1, 5, 6, 8, 3] [6, 0, 8, 3, 4, 7, 1, 2, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_58 : Block 8 9432 [] 4874109942237862334 58 59 :=
  singleCase 8 4874109942237862334 58 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 58) [0, 2, 3, 5, 8, 6] [6, 0, 7, 3, 4, 8, 2, 1, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_59 : Block 8 9432 [] 4874109942237862334 59 60 :=
  singleCase 8 4874109942237862334 59 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 59) [0, 6] [5, 7, 2, 0, 6, 4, 3, 1, 8] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_60 : Block 8 9432 [] 4874109942237862334 60 61 :=
  singleCase 8 4874109942237862334 60 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 60) [2, 3, 0, 6] [4, 3, 5, 1, 2, 8, 7, 0, 6] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_61 : Block 8 9432 [] 4874109942237862334 61 62 :=
  singleCase 8 4874109942237862334 61 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 61) [3, 0, 1, 6, 8, 2] [1, 0, 8, 4, 3, 6, 5, 2, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_62 : Block 8 9432 [] 4874109942237862334 62 63 :=
  singleCase 8 4874109942237862334 62 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 62) [3, 1, 4, 8, 0, 6] [7, 1, 2, 6, 3, 4, 5, 0, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_63 : Block 8 9432 [] 4874109942237862334 63 64 :=
  singleCase 8 4874109942237862334 63 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 63) [1, 3] [0, 3, 5, 1, 7, 2, 8, 4, 6] (unpack9 635825314108614776649800) (by decide +kernel)) Nv9_635825314108614776649800) (by decide))
theorem Nb9_5_64 : Block 8 9432 [] 4874109942237862334 64 65 :=
  singleCase 8 4874109942237862334 64 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 64) [2, 8] [0, 7, 4, 6, 5, 8, 2, 1, 3] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_65 : Block 8 9432 [] 4874109942237862334 65 66 :=
  singleCase 8 4874109942237862334 65 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 65) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635834519466252987726466) (by decide +kernel)) Nv9_635834519466252987726466) (by decide))
theorem Nb9_5_66 : Block 8 9432 [] 4874109942237862334 66 67 :=
  singleCase 8 4874109942237862334 66 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 66) [3, 1, 2, 0, 4, 5, 8] [1, 7, 8, 3, 5, 6, 4, 0, 2] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_67 : Block 8 9432 [] 4874109942237862334 67 68 :=
  singleCase 8 4874109942237862334 67 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 67) [1, 0] [8, 0, 4, 6, 5, 7, 1, 2, 3] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_68 : Block 8 9432 [] 4874109942237862334 68 69 :=
  singleCase 8 4874109942237862334 68 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 68) [2, 3, 0, 6, 8, 2] [4, 0, 1, 6, 5, 8, 2, 7, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_69 : Block 8 9432 [] 4874109942237862334 69 70 :=
  singleCase 8 4874109942237862334 69 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 69) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_70 : Block 8 9432 [] 4874109942237862334 70 71 :=
  singleCase 8 4874109942237862334 70 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 70) [0, 3, 4, 8, 7, 6] [3, 4, 5, 7, 1, 2, 8, 6, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_71 : Block 8 9432 [] 4874109942237862334 71 72 :=
  singleCase 8 4874109942237862334 71 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 71) [3, 0, 1, 8, 6] [4, 0, 2, 6, 5, 7, 1, 8, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_72 : Block 8 9432 [] 4874109942237862334 72 73 :=
  singleCase 8 4874109942237862334 72 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 72) [2, 1, 4, 0, 5, 6, 3] [1, 7, 3, 5, 8, 2, 6, 0, 4] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_73 : Block 8 9432 [] 4874109942237862334 73 74 :=
  singleCase 8 4874109942237862334 73 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 73) [1, 0] [3, 0, 2, 6, 5, 7, 1, 4, 8] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_74 : Block 8 9432 [] 4874109942237862334 74 75 :=
  singleCase 8 4874109942237862334 74 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 74) [5, 6] [0, 7, 2, 3, 4, 6, 5, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_75 : Block 8 9432 [] 4874109942237862334 75 76 :=
  singleCase 8 4874109942237862334 75 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 75) [3, 1, 0, 2, 5, 7, 8] [3, 4, 2, 1, 6, 5, 7, 0, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_76 : Block 8 9432 [] 4874109942237862334 76 77 :=
  singleCase 8 4874109942237862334 76 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 76) [3, 0, 6, 8] [4, 3, 7, 6, 5, 2, 8, 1, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_77 : Block 8 9432 [] 4874109942237862334 77 78 :=
  singleCase 8 4874109942237862334 77 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 77) [0, 4, 2, 5, 7, 1] [3, 0, 2, 6, 5, 7, 1, 4, 8] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_78 : Block 8 9432 [] 4874109942237862334 78 79 :=
  singleCase 8 4874109942237862334 78 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 78) [0, 3, 4, 7, 6, 8] [3, 0, 5, 7, 1, 2, 8, 6, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_79 : Block 8 9432 [] 4874109942237862334 79 80 :=
  singleCase 8 4874109942237862334 79 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 79) [3, 0, 6, 7, 8] [4, 3, 8, 6, 5, 1, 7, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_80 : Block 8 9432 [] 4874109942237862334 80 81 :=
  singleCase 8 4874109942237862334 80 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 80) [2, 1, 4, 3, 5, 0, 6] [1, 7, 6, 3, 2, 8, 4, 0, 5] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_81 : Block 8 9432 [] 4874109942237862334 81 82 :=
  singleCase 8 4874109942237862334 81 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 81) [1, 0] [6, 0, 2, 3, 4, 7, 1, 5, 8] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_82 : Block 8 9432 [] 4874109942237862334 82 83 :=
  singleCase 8 4874109942237862334 82 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 82) [4, 3] [0, 7, 2, 6, 5, 3, 4, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_83 : Block 8 9432 [] 4874109942237862334 83 84 :=
  singleCase 8 4874109942237862334 83 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 83) [4, 1, 0, 6, 2, 7, 8] [6, 5, 2, 1, 3, 4, 7, 0, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_84 : Block 8 9432 [] 4874109942237862334 84 85 :=
  singleCase 8 4874109942237862334 84 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 84) [0, 3, 4, 6, 7, 8] [3, 4, 2, 6, 5, 1, 7, 8, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_85 : Block 8 9432 [] 4874109942237862334 85 86 :=
  singleCase 8 4874109942237862334 85 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 85) [3, 0, 1, 6, 8] [4, 0, 5, 8, 2, 7, 1, 6, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_86 : Block 8 9432 [] 4874109942237862334 86 87 :=
  singleCase 8 4874109942237862334 86 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 86) [0, 1, 2, 3, 5, 7] [4, 8, 1, 5, 6, 3, 0, 2, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_87 : Block 8 9432 [] 4874109942237862334 87 88 :=
  singleCase 8 4874109942237862334 87 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 87) [0, 3, 4, 6, 8] [3, 4, 1, 6, 5, 2, 8, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_88 : Block 8 9432 [] 4874109942237862334 88 89 :=
  singleCase 8 4874109942237862334 88 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 88) [2, 8] [0, 7, 4, 6, 5, 8, 2, 1, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_89 : Block 8 9432 [] 4874109942237862334 89 90 :=
  singleCase 8 4874109942237862334 89 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 89) [2, 1, 0, 3, 5, 6, 7] [3, 4, 5, 1, 8, 2, 7, 0, 6] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_90 : Block 8 9432 [] 4874109942237862334 90 91 :=
  singleCase 8 4874109942237862334 90 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 90) [1, 2, 4, 5, 1, 7] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635834519466252987726466) (by decide +kernel)) Nv9_635834519466252987726466) (by decide))
theorem Nb9_5_91 : Block 8 9432 [] 4874109942237862334 91 92 :=
  singleCase 8 4874109942237862334 91 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 91) [1, 3] [0, 3, 2, 6, 5, 7, 1, 4, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_92 : Block 8 9432 [] 4874109942237862334 92 93 :=
  singleCase 8 4874109942237862334 92 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 92) [0, 3, 4, 7, 8, 6] [3, 0, 2, 7, 1, 5, 6, 8, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_93 : Block 8 9432 [] 4874109942237862334 93 94 :=
  singleCase 8 4874109942237862334 93 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 93) [3, 0, 8, 7, 6] [4, 3, 6, 7, 1, 2, 8, 5, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_94 : Block 8 9432 [] 4874109942237862334 94 95 :=
  singleCase 8 4874109942237862334 94 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 94) [4, 3] [0, 7, 2, 4, 3, 5, 6, 1, 8] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_95 : Block 8 9432 [] 4874109942237862334 95 96 :=
  singleCase 8 4874109942237862334 95 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 95) [0, 3, 4, 6, 8] [3, 0, 1, 8, 2, 5, 6, 7, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_96 : Block 8 9432 [] 4874109942237862334 96 97 :=
  singleCase 8 4874109942237862334 96 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 96) [2, 3, 6, 0, 8, 2] [5, 0, 1, 3, 4, 8, 2, 7, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_97 : Block 8 9432 [] 4874109942237862334 97 98 :=
  singleCase 8 4874109942237862334 97 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 97) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_98 : Block 8 9432 [] 4874109942237862334 98 99 :=
  singleCase 8 4874109942237862334 98 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 98) [0, 6, 5, 8, 7, 3] [6, 5, 4, 7, 1, 2, 8, 3, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_99 : Block 8 9432 [] 4874109942237862334 99 100 :=
  singleCase 8 4874109942237862334 99 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 99) [3, 1, 8, 6, 0] [5, 0, 2, 3, 4, 7, 1, 8, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_100 : Block 8 9432 [] 4874109942237862334 100 101 :=
  singleCase 8 4874109942237862334 100 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 100) [3, 4, 7, 8, 0, 6] [1, 7, 2, 5, 3, 4, 6, 0, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_101 : Block 8 9432 [] 4874109942237862334 101 102 :=
  singleCase 8 4874109942237862334 101 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 101) [3, 6, 0, 8] [2, 7, 0, 4, 6, 3, 5, 1, 8] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_5_102 : Block 8 9432 [] 4874109942237862334 102 103 :=
  singleCase 8 4874109942237862334 102 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 102) [0, 3, 2, 6] [5, 6, 3, 1, 8, 2, 7, 0, 4] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_103 : Block 8 9432 [] 4874109942237862334 103 104 :=
  singleCase 8 4874109942237862334 103 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 103) [0, 3, 6, 5, 8] [2, 8, 1, 3, 5, 6, 4, 0, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_104 : Block 8 9432 [] 4874109942237862334 104 105 :=
  singleCase 8 4874109942237862334 104 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 104) [0, 3, 6, 5, 7, 8] [6, 5, 2, 3, 4, 1, 7, 8, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_105 : Block 8 9432 [] 4874109942237862334 105 106 :=
  singleCase 8 4874109942237862334 105 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 105) [6, 0, 1, 3, 8] [5, 0, 4, 8, 2, 7, 1, 3, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_106 : Block 8 9432 [] 4874109942237862334 106 107 :=
  singleCase 8 4874109942237862334 106 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 106) [0, 1, 2, 4, 6, 7] [5, 8, 1, 4, 3, 6, 0, 2, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_107 : Block 8 9432 [] 4874109942237862334 107 108 :=
  singleCase 8 4874109942237862334 107 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 107) [0, 3, 6, 5, 8] [6, 5, 1, 3, 4, 2, 8, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_108 : Block 8 9432 [] 4874109942237862334 108 109 :=
  singleCase 8 4874109942237862334 108 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 108) [3, 0, 5, 4] [1, 5, 3, 4, 7, 8, 2, 6, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_109 : Block 8 9432 [] 4874109942237862334 109 110 :=
  singleCase 8 4874109942237862334 109 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 109) [0, 6, 3, 8, 2] [4, 3, 5, 7, 2, 8, 1, 0, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_110 : Block 8 9432 [] 4874109942237862334 110 111 :=
  singleCase 8 4874109942237862334 110 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 110) [6, 0, 3, 8, 2] [5, 6, 3, 1, 2, 8, 7, 0, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_111 : Block 8 9432 [] 4874109942237862334 111 112 :=
  singleCase 8 4874109942237862334 111 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 111) [4, 5, 0] [7, 4, 5, 6, 1, 8, 2, 3, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_112 : Block 8 9432 [] 4874109942237862334 112 113 :=
  singleCase 8 4874109942237862334 112 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 112) [3, 6, 0, 8] [5, 6, 7, 3, 4, 2, 8, 1, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_113 : Block 8 9432 [] 4874109942237862334 113 114 :=
  singleCase 8 4874109942237862334 113 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 113) [0, 5, 2, 4, 7, 1] [6, 0, 2, 3, 4, 7, 1, 5, 8] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_114 : Block 8 9432 [] 4874109942237862334 114 115 :=
  singleCase 8 4874109942237862334 114 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 114) [0, 5, 6, 7, 3, 8] [6, 0, 4, 7, 1, 2, 8, 3, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_115 : Block 8 9432 [] 4874109942237862334 115 116 :=
  singleCase 8 4874109942237862334 115 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 115) [3, 6, 0, 7, 8] [5, 6, 8, 3, 4, 1, 7, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_116 : Block 8 9432 [] 4874109942237862334 116 117 :=
  singleCase 8 4874109942237862334 116 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 116) [4, 6, 0, 5] [1, 4, 6, 5, 7, 8, 2, 3, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_117 : Block 8 9432 [] 4874109942237862334 117 118 :=
  singleCase 8 4874109942237862334 117 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 117) [0, 3, 6, 8, 2] [5, 6, 4, 7, 2, 8, 1, 0, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_118 : Block 8 9432 [] 4874109942237862334 118 119 :=
  singleCase 8 4874109942237862334 118 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 118) [3, 0, 6, 8, 2] [4, 3, 6, 1, 2, 8, 7, 0, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_119 : Block 8 9432 [] 4874109942237862334 119 120 :=
  singleCase 8 4874109942237862334 119 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 119) [5, 4, 0] [7, 5, 4, 3, 1, 8, 2, 6, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_120 : Block 8 9432 [] 4874109942237862334 120 121 :=
  singleCase 8 4874109942237862334 120 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 120) [0, 3, 6, 7, 8, 5] [6, 0, 2, 7, 1, 4, 3, 8, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_121 : Block 8 9432 [] 4874109942237862334 121 122 :=
  singleCase 8 4874109942237862334 121 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 121) [6, 0, 8, 7, 3] [5, 6, 3, 7, 1, 2, 8, 4, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_122 : Block 8 9432 [] 4874109942237862334 122 123 :=
  singleCase 8 4874109942237862334 122 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 122) [5, 6] [0, 7, 2, 5, 6, 4, 3, 1, 8] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_123 : Block 8 9432 [] 4874109942237862334 123 124 :=
  singleCase 8 4874109942237862334 123 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 123) [0, 3, 5, 6, 8] [6, 0, 1, 8, 2, 4, 3, 7, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_124 : Block 8 9432 [] 4874109942237862334 124 125 :=
  singleCase 8 4874109942237862334 124 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 124) [3, 0, 4, 6, 8] [2, 8, 7, 6, 3, 4, 5, 0, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_125 : Block 8 9432 [] 4874109942237862334 125 126 :=
  singleCase 8 4874109942237862334 125 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 125) [0, 3, 5, 8] [2, 8, 7, 3, 5, 6, 4, 0, 1] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_126 : Block 8 9432 [] 4874109942237862334 126 127 :=
  singleCase 8 4874109942237862334 126 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 126) [3, 0, 5, 6, 8] [2, 1, 0, 4, 5, 3, 6, 7, 8] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_5_127 : Block 8 9432 [] 4874109942237862334 127 128 :=
  singleCase 8 4874109942237862334 127 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 127) [3, 0, 1, 6, 7, 8] [8, 0, 1, 4, 3, 6, 5, 7, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_128 : Block 8 9432 [] 4874109942237862334 128 129 :=
  singleCase 8 4874109942237862334 128 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 128) [] [0, 1, 5, 8, 2, 4, 3, 7, 6] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_129 : Block 8 9432 [] 4874109942237862334 129 130 :=
  singleCase 8 4874109942237862334 129 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 129) [3, 6, 8, 0] [2, 0, 7, 3, 4, 5, 6, 1, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_130 : Block 8 9432 [] 4874109942237862334 130 131 :=
  singleCase 8 4874109942237862334 130 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 130) [1, 2, 4, 5, 1, 7] [0, 1, 4, 6, 5, 2, 8, 7, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_131 : Block 8 9432 [] 4874109942237862334 131 132 :=
  singleCase 8 4874109942237862334 131 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 131) [3, 4, 3, 6, 8, 0] [2, 8, 1, 4, 3, 5, 6, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_132 : Block 8 9432 [] 4874109942237862334 132 133 :=
  singleCase 8 4874109942237862334 132 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 132) [] [0, 1, 5, 3, 4, 2, 8, 7, 6] (unpack9 635825314108614776649800) (by decide +kernel)) Nv9_635825314108614776649800) (by decide))
theorem Nb9_5_133 : Block 8 9432 [] 4874109942237862334 133 134 :=
  singleCase 8 4874109942237862334 133 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 133) [0, 1, 2, 8, 6, 3] [7, 1, 6, 3, 2, 8, 4, 0, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_134 : Block 8 9432 [] 4874109942237862334 134 135 :=
  singleCase 8 4874109942237862334 134 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 134) [0, 2, 1, 8, 6, 3] [3, 0, 8, 7, 1, 6, 5, 2, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_135 : Block 8 9432 [] 4874109942237862334 135 136 :=
  singleCase 8 4874109942237862334 135 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 135) [4, 2, 0] [1, 3, 2, 8, 7, 6, 5, 4, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_136 : Block 8 9432 [] 4874109942237862334 136 137 :=
  singleCase 8 4874109942237862334 136 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 136) [6, 8, 7, 3, 0] [2, 0, 3, 7, 1, 5, 6, 4, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_137 : Block 8 9432 [] 4874109942237862334 137 138 :=
  singleCase 8 4874109942237862334 137 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 137) [0, 1, 2, 3, 6, 8] [6, 5, 8, 4, 3, 1, 7, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_138 : Block 8 9432 [] 4874109942237862334 138 139 :=
  singleCase 8 4874109942237862334 138 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 138) [6, 1, 3, 8, 0] [2, 8, 4, 1, 7, 5, 6, 3, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_139 : Block 8 9432 [] 4874109942237862334 139 140 :=
  singleCase 8 4874109942237862334 139 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 139) [0, 1, 2, 6, 3, 8] [8, 0, 6, 3, 4, 7, 1, 5, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_140 : Block 8 9432 [] 4874109942237862334 140 141 :=
  singleCase 8 4874109942237862334 140 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 140) [0, 3, 4, 6, 8, 5] [3, 4, 8, 7, 5, 6, 1, 0, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_141 : Block 8 9432 [] 4874109942237862334 141 142 :=
  singleCase 8 4874109942237862334 141 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 141) [2, 4, 0] [1, 8, 4, 3, 7, 6, 5, 2, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_142 : Block 8 9432 [] 4874109942237862334 142 143 :=
  singleCase 8 4874109942237862334 142 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 142) [3, 0, 5, 8] [4, 3, 2, 1, 5, 6, 7, 0, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_143 : Block 8 9432 [] 4874109942237862334 143 144 :=
  singleCase 8 4874109942237862334 143 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 143) [3, 0, 1, 8, 6, 5] [1, 0, 6, 4, 3, 8, 2, 5, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_144 : Block 8 9432 [] 4874109942237862334 144 145 :=
  singleCase 8 4874109942237862334 144 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 144) [3, 8, 7, 6, 0] [2, 0, 6, 7, 1, 4, 3, 5, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_145 : Block 8 9432 [] 4874109942237862334 145 146 :=
  singleCase 8 4874109942237862334 145 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 145) [0, 1, 2, 3, 6, 8] [3, 4, 8, 5, 6, 1, 7, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_146 : Block 8 9432 [] 4874109942237862334 146 147 :=
  singleCase 8 4874109942237862334 146 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 146) [3, 1, 6, 8, 0] [2, 8, 5, 1, 7, 4, 3, 6, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_147 : Block 8 9432 [] 4874109942237862334 147 148 :=
  singleCase 8 4874109942237862334 147 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 147) [0, 1, 2, 3, 6, 8] [8, 0, 3, 6, 5, 7, 1, 4, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_148 : Block 8 9432 [] 4874109942237862334 148 149 :=
  singleCase 8 4874109942237862334 148 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 148) [0, 3, 8, 2, 5, 6] [6, 5, 7, 3, 2, 8, 4, 0, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_149 : Block 8 9432 [] 4874109942237862334 149 150 :=
  singleCase 8 4874109942237862334 149 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 149) [0, 2, 3, 0, 6] [5, 6, 1, 3, 8, 2, 4, 0, 7] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_150 : Block 8 9432 [] 4874109942237862334 150 151 :=
  singleCase 8 4874109942237862334 150 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 150) [0, 4, 2, 3] [7, 8, 3, 4, 1, 6, 5, 2, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_151 : Block 8 9432 [] 4874109942237862334 151 152 :=
  singleCase 8 4874109942237862334 151 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 151) [6, 5, 0, 8, 4, 3] [3, 4, 2, 1, 5, 6, 7, 0, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_152 : Block 8 9432 [] 4874109942237862334 152 153 :=
  singleCase 8 4874109942237862334 152 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 152) [0, 3, 5, 6, 8, 2] [8, 2, 7, 3, 4, 6, 5, 1, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_153 : Block 8 9432 [] 4874109942237862334 153 154 :=
  singleCase 8 4874109942237862334 153 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 153) [8, 0, 4, 5, 1, 7] [2, 0, 1, 3, 4, 5, 6, 8, 7] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_154 : Block 8 9432 [] 4874109942237862334 154 155 :=
  singleCase 8 4874109942237862334 154 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 154) [0, 2, 3, 5, 6, 8] [8, 0, 7, 3, 4, 6, 5, 1, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_155 : Block 8 9432 [] 4874109942237862334 155 156 :=
  singleCase 8 4874109942237862334 155 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 155) [0, 8] [2, 7, 5, 0, 8, 4, 3, 1, 6] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_156 : Block 8 9432 [] 4874109942237862334 156 157 :=
  singleCase 8 4874109942237862334 156 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 156) [0, 2, 4, 8] [7, 3, 8, 2, 1, 6, 5, 4, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_157 : Block 8 9432 [] 4874109942237862334 157 158 :=
  singleCase 8 4874109942237862334 157 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 157) [6, 5, 0, 3, 2, 8] [8, 2, 4, 1, 5, 6, 7, 0, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_158 : Block 8 9432 [] 4874109942237862334 158 159 :=
  singleCase 8 4874109942237862334 158 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 158) [3, 1, 4, 6, 0, 8] [7, 1, 5, 8, 3, 4, 2, 0, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_159 : Block 8 9432 [] 4874109942237862334 159 160 :=
  singleCase 8 4874109942237862334 159 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 159) [1, 3] [0, 3, 2, 1, 7, 5, 6, 4, 8] (unpack9 635825314108614776649800) (by decide +kernel)) Nv9_635825314108614776649800) (by decide))
theorem Nb9_5_160 : Block 8 9432 [] 4874109942237862334 160 161 :=
  singleCase 8 4874109942237862334 160 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 160) [] [0, 1, 4, 6, 5, 2, 8, 7, 3] (unpack9 635825314108614776649800) (by decide +kernel)) Nv9_635825314108614776649800) (by decide))
theorem Nb9_5_161 : Block 8 9432 [] 4874109942237862334 161 162 :=
  singleCase 8 4874109942237862334 161 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 161) [0, 1, 2, 8, 3, 6] [7, 1, 3, 6, 2, 8, 5, 0, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_162 : Block 8 9432 [] 4874109942237862334 162 163 :=
  singleCase 8 4874109942237862334 162 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 162) [0, 2, 1, 8, 3, 6] [6, 0, 8, 7, 1, 3, 4, 2, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_163 : Block 8 9432 [] 4874109942237862334 163 164 :=
  singleCase 8 4874109942237862334 163 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 163) [5, 2, 0] [1, 6, 2, 8, 7, 3, 4, 5, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_164 : Block 8 9432 [] 4874109942237862334 164 165 :=
  singleCase 8 4874109942237862334 164 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 164) [0, 3, 0] [7, 4, 2, 0, 1, 5, 6, 3, 8] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_165 : Block 8 9432 [] 4874109942237862334 165 166 :=
  singleCase 8 4874109942237862334 165 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 165) [2, 1, 0, 4, 5] [7, 8, 3, 5, 6, 1, 0, 2, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_166 : Block 8 9432 [] 4874109942237862334 166 167 :=
  singleCase 8 4874109942237862334 166 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 166) [3, 0, 7, 8, 6] [1, 0, 8, 3, 4, 5, 6, 2, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_167 : Block 8 9432 [] 4874109942237862334 167 168 :=
  singleCase 8 4874109942237862334 167 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 167) [3, 0, 6, 5, 7, 8] [1, 7, 2, 3, 4, 6, 5, 8, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_168 : Block 8 9432 [] 4874109942237862334 168 169 :=
  singleCase 8 4874109942237862334 168 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 168) [0, 4, 2, 6, 8, 3] [3, 4, 7, 6, 2, 8, 5, 0, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_169 : Block 8 9432 [] 4874109942237862334 169 170 :=
  singleCase 8 4874109942237862334 169 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 169) [0, 2, 3, 6, 0] [4, 3, 1, 5, 2, 8, 6, 0, 7] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_170 : Block 8 9432 [] 4874109942237862334 170 171 :=
  singleCase 8 4874109942237862334 170 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 170) [0, 5, 2, 6] [7, 8, 6, 5, 1, 3, 4, 2, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_171 : Block 8 9432 [] 4874109942237862334 171 172 :=
  singleCase 8 4874109942237862334 171 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 171) [3, 4, 0, 8, 5, 6] [6, 5, 2, 7, 3, 4, 1, 0, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_172 : Block 8 9432 [] 4874109942237862334 172 173 :=
  singleCase 8 4874109942237862334 172 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 172) [6, 0, 3, 7, 8] [1, 0, 3, 8, 2, 5, 6, 4, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_173 : Block 8 9432 [] 4874109942237862334 173 174 :=
  singleCase 8 4874109942237862334 173 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 173) [6, 0, 7, 8, 2, 3] [1, 7, 4, 2, 8, 5, 6, 3, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_174 : Block 8 9432 [] 4874109942237862334 174 175 :=
  singleCase 8 4874109942237862334 174 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 174) [0, 2, 1, 3, 8, 6] [7, 1, 6, 2, 8, 4, 3, 5, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_175 : Block 8 9432 [] 4874109942237862334 175 176 :=
  singleCase 8 4874109942237862334 175 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 175) [0, 1, 2, 8, 6, 3] [7, 0, 6, 3, 4, 8, 2, 5, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_176 : Block 8 9432 [] 4874109942237862334 176 177 :=
  singleCase 8 4874109942237862334 176 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 176) [0, 3, 1, 6, 5, 8] [8, 0, 6, 7, 1, 3, 4, 5, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_177 : Block 8 9432 [] 4874109942237862334 177 178 :=
  singleCase 8 4874109942237862334 177 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 177) [2, 5, 0] [1, 8, 5, 6, 7, 3, 4, 2, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_178 : Block 8 9432 [] 4874109942237862334 178 179 :=
  singleCase 8 4874109942237862334 178 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 178) [4, 6, 0, 8] [5, 6, 2, 1, 4, 3, 7, 0, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_179 : Block 8 9432 [] 4874109942237862334 179 180 :=
  singleCase 8 4874109942237862334 179 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 179) [3, 4, 6, 8, 1, 0] [1, 0, 3, 5, 6, 8, 2, 4, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_180 : Block 8 9432 [] 4874109942237862334 180 181 :=
  singleCase 8 4874109942237862334 180 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 180) [3, 0, 6, 7, 8] [1, 0, 6, 8, 2, 4, 3, 5, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_181 : Block 8 9432 [] 4874109942237862334 181 182 :=
  singleCase 8 4874109942237862334 181 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 181) [3, 0, 7, 8, 2, 6] [1, 7, 5, 2, 8, 4, 3, 6, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_182 : Block 8 9432 [] 4874109942237862334 182 183 :=
  singleCase 8 4874109942237862334 182 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 182) [0, 2, 1, 6, 8, 3] [7, 1, 3, 2, 8, 5, 6, 4, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_183 : Block 8 9432 [] 4874109942237862334 183 184 :=
  singleCase 8 4874109942237862334 183 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 183) [0, 1, 2, 8, 3, 6] [7, 0, 3, 6, 5, 8, 2, 4, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_184 : Block 8 9432 [] 4874109942237862334 184 185 :=
  singleCase 8 4874109942237862334 184 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 184) [0, 2, 5, 8] [7, 6, 8, 2, 1, 3, 4, 5, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_185 : Block 8 9432 [] 4874109942237862334 185 186 :=
  singleCase 8 4874109942237862334 185 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 185) [3, 4, 0, 6, 2, 8] [8, 2, 5, 7, 3, 4, 1, 0, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_186 : Block 8 9432 [] 4874109942237862334 186 187 :=
  singleCase 8 4874109942237862334 186 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 186) [6, 1, 3, 0, 5, 8] [7, 1, 4, 2, 5, 6, 8, 0, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_187 : Block 8 9432 [] 4874109942237862334 187 188 :=
  singleCase 8 4874109942237862334 187 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 187) [1, 6] [0, 6, 2, 1, 7, 4, 3, 5, 8] (unpack9 635825314108614776649800) (by decide +kernel)) Nv9_635825314108614776649800) (by decide))
theorem Nb9_5_188 : Block 8 9432 [] 4874109942237862334 188 189 :=
  singleCase 8 4874109942237862334 188 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 188) [0, 3, 1, 6, 4, 8] [7, 1, 8, 4, 3, 5, 6, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_189 : Block 8 9432 [] 4874109942237862334 189 190 :=
  singleCase 8 4874109942237862334 189 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 189) [0, 1, 3, 4, 8, 6] [7, 0, 8, 4, 3, 5, 6, 2, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_190 : Block 8 9432 [] 4874109942237862334 190 191 :=
  singleCase 8 4874109942237862334 190 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 190) [0, 2, 4, 5, 0, 7] [1, 0, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_191 : Block 8 9432 [] 4874109942237862334 191 192 :=
  singleCase 8 4874109942237862334 191 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 191) [0, 3] [1, 3, 2, 0, 7, 5, 6, 4, 8] (unpack9 635825296094216267167752) (by decide +kernel)) Nv9_635825296094216267167752) (by decide))
theorem Nb9_5_192 : Block 8 9432 [] 4874109942237862334 192 193 :=
  singleCase 8 4874109942237862334 192 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 192) [3, 4, 3, 6, 8, 0] [2, 0, 1, 4, 3, 5, 6, 7, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_193 : Block 8 9432 [] 4874109942237862334 193 194 :=
  singleCase 8 4874109942237862334 193 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 193) [] [0, 1, 5, 8, 2, 4, 3, 7, 6] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_194 : Block 8 9432 [] 4874109942237862334 194 195 :=
  singleCase 8 4874109942237862334 194 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 194) [3, 6, 8, 0] [2, 8, 7, 3, 4, 5, 6, 1, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_195 : Block 8 9432 [] 4874109942237862334 195 196 :=
  singleCase 8 4874109942237862334 195 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 195) [0, 2, 4, 5, 7, 1] [8, 0, 4, 6, 5, 7, 1, 2, 3] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_196 : Block 8 9432 [] 4874109942237862334 196 197 :=
  singleCase 8 4874109942237862334 196 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 196) [3, 4, 7, 6, 0, 8] [1, 7, 5, 2, 3, 4, 8, 0, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_197 : Block 8 9432 [] 4874109942237862334 197 198 :=
  singleCase 8 4874109942237862334 197 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 197) [3, 6, 8, 0] [5, 7, 0, 2, 3, 8, 4, 1, 6] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_5_198 : Block 8 9432 [] 4874109942237862334 198 199 :=
  singleCase 8 4874109942237862334 198 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 198) [2, 0, 4, 8] [1, 4, 8, 2, 7, 6, 5, 3, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_199 : Block 8 9432 [] 4874109942237862334 199 200 :=
  singleCase 8 4874109942237862334 199 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 199) [0, 3, 6, 5, 8] [2, 8, 4, 7, 5, 6, 1, 0, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_200 : Block 8 9432 [] 4874109942237862334 200 201 :=
  singleCase 8 4874109942237862334 200 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 200) [0, 3, 7, 6, 8, 2] [8, 2, 5, 3, 4, 1, 7, 6, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_201 : Block 8 9432 [] 4874109942237862334 201 202 :=
  singleCase 8 4874109942237862334 201 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 201) [6, 1, 3, 8, 0] [2, 0, 4, 6, 5, 7, 1, 3, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_202 : Block 8 9432 [] 4874109942237862334 202 203 :=
  singleCase 8 4874109942237862334 202 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 202) [0, 2, 7, 6, 3, 8] [8, 0, 5, 7, 1, 4, 3, 6, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_203 : Block 8 9432 [] 4874109942237862334 203 204 :=
  singleCase 8 4874109942237862334 203 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 203) [6, 8, 0, 7, 3] [2, 8, 3, 6, 5, 1, 7, 4, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_204 : Block 8 9432 [] 4874109942237862334 204 205 :=
  singleCase 8 4874109942237862334 204 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 204) [2, 3, 0, 4] [1, 2, 3, 4, 7, 6, 5, 8, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_205 : Block 8 9432 [] 4874109942237862334 205 206 :=
  singleCase 8 4874109942237862334 205 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 205) [0, 6, 5, 8, 3] [4, 3, 2, 7, 5, 6, 1, 0, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_206 : Block 8 9432 [] 4874109942237862334 206 207 :=
  singleCase 8 4874109942237862334 206 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 206) [3, 0, 4, 6, 8] [5, 6, 7, 8, 3, 4, 2, 0, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_207 : Block 8 9432 [] 4874109942237862334 207 208 :=
  singleCase 8 4874109942237862334 207 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 207) [0, 3, 2, 6] [5, 6, 7, 3, 2, 8, 4, 0, 1] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_208 : Block 8 9432 [] 4874109942237862334 208 209 :=
  singleCase 8 4874109942237862334 208 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 208) [0, 6, 7, 3, 8, 2] [8, 2, 4, 6, 5, 1, 7, 3, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_209 : Block 8 9432 [] 4874109942237862334 209 210 :=
  singleCase 8 4874109942237862334 209 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 209) [3, 1, 6, 8, 0] [2, 0, 5, 3, 4, 7, 1, 6, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_210 : Block 8 9432 [] 4874109942237862334 210 211 :=
  singleCase 8 4874109942237862334 210 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 210) [0, 2, 7, 3, 6, 8] [8, 0, 4, 7, 1, 5, 6, 3, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_211 : Block 8 9432 [] 4874109942237862334 211 212 :=
  singleCase 8 4874109942237862334 211 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 211) [3, 8, 0, 7, 6] [2, 8, 6, 3, 4, 1, 7, 5, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_212 : Block 8 9432 [] 4874109942237862334 212 213 :=
  singleCase 8 4874109942237862334 212 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 212) [0, 3, 5, 8] [2, 8, 3, 1, 6, 5, 7, 0, 4] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_213 : Block 8 9432 [] 4874109942237862334 213 214 :=
  singleCase 8 4874109942237862334 213 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 213) [0, 3, 6, 8, 2] [5, 6, 1, 3, 2, 8, 4, 0, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_214 : Block 8 9432 [] 4874109942237862334 214 215 :=
  singleCase 8 4874109942237862334 214 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 214) [3, 0, 6, 8, 5] [4, 3, 8, 1, 5, 6, 7, 0, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_215 : Block 8 9432 [] 4874109942237862334 215 216 :=
  singleCase 8 4874109942237862334 215 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 215) [2, 4, 0] [7, 2, 4, 3, 1, 6, 5, 8, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_216 : Block 8 9432 [] 4874109942237862334 216 217 :=
  singleCase 8 4874109942237862334 216 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 216) [0, 1, 4, 5, 7, 8] [2, 3, 1, 5, 6, 8, 0, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_5_217 : Block 8 9432 [] 4874109942237862334 217 218 :=
  singleCase 8 4874109942237862334 217 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 217) [0, 3, 6, 8, 2] [8, 2, 1, 3, 4, 5, 6, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_218 : Block 8 9432 [] 4874109942237862334 218 219 :=
  singleCase 8 4874109942237862334 218 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 218) [2, 8] [0, 7, 5, 2, 8, 4, 3, 1, 6] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_219 : Block 8 9432 [] 4874109942237862334 219 220 :=
  singleCase 8 4874109942237862334 219 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 219) [0, 2, 3, 6, 8] [8, 0, 1, 3, 4, 5, 6, 7, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_220 : Block 8 9432 [] 4874109942237862334 220 221 :=
  singleCase 8 4874109942237862334 220 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 220) [6, 5, 0, 3, 8] [2, 8, 3, 1, 5, 6, 7, 0, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_221 : Block 8 9432 [] 4874109942237862334 221 222 :=
  singleCase 8 4874109942237862334 221 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 221) [4, 2, 0] [7, 4, 2, 8, 1, 6, 5, 3, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_222 : Block 8 9432 [] 4874109942237862334 222 223 :=
  singleCase 8 4874109942237862334 222 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 222) [3, 0, 2, 6, 8] [5, 1, 0, 4, 2, 3, 8, 7, 6] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_5_223 : Block 8 9432 [] 4874109942237862334 223 224 :=
  singleCase 8 4874109942237862334 223 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 223) [3, 0, 1, 7, 8, 6] [6, 0, 1, 4, 3, 8, 2, 7, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_224 : Block 8 9432 [] 4874109942237862334 224 225 :=
  singleCase 8 4874109942237862334 224 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 224) [6, 5, 7, 3, 0, 8] [1, 7, 4, 8, 5, 6, 2, 0, 3] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_225 : Block 8 9432 [] 4874109942237862334 225 226 :=
  singleCase 8 4874109942237862334 225 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 225) [3, 6, 8, 0] [4, 7, 0, 2, 6, 8, 5, 1, 3] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_5_226 : Block 8 9432 [] 4874109942237862334 226 227 :=
  singleCase 8 4874109942237862334 226 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 226) [2, 0, 5, 8] [1, 5, 8, 2, 7, 3, 4, 6, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_227 : Block 8 9432 [] 4874109942237862334 227 228 :=
  singleCase 8 4874109942237862334 227 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 227) [0, 3, 4, 6, 8] [2, 8, 5, 1, 3, 4, 7, 0, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_228 : Block 8 9432 [] 4874109942237862334 228 229 :=
  singleCase 8 4874109942237862334 228 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 228) [0, 2, 1, 4, 5, 8] [7, 0, 4, 6, 5, 8, 2, 1, 3] (unpack9 635825296094216132950530) (by decide +kernel)) Nv9_635825296094216132950530) (by decide))
theorem Nb9_5_229 : Block 8 9432 [] 4874109942237862334 229 230 :=
  singleCase 8 4874109942237862334 229 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 229) [3, 7, 3] [0, 4, 2, 7, 1, 5, 6, 3, 8] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_230 : Block 8 9432 [] 4874109942237862334 230 231 :=
  singleCase 8 4874109942237862334 230 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 230) [3, 0, 8, 6, 7] [1, 7, 8, 3, 4, 5, 6, 2, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_231 : Block 8 9432 [] 4874109942237862334 231 232 :=
  singleCase 8 4874109942237862334 231 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 231) [3, 0, 6, 5, 8, 7] [1, 0, 2, 3, 4, 6, 5, 8, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_232 : Block 8 9432 [] 4874109942237862334 232 233 :=
  singleCase 8 4874109942237862334 232 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 232) [0, 6, 4, 8] [2, 8, 6, 1, 3, 4, 7, 0, 5] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_233 : Block 8 9432 [] 4874109942237862334 233 234 :=
  singleCase 8 4874109942237862334 233 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 233) [0, 3, 6, 8, 2] [4, 3, 1, 6, 2, 8, 5, 0, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_234 : Block 8 9432 [] 4874109942237862334 234 235 :=
  singleCase 8 4874109942237862334 234 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 234) [3, 4, 0, 8, 6] [5, 6, 8, 7, 3, 4, 1, 0, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_235 : Block 8 9432 [] 4874109942237862334 235 236 :=
  singleCase 8 4874109942237862334 235 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 235) [2, 5, 0] [7, 2, 5, 6, 1, 3, 4, 8, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_236 : Block 8 9432 [] 4874109942237862334 236 237 :=
  singleCase 8 4874109942237862334 236 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 236) [6, 0, 3, 7, 8] [1, 7, 3, 6, 5, 2, 8, 4, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_237 : Block 8 9432 [] 4874109942237862334 237 238 :=
  singleCase 8 4874109942237862334 237 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 237) [6, 0, 8, 2, 3, 7] [1, 0, 4, 6, 5, 8, 2, 3, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_238 : Block 8 9432 [] 4874109942237862334 238 239 :=
  singleCase 8 4874109942237862334 238 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 238) [0, 6, 1, 3, 8] [7, 0, 5, 8, 2, 4, 3, 6, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_239 : Block 8 9432 [] 4874109942237862334 239 240 :=
  singleCase 8 4874109942237862334 239 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 239) [0, 1, 6, 3, 8] [7, 1, 5, 3, 4, 2, 8, 6, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_240 : Block 8 9432 [] 4874109942237862334 240 241 :=
  singleCase 8 4874109942237862334 240 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 240) [2, 6, 0, 5] [1, 2, 6, 5, 7, 3, 4, 8, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_241 : Block 8 9432 [] 4874109942237862334 241 242 :=
  singleCase 8 4874109942237862334 241 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 241) [0, 3, 4, 8, 6] [5, 6, 2, 1, 3, 4, 7, 0, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_242 : Block 8 9432 [] 4874109942237862334 242 243 :=
  singleCase 8 4874109942237862334 242 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 242) [3, 6, 0, 5, 8] [4, 3, 7, 2, 5, 6, 8, 0, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_243 : Block 8 9432 [] 4874109942237862334 243 244 :=
  singleCase 8 4874109942237862334 243 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 243) [0, 3, 6, 2] [4, 3, 7, 5, 8, 2, 6, 0, 1] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_5_244 : Block 8 9432 [] 4874109942237862334 244 245 :=
  singleCase 8 4874109942237862334 244 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 244) [3, 0, 6, 7, 8] [1, 7, 6, 3, 4, 2, 8, 5, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_245 : Block 8 9432 [] 4874109942237862334 245 246 :=
  singleCase 8 4874109942237862334 245 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 245) [3, 0, 8, 2, 6, 7] [1, 0, 5, 3, 4, 8, 2, 6, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_246 : Block 8 9432 [] 4874109942237862334 246 247 :=
  singleCase 8 4874109942237862334 246 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 246) [0, 3, 1, 6, 8] [7, 0, 4, 8, 2, 5, 6, 3, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_247 : Block 8 9432 [] 4874109942237862334 247 248 :=
  singleCase 8 4874109942237862334 247 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 247) [0, 1, 3, 6, 8] [7, 1, 4, 6, 5, 2, 8, 3, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_248 : Block 8 9432 [] 4874109942237862334 248 249 :=
  singleCase 8 4874109942237862334 248 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 248) [3, 4, 0, 6, 8] [2, 8, 6, 7, 3, 4, 1, 0, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_249 : Block 8 9432 [] 4874109942237862334 249 250 :=
  singleCase 8 4874109942237862334 249 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 249) [5, 2, 0] [7, 5, 2, 8, 1, 3, 4, 6, 0] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_5_250 : Block 8 9432 [] 4874109942237862334 250 251 :=
  singleCase 8 4874109942237862334 250 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 250) [3, 1, 6, 0, 8] [2, 5, 0, 4, 1, 3, 7, 6, 8] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_5_251 : Block 8 9432 [] 4874109942237862334 251 252 :=
  singleCase 8 4874109942237862334 251 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 251) [3, 6, 0, 7, 8, 1] [3, 0, 1, 5, 6, 8, 2, 7, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_252 : Block 8 9432 [] 4874109942237862334 252 253 :=
  singleCase 8 4874109942237862334 252 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 252) [0, 8, 1, 3, 6] [7, 0, 2, 3, 4, 5, 6, 8, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_5_253 : Block 8 9432 [] 4874109942237862334 253 254 :=
  singleCase 8 4874109942237862334 253 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 253) [0, 1, 8, 3, 6] [7, 1, 2, 3, 4, 5, 6, 8, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_5_254 : Block 8 9432 [] 4874109942237862334 254 255 :=
  singleCase 8 4874109942237862334 254 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 254) [1, 3] [0, 3, 2, 1, 7, 5, 6, 4, 8] (unpack9 635834519466253121944202) (by decide +kernel)) Nv9_635834519466253121944202) (by decide))
theorem Nb9_5_255 : Block 8 9432 [] 4874109942237862334 255 256 :=
  singleCase 8 4874109942237862334 255 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109942237862334) 255) [0, 2, 7, 4, 5] [1, 4, 6, 2, 8, 7, 0, 3, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nrow9_5 : Block 8 9432 [] 4874109942237862334 0 256 :=
  (merge (merge (merge (merge (merge (merge (merge (merge Nb9_5_0 Nb9_5_1) (merge Nb9_5_2 Nb9_5_3)) (merge (merge Nb9_5_4 Nb9_5_5) (merge Nb9_5_6 Nb9_5_7))) (merge (merge (merge Nb9_5_8 Nb9_5_9) (merge Nb9_5_10 Nb9_5_11)) (merge (merge Nb9_5_12 Nb9_5_13) (merge Nb9_5_14 Nb9_5_15)))) (merge (merge (merge (merge Nb9_5_16 Nb9_5_17) (merge Nb9_5_18 Nb9_5_19)) (merge (merge Nb9_5_20 Nb9_5_21) (merge Nb9_5_22 Nb9_5_23))) (merge (merge (merge Nb9_5_24 Nb9_5_25) (merge Nb9_5_26 Nb9_5_27)) (merge (merge Nb9_5_28 Nb9_5_29) (merge Nb9_5_30 Nb9_5_31))))) (merge (merge (merge (merge (merge Nb9_5_32 Nb9_5_33) (merge Nb9_5_34 Nb9_5_35)) (merge (merge Nb9_5_36 Nb9_5_37) (merge Nb9_5_38 Nb9_5_39))) (merge (merge (merge Nb9_5_40 Nb9_5_41) (merge Nb9_5_42 Nb9_5_43)) (merge (merge Nb9_5_44 Nb9_5_45) (merge Nb9_5_46 Nb9_5_47)))) (merge (merge (merge (merge Nb9_5_48 Nb9_5_49) (merge Nb9_5_50 Nb9_5_51)) (merge (merge Nb9_5_52 Nb9_5_53) (merge Nb9_5_54 Nb9_5_55))) (merge (merge (merge Nb9_5_56 Nb9_5_57) (merge Nb9_5_58 Nb9_5_59)) (merge (merge Nb9_5_60 Nb9_5_61) (merge Nb9_5_62 Nb9_5_63)))))) (merge (merge (merge (merge (merge (merge Nb9_5_64 Nb9_5_65) (merge Nb9_5_66 Nb9_5_67)) (merge (merge Nb9_5_68 Nb9_5_69) (merge Nb9_5_70 Nb9_5_71))) (merge (merge (merge Nb9_5_72 Nb9_5_73) (merge Nb9_5_74 Nb9_5_75)) (merge (merge Nb9_5_76 Nb9_5_77) (merge Nb9_5_78 Nb9_5_79)))) (merge (merge (merge (merge Nb9_5_80 Nb9_5_81) (merge Nb9_5_82 Nb9_5_83)) (merge (merge Nb9_5_84 Nb9_5_85) (merge Nb9_5_86 Nb9_5_87))) (merge (merge (merge Nb9_5_88 Nb9_5_89) (merge Nb9_5_90 Nb9_5_91)) (merge (merge Nb9_5_92 Nb9_5_93) (merge Nb9_5_94 Nb9_5_95))))) (merge (merge (merge (merge (merge Nb9_5_96 Nb9_5_97) (merge Nb9_5_98 Nb9_5_99)) (merge (merge Nb9_5_100 Nb9_5_101) (merge Nb9_5_102 Nb9_5_103))) (merge (merge (merge Nb9_5_104 Nb9_5_105) (merge Nb9_5_106 Nb9_5_107)) (merge (merge Nb9_5_108 Nb9_5_109) (merge Nb9_5_110 Nb9_5_111)))) (merge (merge (merge (merge Nb9_5_112 Nb9_5_113) (merge Nb9_5_114 Nb9_5_115)) (merge (merge Nb9_5_116 Nb9_5_117) (merge Nb9_5_118 Nb9_5_119))) (merge (merge (merge Nb9_5_120 Nb9_5_121) (merge Nb9_5_122 Nb9_5_123)) (merge (merge Nb9_5_124 Nb9_5_125) (merge Nb9_5_126 Nb9_5_127))))))) (merge (merge (merge (merge (merge (merge (merge Nb9_5_128 Nb9_5_129) (merge Nb9_5_130 Nb9_5_131)) (merge (merge Nb9_5_132 Nb9_5_133) (merge Nb9_5_134 Nb9_5_135))) (merge (merge (merge Nb9_5_136 Nb9_5_137) (merge Nb9_5_138 Nb9_5_139)) (merge (merge Nb9_5_140 Nb9_5_141) (merge Nb9_5_142 Nb9_5_143)))) (merge (merge (merge (merge Nb9_5_144 Nb9_5_145) (merge Nb9_5_146 Nb9_5_147)) (merge (merge Nb9_5_148 Nb9_5_149) (merge Nb9_5_150 Nb9_5_151))) (merge (merge (merge Nb9_5_152 Nb9_5_153) (merge Nb9_5_154 Nb9_5_155)) (merge (merge Nb9_5_156 Nb9_5_157) (merge Nb9_5_158 Nb9_5_159))))) (merge (merge (merge (merge (merge Nb9_5_160 Nb9_5_161) (merge Nb9_5_162 Nb9_5_163)) (merge (merge Nb9_5_164 Nb9_5_165) (merge Nb9_5_166 Nb9_5_167))) (merge (merge (merge Nb9_5_168 Nb9_5_169) (merge Nb9_5_170 Nb9_5_171)) (merge (merge Nb9_5_172 Nb9_5_173) (merge Nb9_5_174 Nb9_5_175)))) (merge (merge (merge (merge Nb9_5_176 Nb9_5_177) (merge Nb9_5_178 Nb9_5_179)) (merge (merge Nb9_5_180 Nb9_5_181) (merge Nb9_5_182 Nb9_5_183))) (merge (merge (merge Nb9_5_184 Nb9_5_185) (merge Nb9_5_186 Nb9_5_187)) (merge (merge Nb9_5_188 Nb9_5_189) (merge Nb9_5_190 Nb9_5_191)))))) (merge (merge (merge (merge (merge (merge Nb9_5_192 Nb9_5_193) (merge Nb9_5_194 Nb9_5_195)) (merge (merge Nb9_5_196 Nb9_5_197) (merge Nb9_5_198 Nb9_5_199))) (merge (merge (merge Nb9_5_200 Nb9_5_201) (merge Nb9_5_202 Nb9_5_203)) (merge (merge Nb9_5_204 Nb9_5_205) (merge Nb9_5_206 Nb9_5_207)))) (merge (merge (merge (merge Nb9_5_208 Nb9_5_209) (merge Nb9_5_210 Nb9_5_211)) (merge (merge Nb9_5_212 Nb9_5_213) (merge Nb9_5_214 Nb9_5_215))) (merge (merge (merge Nb9_5_216 Nb9_5_217) (merge Nb9_5_218 Nb9_5_219)) (merge (merge Nb9_5_220 Nb9_5_221) (merge Nb9_5_222 Nb9_5_223))))) (merge (merge (merge (merge (merge Nb9_5_224 Nb9_5_225) (merge Nb9_5_226 Nb9_5_227)) (merge (merge Nb9_5_228 Nb9_5_229) (merge Nb9_5_230 Nb9_5_231))) (merge (merge (merge Nb9_5_232 Nb9_5_233) (merge Nb9_5_234 Nb9_5_235)) (merge (merge Nb9_5_236 Nb9_5_237) (merge Nb9_5_238 Nb9_5_239)))) (merge (merge (merge (merge Nb9_5_240 Nb9_5_241) (merge Nb9_5_242 Nb9_5_243)) (merge (merge Nb9_5_244 Nb9_5_245) (merge Nb9_5_246 Nb9_5_247))) (merge (merge (merge Nb9_5_248 Nb9_5_249) (merge Nb9_5_250 Nb9_5_251)) (merge (merge Nb9_5_252 Nb9_5_253) (merge Nb9_5_254 Nb9_5_255))))))))
end NineCeiling
