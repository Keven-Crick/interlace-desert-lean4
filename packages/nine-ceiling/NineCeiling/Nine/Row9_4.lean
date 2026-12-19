module
public import NineCeiling.Nine.Values
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 4 from order 8.
theorem Nb9_4_0 : Block 8 9432 [] 4874109933647923646 0 1 :=
  singleCase 8 4874109933647923646 0 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 0) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953478636206080) (by decide +kernel)) Nv9_635825295953478636206080) (by decide))
theorem Nb9_4_1 : Block 8 9432 [] 4874109933647923646 1 2 :=
  singleCase 8 4874109933647923646 1 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 1) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_2 : Block 8 9432 [] 4874109933647923646 2 3 :=
  singleCase 8 4874109933647923646 2 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 2) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_3 : Block 8 9432 [] 4874109933647923646 3 4 :=
  singleCase 8 4874109933647923646 3 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 3) [0, 6, 8, 7, 3] [8, 2, 3, 7, 4, 6, 5, 1, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_4 : Block 8 9432 [] 4874109933647923646 4 5 :=
  singleCase 8 4874109933647923646 4 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 4) [4, 2] [0, 8, 3, 5, 2, 4, 1, 6, 7] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_5 : Block 8 9432 [] 4874109933647923646 5 6 :=
  singleCase 8 4874109933647923646 5 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 5) [4, 1, 0, 2, 8, 7] [4, 0, 7, 5, 2, 6, 8, 3, 1] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_6 : Block 8 9432 [] 4874109933647923646 6 7 :=
  singleCase 8 4874109933647923646 6 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 6) [0, 3, 0, 8] [8, 2, 1, 7, 6, 5, 4, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_7 : Block 8 9432 [] 4874109933647923646 7 8 :=
  singleCase 8 4874109933647923646 7 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 7) [0, 2, 6, 8, 3, 0] [6, 5, 7, 1, 2, 8, 3, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_8 : Block 8 9432 [] 4874109933647923646 8 9 :=
  singleCase 8 4874109933647923646 8 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 8) [2, 5] [0, 4, 2, 3, 1, 5, 6, 7, 8] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_9 : Block 8 9432 [] 4874109933647923646 9 10 :=
  singleCase 8 4874109933647923646 9 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 9) [0] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_4_10 : Block 8 9432 [] 4874109933647923646 10 11 :=
  singleCase 8 4874109933647923646 10 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 10) [0, 3, 6, 8] [8, 2, 7, 3, 1, 6, 5, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_11 : Block 8 9432 [] 4874109933647923646 11 12 :=
  singleCase 8 4874109933647923646 11 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 11) [0, 1, 2, 4, 6, 7] [2, 0, 1, 8, 5, 4, 3, 6, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_12 : Block 8 9432 [] 4874109933647923646 12 13 :=
  singleCase 8 4874109933647923646 12 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 12) [1, 2, 4, 0, 5, 8, 7] [1, 0, 7, 5, 2, 6, 8, 3, 4] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_13 : Block 8 9432 [] 4874109933647923646 13 14 :=
  singleCase 8 4874109933647923646 13 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 13) [0, 3, 6, 8] [3, 7, 2, 0, 4, 5, 6, 1, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_14 : Block 8 9432 [] 4874109933647923646 14 15 :=
  singleCase 8 4874109933647923646 14 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 14) [0, 3, 2, 8] [2, 8, 1, 7, 6, 5, 4, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_15 : Block 8 9432 [] 4874109933647923646 15 16 :=
  singleCase 8 4874109933647923646 15 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 15) [0, 3, 6] [6, 5, 7, 1, 8, 2, 3, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_16 : Block 8 9432 [] 4874109933647923646 16 17 :=
  singleCase 8 4874109933647923646 16 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 16) [] [0, 1, 5, 3, 4, 2, 8, 7, 6] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_17 : Block 8 9432 [] 4874109933647923646 17 18 :=
  singleCase 8 4874109933647923646 17 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 17) [0, 6, 8, 7, 3] [6, 5, 3, 7, 4, 8, 2, 1, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_18 : Block 8 9432 [] 4874109933647923646 18 19 :=
  singleCase 8 4874109933647923646 18 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 18) [2, 0, 4, 1, 7, 6, 8] [6, 5, 8, 1, 4, 3, 7, 0, 2] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_19 : Block 8 9432 [] 4874109933647923646 19 20 :=
  singleCase 8 4874109933647923646 19 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 19) [0, 1, 4, 2, 5, 7] [7, 3, 1, 2, 6, 8, 5, 4, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_20 : Block 8 9432 [] 4874109933647923646 20 21 :=
  singleCase 8 4874109933647923646 20 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 20) [0, 3, 0, 6] [6, 5, 1, 7, 8, 2, 4, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_21 : Block 8 9432 [] 4874109933647923646 21 22 :=
  singleCase 8 4874109933647923646 21 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 21) [0, 5, 6, 3, 0, 8] [8, 2, 7, 1, 5, 6, 3, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_22 : Block 8 9432 [] 4874109933647923646 22 23 :=
  singleCase 8 4874109933647923646 22 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 22) [0, 3, 0, 6, 8] [4, 1, 2, 0, 3, 5, 6, 7, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_23 : Block 8 9432 [] 4874109933647923646 23 24 :=
  singleCase 8 4874109933647923646 23 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 23) [3, 0, 2] [4, 2, 0, 5, 8, 3, 7, 6, 1] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_24 : Block 8 9432 [] 4874109933647923646 24 25 :=
  singleCase 8 4874109933647923646 24 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 24) [0, 2, 6, 8] [6, 5, 7, 3, 1, 2, 8, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_25 : Block 8 9432 [] 4874109933647923646 25 26 :=
  singleCase 8 4874109933647923646 25 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 25) [0, 1, 2, 4, 5, 7] [5, 6, 1, 0, 8, 7, 3, 2, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_26 : Block 8 9432 [] 4874109933647923646 26 27 :=
  singleCase 8 4874109933647923646 26 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 26) [0, 2, 1, 4, 5, 8, 7] [4, 1, 3, 5, 2, 6, 8, 7, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_27 : Block 8 9432 [] 4874109933647923646 27 28 :=
  singleCase 8 4874109933647923646 27 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 27) [0, 1, 4, 7, 6, 8] [7, 3, 1, 6, 5, 2, 8, 0, 4] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_28 : Block 8 9432 [] 4874109933647923646 28 29 :=
  singleCase 8 4874109933647923646 28 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 28) [0, 3, 5, 6] [5, 6, 1, 7, 8, 2, 4, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_29 : Block 8 9432 [] 4874109933647923646 29 30 :=
  singleCase 8 4874109933647923646 29 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 29) [0, 3, 8] [8, 2, 7, 1, 6, 5, 3, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_30 : Block 8 9432 [] 4874109933647923646 30 31 :=
  singleCase 8 4874109933647923646 30 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 30) [0, 3, 2, 6, 8] [4, 1, 2, 0, 7, 6, 5, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_31 : Block 8 9432 [] 4874109933647923646 31 32 :=
  singleCase 8 4874109933647923646 31 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 31) [0, 2] [4, 8, 0, 5, 2, 3, 7, 6, 1] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_32 : Block 8 9432 [] 4874109933647923646 32 33 :=
  singleCase 8 4874109933647923646 32 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 32) [4, 5] [0, 6, 3, 2, 5, 4, 1, 8, 7] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_33 : Block 8 9432 [] 4874109933647923646 33 34 :=
  singleCase 8 4874109933647923646 33 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 33) [2, 6, 0, 8] [5, 0, 7, 3, 4, 8, 2, 1, 6] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_34 : Block 8 9432 [] 4874109933647923646 34 35 :=
  singleCase 8 4874109933647923646 34 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 34) [1, 8, 6, 0] [5, 0, 8, 1, 7, 4, 3, 2, 6] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_35 : Block 8 9432 [] 4874109933647923646 35 36 :=
  singleCase 8 4874109933647923646 35 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 35) [1, 0, 2, 5, 4] [2, 1, 6, 0, 8, 7, 3, 5, 4] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_36 : Block 8 9432 [] 4874109933647923646 36 37 :=
  singleCase 8 4874109933647923646 36 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 36) [0, 1, 2, 4, 7, 8, 5] [7, 3, 2, 8, 5, 4, 1, 6, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_37 : Block 8 9432 [] 4874109933647923646 37 38 :=
  singleCase 8 4874109933647923646 37 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 37) [5, 6, 0, 3] [3, 6, 1, 0, 7, 8, 2, 4, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_38 : Block 8 9432 [] 4874109933647923646 38 39 :=
  singleCase 8 4874109933647923646 38 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 38) [2, 0, 3, 5, 6] [6, 5, 3, 1, 8, 2, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_39 : Block 8 9432 [] 4874109933647923646 39 40 :=
  singleCase 8 4874109933647923646 39 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 39) [0, 3, 0, 5, 8] [2, 8, 1, 3, 6, 5, 4, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_40 : Block 8 9432 [] 4874109933647923646 40 41 :=
  singleCase 8 4874109933647923646 40 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 40) [5, 6, 0, 8] [5, 0, 7, 3, 1, 8, 2, 4, 6] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_41 : Block 8 9432 [] 4874109933647923646 41 42 :=
  singleCase 8 4874109933647923646 41 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 41) [3, 4, 0] [5, 0, 3, 2, 6, 4, 1, 8, 7] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_42 : Block 8 9432 [] 4874109933647923646 42 43 :=
  singleCase 8 4874109933647923646 42 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 42) [3, 1, 2, 0, 4, 5] [2, 1, 5, 0, 8, 7, 3, 6, 4] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_43 : Block 8 9432 [] 4874109933647923646 43 44 :=
  singleCase 8 4874109933647923646 43 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 43) [3, 1, 0, 5, 6, 8] [6, 0, 8, 1, 7, 4, 3, 2, 5] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_44 : Block 8 9432 [] 4874109933647923646 44 45 :=
  singleCase 8 4874109933647923646 44 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 44) [2, 6, 0, 3] [3, 6, 4, 0, 7, 8, 2, 1, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_45 : Block 8 9432 [] 4874109933647923646 45 46 :=
  singleCase 8 4874109933647923646 45 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 45) [0, 4, 5, 1, 7] [7, 3, 8, 2, 6, 4, 1, 5, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_46 : Block 8 9432 [] 4874109933647923646 46 47 :=
  singleCase 8 4874109933647923646 46 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 46) [0, 2, 5, 6, 8, 3] [6, 5, 3, 1, 2, 8, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_47 : Block 8 9432 [] 4874109933647923646 47 48 :=
  singleCase 8 4874109933647923646 47 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 47) [0, 3, 2, 5, 8] [8, 2, 1, 3, 6, 5, 4, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_48 : Block 8 9432 [] 4874109933647923646 48 49 :=
  singleCase 8 4874109933647923646 48 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 48) [1, 4, 5, 0, 2, 7] [5, 6, 1, 0, 2, 3, 7, 8, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_49 : Block 8 9432 [] 4874109933647923646 49 50 :=
  singleCase 8 4874109933647923646 49 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 49) [2, 6, 0, 8, 4, 3] [5, 6, 1, 4, 3, 8, 2, 7, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_50 : Block 8 9432 [] 4874109933647923646 50 51 :=
  singleCase 8 4874109933647923646 50 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 50) [3, 1, 8, 6, 0] [5, 6, 2, 3, 4, 7, 1, 8, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_51 : Block 8 9432 [] 4874109933647923646 51 52 :=
  singleCase 8 4874109933647923646 51 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 51) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_52 : Block 8 9432 [] 4874109933647923646 52 53 :=
  singleCase 8 4874109933647923646 52 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 52) [1, 4, 5, 0, 2] [4, 1, 6, 8, 7, 3, 5, 0, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_53 : Block 8 9432 [] 4874109933647923646 53 54 :=
  singleCase 8 4874109933647923646 53 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 53) [0, 1, 2, 5, 3, 4] [4, 1, 5, 8, 7, 3, 6, 0, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_54 : Block 8 9432 [] 4874109933647923646 54 55 :=
  singleCase 8 4874109933647923646 54 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 54) [1, 2, 0, 4, 7] [4, 1, 6, 5, 8, 7, 3, 2, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_55 : Block 8 9432 [] 4874109933647923646 55 56 :=
  singleCase 8 4874109933647923646 55 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 55) [0, 5, 4, 1, 7] [1, 4, 8, 2, 5, 3, 7, 6, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_56 : Block 8 9432 [] 4874109933647923646 56 57 :=
  singleCase 8 4874109933647923646 56 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 56) [5, 0, 6, 8] [6, 5, 7, 3, 4, 2, 8, 1, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_57 : Block 8 9432 [] 4874109933647923646 57 58 :=
  singleCase 8 4874109933647923646 57 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 57) [0, 2] [5, 4, 0, 3, 1, 2, 8, 7, 6] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_58 : Block 8 9432 [] 4874109933647923646 58 59 :=
  singleCase 8 4874109933647923646 58 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 58) [2, 5] [0, 4, 5, 3, 1, 2, 8, 7, 6] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_59 : Block 8 9432 [] 4874109933647923646 59 60 :=
  singleCase 8 4874109933647923646 59 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 59) [3, 1, 0, 6, 8, 5] [6, 5, 8, 3, 4, 7, 1, 2, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_60 : Block 8 9432 [] 4874109933647923646 60 61 :=
  singleCase 8 4874109933647923646 60 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 60) [2, 6, 0, 3] [5, 6, 4, 7, 8, 2, 1, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_61 : Block 8 9432 [] 4874109933647923646 61 62 :=
  singleCase 8 4874109933647923646 61 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 61) [0, 2, 3, 5, 6] [6, 5, 4, 7, 8, 2, 1, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_62 : Block 8 9432 [] 4874109933647923646 62 63 :=
  singleCase 8 4874109933647923646 62 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 62) [0, 2, 1, 3, 4, 7] [4, 1, 6, 5, 2, 7, 3, 8, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_63 : Block 8 9432 [] 4874109933647923646 63 64 :=
  singleCase 8 4874109933647923646 63 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 63) [1, 0, 2, 4, 6, 5, 7] [4, 1, 5, 6, 2, 7, 3, 8, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_64 : Block 8 9432 [] 4874109933647923646 64 65 :=
  singleCase 8 4874109933647923646 64 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 64) [4, 3] [0, 7, 2, 4, 3, 5, 6, 1, 8] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_65 : Block 8 9432 [] 4874109933647923646 65 66 :=
  singleCase 8 4874109933647923646 65 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 65) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635834519325515490982530) (by decide +kernel)) Nv9_635834519325515490982530) (by decide))
theorem Nb9_4_66 : Block 8 9432 [] 4874109933647923646 66 67 :=
  singleCase 8 4874109933647923646 66 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 66) [0, 6, 1, 3, 8] [8, 2, 4, 1, 3, 6, 5, 7, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_67 : Block 8 9432 [] 4874109933647923646 67 68 :=
  singleCase 8 4874109933647923646 67 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 67) [0, 2, 0, 3] [8, 1, 0, 3, 4, 5, 6, 7, 2] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_68 : Block 8 9432 [] 4874109933647923646 68 69 :=
  singleCase 8 4874109933647923646 68 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 68) [0, 2, 3, 0, 6, 8] [3, 7, 2, 0, 1, 6, 5, 4, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_69 : Block 8 9432 [] 4874109933647923646 69 70 :=
  singleCase 8 4874109933647923646 69 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 69) [0, 1, 7, 2, 5, 4, 3] [1, 0, 7, 2, 6, 8, 5, 3, 4] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_70 : Block 8 9432 [] 4874109933647923646 70 71 :=
  singleCase 8 4874109933647923646 70 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 70) [0, 3, 0, 5, 6] [5, 6, 7, 1, 8, 2, 3, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_71 : Block 8 9432 [] 4874109933647923646 71 72 :=
  singleCase 8 4874109933647923646 71 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 71) [4, 2, 0, 5, 7] [7, 3, 5, 2, 1, 4, 6, 0, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_72 : Block 8 9432 [] 4874109933647923646 72 73 :=
  singleCase 8 4874109933647923646 72 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 72) [2, 5] [0, 4, 2, 3, 1, 5, 6, 7, 8] (unpack9 635834519325515490982530) (by decide +kernel)) Nv9_635834519325515490982530) (by decide))
theorem Nb9_4_73 : Block 8 9432 [] 4874109933647923646 73 74 :=
  singleCase 8 4874109933647923646 73 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 73) [1, 0] [3, 0, 2, 1, 7, 5, 6, 4, 8] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_74 : Block 8 9432 [] 4874109933647923646 74 75 :=
  singleCase 8 4874109933647923646 74 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 74) [0, 2, 1, 4, 5, 7] [8, 2, 1, 0, 5, 7, 3, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_75 : Block 8 9432 [] 4874109933647923646 75 76 :=
  singleCase 8 4874109933647923646 75 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 75) [2, 6, 8, 0] [2, 8, 7, 3, 1, 6, 5, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_76 : Block 8 9432 [] 4874109933647923646 76 77 :=
  singleCase 8 4874109933647923646 76 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 76) [0, 1, 3, 4, 7] [4, 0, 7, 2, 6, 8, 5, 3, 1] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_77 : Block 8 9432 [] 4874109933647923646 77 78 :=
  singleCase 8 4874109933647923646 77 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 77) [0, 4, 2] [3, 2, 0, 5, 8, 4, 1, 6, 7] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_78 : Block 8 9432 [] 4874109933647923646 78 79 :=
  singleCase 8 4874109933647923646 78 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 78) [0, 2, 1, 4, 5] [1, 4, 2, 5, 7, 3, 8, 0, 6] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_79 : Block 8 9432 [] 4874109933647923646 79 80 :=
  singleCase 8 4874109933647923646 79 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 79) [0, 2, 3, 4, 5, 7] [7, 3, 5, 8, 1, 4, 6, 0, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_80 : Block 8 9432 [] 4874109933647923646 80 81 :=
  singleCase 8 4874109933647923646 80 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 80) [0, 6, 1, 3, 8] [6, 5, 4, 1, 3, 8, 2, 7, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_81 : Block 8 9432 [] 4874109933647923646 81 82 :=
  singleCase 8 4874109933647923646 81 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 81) [0, 3, 5, 0] [6, 1, 0, 3, 4, 2, 8, 7, 5] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_82 : Block 8 9432 [] 4874109933647923646 82 83 :=
  singleCase 8 4874109933647923646 82 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 82) [0, 3, 1, 2, 4, 7, 5] [1, 4, 7, 2, 6, 8, 5, 3, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_83 : Block 8 9432 [] 4874109933647923646 83 84 :=
  singleCase 8 4874109933647923646 83 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 83) [2, 0, 1, 4, 7, 6, 8] [6, 5, 2, 3, 7, 1, 4, 0, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_84 : Block 8 9432 [] 4874109933647923646 84 85 :=
  singleCase 8 4874109933647923646 84 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 84) [0, 2, 3, 0, 8] [2, 8, 7, 1, 6, 5, 3, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_85 : Block 8 9432 [] 4874109933647923646 85 86 :=
  singleCase 8 4874109933647923646 85 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 85) [4, 2, 7, 0, 5] [7, 3, 2, 5, 1, 4, 8, 0, 6] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_86 : Block 8 9432 [] 4874109933647923646 86 87 :=
  singleCase 8 4874109933647923646 86 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 86) [0, 1, 3, 6, 4, 7, 5, 2] [7, 0, 1, 2, 5, 8, 6, 4, 3] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_87 : Block 8 9432 [] 4874109933647923646 87 88 :=
  singleCase 8 4874109933647923646 87 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 87) [1, 0, 7, 4] [1, 4, 3, 6, 2, 5, 8, 0, 7] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_88 : Block 8 9432 [] 4874109933647923646 88 89 :=
  singleCase 8 4874109933647923646 88 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 88) [0, 4, 1, 7, 8, 5] [6, 0, 1, 5, 8, 4, 3, 2, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_89 : Block 8 9432 [] 4874109933647923646 89 90 :=
  singleCase 8 4874109933647923646 89 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 89) [5, 6, 0, 8] [5, 6, 7, 3, 1, 8, 2, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_90 : Block 8 9432 [] 4874109933647923646 90 91 :=
  singleCase 8 4874109933647923646 90 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 90) [0, 1, 2, 4, 6, 8, 7] [1, 4, 7, 2, 8, 5, 6, 0, 3] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_91 : Block 8 9432 [] 4874109933647923646 91 92 :=
  singleCase 8 4874109933647923646 91 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 91) [0, 2, 5, 7, 4, 8, 1] [3, 7, 4, 5, 2, 6, 8, 1, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_92 : Block 8 9432 [] 4874109933647923646 92 93 :=
  singleCase 8 4874109933647923646 92 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 92) [0, 5, 1, 2, 4] [1, 4, 5, 2, 7, 3, 6, 0, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_93 : Block 8 9432 [] 4874109933647923646 93 94 :=
  singleCase 8 4874109933647923646 93 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 93) [0, 2, 3, 6, 8, 2] [6, 5, 1, 7, 2, 8, 4, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_94 : Block 8 9432 [] 4874109933647923646 94 95 :=
  singleCase 8 4874109933647923646 94 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 94) [1, 4, 0, 2, 5, 7] [1, 4, 7, 6, 2, 5, 8, 0, 3] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_95 : Block 8 9432 [] 4874109933647923646 95 96 :=
  singleCase 8 4874109933647923646 95 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 95) [0, 2, 7, 4, 8, 1] [3, 0, 1, 5, 2, 6, 8, 4, 7] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_96 : Block 8 9432 [] 4874109933647923646 96 97 :=
  singleCase 8 4874109933647923646 96 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 96) [1, 4, 5, 7, 0] [3, 0, 8, 2, 5, 1, 4, 6, 7] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_97 : Block 8 9432 [] 4874109933647923646 97 98 :=
  singleCase 8 4874109933647923646 97 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 97) [0, 4, 1, 2] [1, 2, 5, 8, 3, 7, 4, 0, 6] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_98 : Block 8 9432 [] 4874109933647923646 98 99 :=
  singleCase 8 4874109933647923646 98 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 98) [3, 1, 2, 0, 5, 4] [8, 1, 6, 0, 2, 7, 3, 5, 4] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_99 : Block 8 9432 [] 4874109933647923646 99 100 :=
  singleCase 8 4874109933647923646 99 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 99) [3, 1, 8, 6, 0] [5, 0, 2, 1, 7, 4, 3, 8, 6] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_100 : Block 8 9432 [] 4874109933647923646 100 101 :=
  singleCase 8 4874109933647923646 100 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 100) [1, 2, 4, 7, 0] [3, 7, 6, 5, 2, 1, 4, 8, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_101 : Block 8 9432 [] 4874109933647923646 101 102 :=
  singleCase 8 4874109933647923646 101 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 101) [0, 3, 6] [3, 5, 1, 0, 7, 8, 2, 4, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_102 : Block 8 9432 [] 4874109933647923646 102 103 :=
  singleCase 8 4874109933647923646 102 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 102) [0, 3, 2, 6] [5, 6, 3, 1, 8, 2, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_103 : Block 8 9432 [] 4874109933647923646 103 104 :=
  singleCase 8 4874109933647923646 103 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 103) [0, 3, 6, 5, 8] [2, 8, 1, 3, 5, 6, 4, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_104 : Block 8 9432 [] 4874109933647923646 104 105 :=
  singleCase 8 4874109933647923646 104 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 104) [0, 1, 2, 4, 5] [4, 2, 5, 8, 3, 7, 1, 0, 6] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_105 : Block 8 9432 [] 4874109933647923646 105 106 :=
  singleCase 8 4874109933647923646 105 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 105) [6, 0, 1, 3, 8] [5, 0, 4, 1, 7, 2, 8, 3, 6] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_106 : Block 8 9432 [] 4874109933647923646 106 107 :=
  singleCase 8 4874109933647923646 106 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 106) [1, 6, 0, 8, 5] [6, 0, 2, 1, 7, 4, 3, 8, 5] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_107 : Block 8 9432 [] 4874109933647923646 107 108 :=
  singleCase 8 4874109933647923646 107 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 107) [1, 0, 2, 4, 5] [8, 1, 5, 0, 2, 7, 3, 6, 4] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_108 : Block 8 9432 [] 4874109933647923646 108 109 :=
  singleCase 8 4874109933647923646 108 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 108) [0, 2, 3, 5, 6] [3, 5, 4, 0, 7, 8, 2, 1, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_109 : Block 8 9432 [] 4874109933647923646 109 110 :=
  singleCase 8 4874109933647923646 109 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 109) [3, 0, 1, 5, 4, 7] [7, 3, 8, 2, 5, 4, 1, 6, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_110 : Block 8 9432 [] 4874109933647923646 110 111 :=
  singleCase 8 4874109933647923646 110 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 110) [6, 0, 3, 8, 2] [5, 6, 3, 1, 2, 8, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_111 : Block 8 9432 [] 4874109933647923646 111 112 :=
  singleCase 8 4874109933647923646 111 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 111) [7, 0, 2, 4, 5] [3, 7, 5, 8, 1, 4, 6, 0, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_112 : Block 8 9432 [] 4874109933647923646 112 113 :=
  singleCase 8 4874109933647923646 112 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 112) [2, 6, 0, 8] [5, 6, 7, 3, 4, 8, 2, 1, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_113 : Block 8 9432 [] 4874109933647923646 113 114 :=
  singleCase 8 4874109933647923646 113 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 113) [0, 2, 3, 5] [6, 4, 0, 3, 1, 2, 8, 7, 5] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_114 : Block 8 9432 [] 4874109933647923646 114 115 :=
  singleCase 8 4874109933647923646 114 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 114) [4, 3] [0, 7, 2, 4, 3, 5, 6, 1, 8] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_115 : Block 8 9432 [] 4874109933647923646 115 116 :=
  singleCase 8 4874109933647923646 115 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 115) [1, 8, 6, 0] [5, 6, 8, 3, 4, 7, 1, 2, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_116 : Block 8 9432 [] 4874109933647923646 116 117 :=
  singleCase 8 4874109933647923646 116 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 116) [3, 0, 5, 7, 1, 2] [7, 3, 2, 6, 4, 1, 8, 0, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_117 : Block 8 9432 [] 4874109933647923646 117 118 :=
  singleCase 8 4874109933647923646 117 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 117) [0, 3, 6, 8, 2] [5, 6, 4, 7, 2, 8, 1, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_118 : Block 8 9432 [] 4874109933647923646 118 119 :=
  singleCase 8 4874109933647923646 118 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 118) [0, 3, 2, 6] [4, 6, 3, 0, 1, 8, 2, 7, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_119 : Block 8 9432 [] 4874109933647923646 119 120 :=
  singleCase 8 4874109933647923646 119 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 119) [2, 0, 3, 5, 6] [4, 5, 3, 0, 1, 8, 2, 7, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_120 : Block 8 9432 [] 4874109933647923646 120 121 :=
  singleCase 8 4874109933647923646 120 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 120) [1, 2, 4, 0, 5, 7] [6, 5, 1, 0, 8, 3, 7, 2, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_121 : Block 8 9432 [] 4874109933647923646 121 122 :=
  singleCase 8 4874109933647923646 121 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 121) [6, 0, 8, 7, 3] [5, 6, 3, 7, 1, 2, 8, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_122 : Block 8 9432 [] 4874109933647923646 122 123 :=
  singleCase 8 4874109933647923646 122 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 122) [1, 6, 0, 5, 8] [6, 5, 2, 3, 4, 7, 1, 8, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_123 : Block 8 9432 [] 4874109933647923646 123 124 :=
  singleCase 8 4874109933647923646 123 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 123) [1, 3] [0, 3, 2, 1, 7, 5, 6, 4, 8] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_124 : Block 8 9432 [] 4874109933647923646 124 125 :=
  singleCase 8 4874109933647923646 124 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 124) [1, 2, 4, 0, 5] [4, 1, 5, 2, 7, 3, 6, 0, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_125 : Block 8 9432 [] 4874109933647923646 125 126 :=
  singleCase 8 4874109933647923646 125 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 125) [0, 3, 5, 8] [2, 8, 7, 4, 6, 5, 3, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_126 : Block 8 9432 [] 4874109933647923646 126 127 :=
  singleCase 8 4874109933647923646 126 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 126) [6, 0, 3] [4, 5, 7, 0, 1, 8, 2, 3, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_127 : Block 8 9432 [] 4874109933647923646 127 128 :=
  singleCase 8 4874109933647923646 127 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 127) [0, 3, 5, 6] [4, 6, 7, 0, 1, 8, 2, 3, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_128 : Block 8 9432 [] 4874109933647923646 128 129 :=
  singleCase 8 4874109933647923646 128 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 128) [4, 2] [0, 8, 3, 5, 2, 4, 1, 6, 7] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_129 : Block 8 9432 [] 4874109933647923646 129 130 :=
  singleCase 8 4874109933647923646 129 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 129) [3, 6, 8, 0] [2, 0, 7, 3, 4, 5, 6, 1, 8] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_130 : Block 8 9432 [] 4874109933647923646 130 131 :=
  singleCase 8 4874109933647923646 130 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 130) [1, 2, 0, 4, 5, 7] [2, 8, 1, 0, 5, 3, 7, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_131 : Block 8 9432 [] 4874109933647923646 131 132 :=
  singleCase 8 4874109933647923646 131 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 131) [2, 0, 6, 7, 3, 8] [8, 2, 3, 7, 1, 5, 6, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_132 : Block 8 9432 [] 4874109933647923646 132 133 :=
  singleCase 8 4874109933647923646 132 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 132) [0, 1, 2, 4, 6, 5, 7] [7, 3, 5, 6, 2, 4, 1, 8, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_133 : Block 8 9432 [] 4874109933647923646 133 134 :=
  singleCase 8 4874109933647923646 133 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 133) [2, 6, 8, 0] [6, 7, 0, 1, 8, 3, 2, 4, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_134 : Block 8 9432 [] 4874109933647923646 134 135 :=
  singleCase 8 4874109933647923646 134 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 134) [1, 2, 0, 4, 5] [4, 1, 8, 6, 7, 3, 2, 0, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_135 : Block 8 9432 [] 4874109933647923646 135 136 :=
  singleCase 8 4874109933647923646 135 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 135) [0, 1, 2, 3, 4, 5] [4, 1, 2, 6, 7, 3, 8, 0, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_136 : Block 8 9432 [] 4874109933647923646 136 137 :=
  singleCase 8 4874109933647923646 136 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 136) [2, 6, 8, 0] [2, 0, 7, 3, 1, 6, 5, 4, 8] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_137 : Block 8 9432 [] 4874109933647923646 137 138 :=
  singleCase 8 4874109933647923646 137 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 137) [3, 4, 0] [2, 0, 3, 5, 8, 4, 1, 6, 7] (unpack9 635825295953478636206594) (by decide +kernel)) Nv9_635825295953478636206594) (by decide))
theorem Nb9_4_138 : Block 8 9432 [] 4874109933647923646 138 139 :=
  singleCase 8 4874109933647923646 138 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 138) [2, 0, 6, 8] [8, 2, 7, 3, 4, 5, 6, 1, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_139 : Block 8 9432 [] 4874109933647923646 139 140 :=
  singleCase 8 4874109933647923646 139 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 139) [0, 5] [2, 4, 0, 3, 1, 5, 6, 7, 8] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_140 : Block 8 9432 [] 4874109933647923646 140 141 :=
  singleCase 8 4874109933647923646 140 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 140) [5, 6, 8, 0] [5, 7, 0, 1, 2, 3, 8, 4, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_141 : Block 8 9432 [] 4874109933647923646 141 142 :=
  singleCase 8 4874109933647923646 141 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 141) [0, 4, 2, 1, 7] [7, 3, 6, 5, 8, 4, 1, 2, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_142 : Block 8 9432 [] 4874109933647923646 142 143 :=
  singleCase 8 4874109933647923646 142 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 142) [5, 8, 0, 3] [2, 8, 4, 7, 6, 5, 1, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_143 : Block 8 9432 [] 4874109933647923646 143 144 :=
  singleCase 8 4874109933647923646 143 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 143) [0, 3, 2, 5, 8] [8, 2, 4, 7, 6, 5, 1, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_144 : Block 8 9432 [] 4874109933647923646 144 145 :=
  singleCase 8 4874109933647923646 144 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 144) [1, 6, 8, 0] [2, 0, 6, 1, 7, 4, 3, 5, 8] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_145 : Block 8 9432 [] 4874109933647923646 145 146 :=
  singleCase 8 4874109933647923646 145 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 145) [1, 0, 5, 2, 4] [5, 1, 8, 0, 6, 7, 3, 2, 4] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_146 : Block 8 9432 [] 4874109933647923646 146 147 :=
  singleCase 8 4874109933647923646 146 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 146) [3, 1, 6, 8, 0] [2, 8, 5, 3, 4, 7, 1, 6, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_147 : Block 8 9432 [] 4874109933647923646 147 148 :=
  singleCase 8 4874109933647923646 147 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 147) [] [0, 1, 5, 3, 4, 2, 8, 7, 6] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_148 : Block 8 9432 [] 4874109933647923646 148 149 :=
  singleCase 8 4874109933647923646 148 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 148) [2, 5, 0, 3, 8] [8, 2, 3, 1, 6, 5, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_149 : Block 8 9432 [] 4874109933647923646 149 150 :=
  singleCase 8 4874109933647923646 149 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 149) [0, 2, 3, 0, 6] [5, 6, 1, 3, 8, 2, 4, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_150 : Block 8 9432 [] 4874109933647923646 150 151 :=
  singleCase 8 4874109933647923646 150 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 150) [1, 4, 5, 0, 7] [4, 1, 8, 2, 6, 7, 3, 5, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_151 : Block 8 9432 [] 4874109933647923646 151 152 :=
  singleCase 8 4874109933647923646 151 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 151) [0, 2, 4, 1, 7] [1, 4, 6, 5, 2, 3, 7, 8, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_152 : Block 8 9432 [] 4874109933647923646 152 153 :=
  singleCase 8 4874109933647923646 152 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 152) [3, 1, 2, 4, 0, 5] [5, 1, 2, 0, 6, 7, 3, 8, 4] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_153 : Block 8 9432 [] 4874109933647923646 153 154 :=
  singleCase 8 4874109933647923646 153 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 153) [2, 1, 0, 3, 6, 8] [6, 5, 8, 4, 3, 1, 7, 0, 2] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_154 : Block 8 9432 [] 4874109933647923646 154 155 :=
  singleCase 8 4874109933647923646 154 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 154) [2, 5] [0, 4, 2, 3, 1, 5, 6, 7, 8] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_155 : Block 8 9432 [] 4874109933647923646 155 156 :=
  singleCase 8 4874109933647923646 155 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 155) [2, 0, 1, 6, 3, 8] [8, 2, 6, 3, 4, 7, 1, 5, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_156 : Block 8 9432 [] 4874109933647923646 156 157 :=
  singleCase 8 4874109933647923646 156 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 156) [0, 2, 3, 6, 5, 8] [8, 2, 3, 1, 5, 6, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_157 : Block 8 9432 [] 4874109933647923646 157 158 :=
  singleCase 8 4874109933647923646 157 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 157) [0, 2, 3, 5, 6] [6, 5, 1, 3, 8, 2, 4, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_158 : Block 8 9432 [] 4874109933647923646 158 159 :=
  singleCase 8 4874109933647923646 158 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 158) [0, 5, 1, 2, 4, 7] [4, 1, 8, 2, 5, 3, 7, 6, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_159 : Block 8 9432 [] 4874109933647923646 159 160 :=
  singleCase 8 4874109933647923646 159 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 159) [1, 0, 2, 4, 7, 8, 5] [4, 1, 2, 8, 5, 7, 3, 6, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_160 : Block 8 9432 [] 4874109933647923646 160 161 :=
  singleCase 8 4874109933647923646 160 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 160) [4, 2] [0, 8, 3, 5, 2, 4, 1, 6, 7] (unpack9 635834519325515490982530) (by decide +kernel)) Nv9_635834519325515490982530) (by decide))
theorem Nb9_4_161 : Block 8 9432 [] 4874109933647923646 161 162 :=
  singleCase 8 4874109933647923646 161 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 161) [0, 1, 3, 6] [5, 7, 1, 3, 2, 8, 6, 0, 4] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_162 : Block 8 9432 [] 4874109933647923646 162 163 :=
  singleCase 8 4874109933647923646 162 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 162) [0, 3, 4, 2, 6, 8] [6, 0, 8, 3, 1, 7, 4, 2, 5] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_163 : Block 8 9432 [] 4874109933647923646 163 164 :=
  singleCase 8 4874109933647923646 163 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 163) [0, 1, 2, 4, 5] [2, 4, 6, 0, 8, 7, 3, 5, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_164 : Block 8 9432 [] 4874109933647923646 164 165 :=
  singleCase 8 4874109933647923646 164 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 164) [1, 3, 0, 2] [7, 8, 0, 5, 2, 1, 4, 6, 3] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_165 : Block 8 9432 [] 4874109933647923646 165 166 :=
  singleCase 8 4874109933647923646 165 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 165) [2, 6, 5, 4, 7, 1, 0] [4, 0, 3, 2, 5, 8, 6, 7, 1] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_166 : Block 8 9432 [] 4874109933647923646 166 167 :=
  singleCase 8 4874109933647923646 166 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 166) [8, 0, 3] [8, 2, 4, 3, 6, 5, 1, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_167 : Block 8 9432 [] 4874109933647923646 167 168 :=
  singleCase 8 4874109933647923646 167 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 167) [0, 3, 2, 8] [2, 8, 4, 3, 6, 5, 1, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_168 : Block 8 9432 [] 4874109933647923646 168 169 :=
  singleCase 8 4874109933647923646 168 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 168) [0, 1, 3, 6] [6, 7, 1, 3, 2, 8, 5, 0, 4] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_169 : Block 8 9432 [] 4874109933647923646 169 170 :=
  singleCase 8 4874109933647923646 169 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 169) [3, 4, 2] [0, 2, 3, 5, 8, 4, 1, 6, 7] (unpack9 635834519325515490982530) (by decide +kernel)) Nv9_635834519325515490982530) (by decide))
theorem Nb9_4_170 : Block 8 9432 [] 4874109933647923646 170 171 :=
  singleCase 8 4874109933647923646 170 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 170) [0, 1, 5, 2, 3, 4] [2, 4, 5, 0, 8, 7, 3, 6, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_171 : Block 8 9432 [] 4874109933647923646 171 172 :=
  singleCase 8 4874109933647923646 171 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 171) [0, 6, 2, 8, 4] [8, 2, 5, 1, 3, 4, 7, 0, 6] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_172 : Block 8 9432 [] 4874109933647923646 172 173 :=
  singleCase 8 4874109933647923646 172 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 172) [1, 2, 8, 7, 4, 0] [1, 0, 3, 5, 2, 6, 8, 7, 4] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_173 : Block 8 9432 [] 4874109933647923646 173 174 :=
  singleCase 8 4874109933647923646 173 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 173) [0, 3, 6, 8] [7, 3, 2, 0, 1, 5, 6, 4, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_174 : Block 8 9432 [] 4874109933647923646 174 175 :=
  singleCase 8 4874109933647923646 174 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 174) [6, 0, 2, 8, 3] [6, 5, 3, 4, 2, 8, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_175 : Block 8 9432 [] 4874109933647923646 175 176 :=
  singleCase 8 4874109933647923646 175 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 175) [0, 3, 6] [6, 5, 3, 4, 8, 2, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_176 : Block 8 9432 [] 4874109933647923646 176 177 :=
  singleCase 8 4874109933647923646 176 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 176) [0, 3, 4, 5, 6, 8] [6, 5, 8, 1, 3, 4, 7, 0, 2] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_177 : Block 8 9432 [] 4874109933647923646 177 178 :=
  singleCase 8 4874109933647923646 177 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 177) [0, 1, 2, 5, 4] [5, 4, 8, 0, 6, 7, 3, 2, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_178 : Block 8 9432 [] 4874109933647923646 178 179 :=
  singleCase 8 4874109933647923646 178 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 178) [1, 4, 6, 0, 7, 8] [5, 6, 2, 4, 1, 3, 7, 0, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_179 : Block 8 9432 [] 4874109933647923646 179 180 :=
  singleCase 8 4874109933647923646 179 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 179) [0, 3, 7, 1, 4] [3, 7, 1, 2, 6, 8, 5, 4, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_180 : Block 8 9432 [] 4874109933647923646 180 181 :=
  singleCase 8 4874109933647923646 180 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 180) [6, 0, 3] [6, 5, 4, 3, 8, 2, 1, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_181 : Block 8 9432 [] 4874109933647923646 181 182 :=
  singleCase 8 4874109933647923646 181 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 181) [0, 3, 5, 6] [5, 6, 4, 3, 8, 2, 1, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_182 : Block 8 9432 [] 4874109933647923646 182 183 :=
  singleCase 8 4874109933647923646 182 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 182) [6, 0, 3, 8] [1, 4, 2, 0, 7, 5, 6, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_183 : Block 8 9432 [] 4874109933647923646 183 184 :=
  singleCase 8 4874109933647923646 183 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 183) [0, 3, 2, 6, 8] [1, 4, 2, 0, 3, 6, 5, 7, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_184 : Block 8 9432 [] 4874109933647923646 184 185 :=
  singleCase 8 4874109933647923646 184 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 184) [0, 1, 2, 3, 5, 4] [5, 4, 2, 0, 6, 7, 3, 8, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_185 : Block 8 9432 [] 4874109933647923646 185 186 :=
  singleCase 8 4874109933647923646 185 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 185) [0, 8, 5, 6, 4] [6, 5, 2, 1, 3, 4, 7, 0, 8] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_186 : Block 8 9432 [] 4874109933647923646 186 187 :=
  singleCase 8 4874109933647923646 186 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 186) [0, 4, 1, 7] [7, 3, 4, 2, 6, 8, 5, 1, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_187 : Block 8 9432 [] 4874109933647923646 187 188 :=
  singleCase 8 4874109933647923646 187 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 187) [0, 1, 4, 6, 8, 7] [7, 3, 4, 2, 8, 6, 5, 0, 1] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_188 : Block 8 9432 [] 4874109933647923646 188 189 :=
  singleCase 8 4874109933647923646 188 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 188) [8, 0, 5, 6, 3] [8, 2, 3, 4, 5, 6, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_189 : Block 8 9432 [] 4874109933647923646 189 190 :=
  singleCase 8 4874109933647923646 189 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 189) [0, 3, 8] [8, 2, 3, 4, 6, 5, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_190 : Block 8 9432 [] 4874109933647923646 190 191 :=
  singleCase 8 4874109933647923646 190 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 190) [2, 0, 5, 3] [1, 5, 0, 2, 6, 3, 7, 8, 4] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_191 : Block 8 9432 [] 4874109933647923646 191 192 :=
  singleCase 8 4874109933647923646 191 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 191) [0, 2, 5] [1, 8, 0, 5, 2, 3, 7, 6, 4] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_192 : Block 8 9432 [] 4874109933647923646 192 193 :=
  singleCase 8 4874109933647923646 192 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 192) [1, 2, 4, 7, 0] [3, 0, 6, 5, 2, 1, 4, 8, 7] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_193 : Block 8 9432 [] 4874109933647923646 193 194 :=
  singleCase 8 4874109933647923646 193 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 193) [0, 4, 1, 5] [1, 5, 2, 6, 3, 7, 4, 0, 8] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_194 : Block 8 9432 [] 4874109933647923646 194 195 :=
  singleCase 8 4874109933647923646 194 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 194) [3, 6, 8, 0] [2, 8, 7, 3, 4, 5, 6, 1, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_195 : Block 8 9432 [] 4874109933647923646 195 196 :=
  singleCase 8 4874109933647923646 195 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 195) [0, 2, 3, 5] [8, 4, 0, 3, 1, 5, 6, 7, 2] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_196 : Block 8 9432 [] 4874109933647923646 196 197 :=
  singleCase 8 4874109933647923646 196 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 196) [1, 4, 5, 7, 0] [3, 7, 8, 2, 5, 1, 4, 6, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_197 : Block 8 9432 [] 4874109933647923646 197 198 :=
  singleCase 8 4874109933647923646 197 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 197) [0, 3, 6] [7, 5, 4, 0, 3, 8, 2, 1, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_198 : Block 8 9432 [] 4874109933647923646 198 199 :=
  singleCase 8 4874109933647923646 198 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 198) [2, 0, 3, 6, 5, 8] [8, 2, 4, 7, 5, 6, 1, 0, 3] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_199 : Block 8 9432 [] 4874109933647923646 199 200 :=
  singleCase 8 4874109933647923646 199 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 199) [0, 2, 7, 1, 5] [7, 3, 5, 2, 4, 1, 6, 0, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_200 : Block 8 9432 [] 4874109933647923646 200 201 :=
  singleCase 8 4874109933647923646 200 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 200) [0, 1, 4, 5, 2] [4, 5, 2, 6, 3, 7, 1, 0, 8] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_201 : Block 8 9432 [] 4874109933647923646 201 202 :=
  singleCase 8 4874109933647923646 201 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 201) [6, 1, 3, 8, 0] [2, 0, 4, 1, 7, 5, 6, 3, 8] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_4_202 : Block 8 9432 [] 4874109933647923646 202 203 :=
  singleCase 8 4874109933647923646 202 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 202) [1, 2, 0, 5, 4, 7] [8, 2, 1, 0, 6, 3, 7, 5, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_203 : Block 8 9432 [] 4874109933647923646 203 204 :=
  singleCase 8 4874109933647923646 203 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 203) [6, 8, 0, 7, 3] [2, 8, 3, 7, 1, 5, 6, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_204 : Block 8 9432 [] 4874109933647923646 204 205 :=
  singleCase 8 4874109933647923646 204 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 204) [0, 2, 3, 5, 6] [7, 5, 1, 0, 3, 8, 2, 4, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_205 : Block 8 9432 [] 4874109933647923646 205 206 :=
  singleCase 8 4874109933647923646 205 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 205) [3, 0, 1, 2, 4, 7] [7, 3, 6, 5, 2, 4, 1, 8, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_4_206 : Block 8 9432 [] 4874109933647923646 206 207 :=
  singleCase 8 4874109933647923646 206 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 206) [1, 2, 0, 5, 4] [4, 1, 2, 5, 7, 3, 8, 0, 6] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_207 : Block 8 9432 [] 4874109933647923646 207 208 :=
  singleCase 8 4874109933647923646 207 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 207) [0, 3, 2, 6] [5, 6, 7, 4, 8, 2, 3, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_208 : Block 8 9432 [] 4874109933647923646 208 209 :=
  singleCase 8 4874109933647923646 208 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 208) [3, 1, 2, 4, 7, 0] [4, 6, 0, 2, 3, 5, 7, 8, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_209 : Block 8 9432 [] 4874109933647923646 209 210 :=
  singleCase 8 4874109933647923646 209 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 209) [3, 1, 6, 8, 0] [2, 0, 5, 1, 7, 4, 3, 6, 8] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_210 : Block 8 9432 [] 4874109933647923646 210 211 :=
  singleCase 8 4874109933647923646 210 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 210) [4, 3] [0, 7, 5, 4, 3, 2, 8, 1, 6] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_211 : Block 8 9432 [] 4874109933647923646 211 212 :=
  singleCase 8 4874109933647923646 211 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 211) [1, 6, 8, 0] [2, 8, 6, 3, 4, 7, 1, 5, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_212 : Block 8 9432 [] 4874109933647923646 212 213 :=
  singleCase 8 4874109933647923646 212 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 212) [0, 3, 5, 8] [2, 8, 3, 1, 6, 5, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_213 : Block 8 9432 [] 4874109933647923646 213 214 :=
  singleCase 8 4874109933647923646 213 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 213) [0, 3, 6, 8, 2] [5, 6, 1, 3, 2, 8, 4, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_214 : Block 8 9432 [] 4874109933647923646 214 215 :=
  singleCase 8 4874109933647923646 214 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 214) [0, 3, 5, 6] [1, 6, 3, 0, 4, 8, 2, 7, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_215 : Block 8 9432 [] 4874109933647923646 215 216 :=
  singleCase 8 4874109933647923646 215 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 215) [2, 0, 3, 5, 6] [1, 5, 7, 0, 4, 8, 2, 3, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_216 : Block 8 9432 [] 4874109933647923646 216 217 :=
  singleCase 8 4874109933647923646 216 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 216) [1, 6, 2, 8, 0] [8, 0, 5, 1, 7, 4, 3, 6, 2] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_217 : Block 8 9432 [] 4874109933647923646 217 218 :=
  singleCase 8 4874109933647923646 217 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 217) [1, 0, 4, 5, 2] [6, 1, 2, 0, 5, 7, 3, 8, 4] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_218 : Block 8 9432 [] 4874109933647923646 218 219 :=
  singleCase 8 4874109933647923646 218 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 218) [1, 6, 2, 0, 8] [8, 2, 5, 3, 4, 7, 1, 6, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_219 : Block 8 9432 [] 4874109933647923646 219 220 :=
  singleCase 8 4874109933647923646 219 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 219) [1, 3] [0, 3, 5, 1, 7, 2, 8, 4, 6] (unpack9 635825314003061518039654) (by decide +kernel)) Nv9_635825314003061518039654) (by decide))
theorem Nb9_4_220 : Block 8 9432 [] 4874109933647923646 220 221 :=
  singleCase 8 4874109933647923646 220 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 220) [6, 5, 0, 3, 8] [2, 8, 3, 1, 5, 6, 7, 0, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_221 : Block 8 9432 [] 4874109933647923646 221 222 :=
  singleCase 8 4874109933647923646 221 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 221) [7, 0, 4, 2, 5] [3, 7, 2, 6, 1, 4, 8, 0, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_222 : Block 8 9432 [] 4874109933647923646 222 223 :=
  singleCase 8 4874109933647923646 222 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 222) [8, 0, 3] [4, 2, 7, 0, 1, 6, 5, 3, 8] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_223 : Block 8 9432 [] 4874109933647923646 223 224 :=
  singleCase 8 4874109933647923646 223 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 223) [0, 3, 2, 6] [1, 6, 7, 0, 4, 8, 2, 3, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_224 : Block 8 9432 [] 4874109933647923646 224 225 :=
  singleCase 8 4874109933647923646 224 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 224) [0, 6] [6, 4, 3, 1, 2, 8, 5, 0, 7] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_225 : Block 8 9432 [] 4874109933647923646 225 226 :=
  singleCase 8 4874109933647923646 225 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 225) [0, 1, 6, 7, 4, 8] [2, 6, 0, 3, 1, 7, 4, 5, 8] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_4_226 : Block 8 9432 [] 4874109933647923646 226 227 :=
  singleCase 8 4874109933647923646 226 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 226) [0, 2, 1, 5, 4] [8, 4, 5, 0, 2, 7, 3, 6, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_227 : Block 8 9432 [] 4874109933647923646 227 228 :=
  singleCase 8 4874109933647923646 227 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 227) [0, 3, 4, 6, 8] [2, 8, 5, 1, 3, 4, 7, 0, 6] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_228 : Block 8 9432 [] 4874109933647923646 228 229 :=
  singleCase 8 4874109933647923646 228 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 228) [0, 3, 1, 2] [7, 2, 0, 5, 8, 1, 4, 6, 3] (unpack9 635825295953478636468228) (by decide +kernel)) Nv9_635825295953478636468228) (by decide))
theorem Nb9_4_229 : Block 8 9432 [] 4874109933647923646 229 230 :=
  singleCase 8 4874109933647923646 229 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 229) [0, 2, 1, 7, 5, 4] [3, 7, 4, 6, 2, 5, 8, 0, 1] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_230 : Block 8 9432 [] 4874109933647923646 230 231 :=
  singleCase 8 4874109933647923646 230 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 230) [0, 2, 1, 5, 7] [3, 7, 5, 8, 4, 1, 6, 0, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_231 : Block 8 9432 [] 4874109933647923646 231 232 :=
  singleCase 8 4874109933647923646 231 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 231) [1, 0, 2, 3, 5, 7] [3, 7, 5, 2, 4, 1, 6, 0, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_232 : Block 8 9432 [] 4874109933647923646 232 233 :=
  singleCase 8 4874109933647923646 232 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 232) [0, 1, 4, 6, 7, 8] [3, 4, 0, 6, 2, 5, 8, 1, 7] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_4_233 : Block 8 9432 [] 4874109933647923646 233 234 :=
  singleCase 8 4874109933647923646 233 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 233) [0, 3, 6] [5, 4, 3, 1, 2, 8, 6, 0, 7] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_4_234 : Block 8 9432 [] 4874109933647923646 234 235 :=
  singleCase 8 4874109933647923646 234 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 234) [0, 6, 4, 8] [2, 8, 6, 1, 3, 4, 7, 0, 5] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_235 : Block 8 9432 [] 4874109933647923646 235 236 :=
  singleCase 8 4874109933647923646 235 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 235) [0, 2, 3, 1, 4, 5] [8, 4, 6, 0, 2, 7, 3, 5, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_236 : Block 8 9432 [] 4874109933647923646 236 237 :=
  singleCase 8 4874109933647923646 236 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 236) [0, 1, 4, 7] [3, 7, 1, 6, 2, 5, 8, 0, 4] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_237 : Block 8 9432 [] 4874109933647923646 237 238 :=
  singleCase 8 4874109933647923646 237 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 237) [2, 6, 0, 3, 8] [7, 3, 2, 0, 4, 6, 5, 1, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_4_238 : Block 8 9432 [] 4874109933647923646 238 239 :=
  singleCase 8 4874109933647923646 238 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 238) [0, 2, 5, 8, 3, 6] [5, 6, 3, 4, 2, 8, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_239 : Block 8 9432 [] 4874109933647923646 239 240 :=
  singleCase 8 4874109933647923646 239 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 239) [5, 6, 0, 3] [5, 6, 3, 4, 8, 2, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_240 : Block 8 9432 [] 4874109933647923646 240 241 :=
  singleCase 8 4874109933647923646 240 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 240) [0, 4, 1, 2, 5] [6, 4, 2, 0, 5, 7, 3, 8, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_241 : Block 8 9432 [] 4874109933647923646 241 242 :=
  singleCase 8 4874109933647923646 241 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 241) [0, 3, 4, 8, 6] [5, 6, 2, 1, 3, 4, 7, 0, 8] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_242 : Block 8 9432 [] 4874109933647923646 242 243 :=
  singleCase 8 4874109933647923646 242 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 242) [0, 3, 7, 1, 4] [4, 1, 7, 2, 6, 8, 5, 3, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_243 : Block 8 9432 [] 4874109933647923646 243 244 :=
  singleCase 8 4874109933647923646 243 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 243) [0, 1, 6, 8, 5, 4, 7] [4, 1, 7, 2, 8, 5, 6, 0, 3] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_244 : Block 8 9432 [] 4874109933647923646 244 245 :=
  singleCase 8 4874109933647923646 244 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 244) [0, 5, 1, 2, 7] [3, 7, 2, 6, 4, 1, 8, 0, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_245 : Block 8 9432 [] 4874109933647923646 245 246 :=
  singleCase 8 4874109933647923646 245 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 245) [1, 0, 5, 2, 3, 7] [3, 7, 2, 5, 4, 1, 8, 0, 6] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_246 : Block 8 9432 [] 4874109933647923646 246 247 :=
  singleCase 8 4874109933647923646 246 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 246) [0, 1, 3, 4, 6, 5, 7] [4, 1, 7, 5, 2, 6, 8, 0, 3] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_247 : Block 8 9432 [] 4874109933647923646 247 248 :=
  singleCase 8 4874109933647923646 247 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 247) [4, 1, 0, 7] [4, 1, 7, 6, 2, 5, 8, 0, 3] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_248 : Block 8 9432 [] 4874109933647923646 248 249 :=
  singleCase 8 4874109933647923646 248 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 248) [0, 8, 4, 6] [5, 6, 8, 1, 3, 4, 7, 0, 2] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_249 : Block 8 9432 [] 4874109933647923646 249 250 :=
  singleCase 8 4874109933647923646 249 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 249) [0, 3, 1, 2, 4, 5] [6, 4, 8, 0, 5, 7, 3, 2, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_4_250 : Block 8 9432 [] 4874109933647923646 250 251 :=
  singleCase 8 4874109933647923646 250 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 250) [1, 4, 0, 6, 7, 8] [5, 6, 8, 1, 4, 7, 3, 0, 2] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_4_251 : Block 8 9432 [] 4874109933647923646 251 252 :=
  singleCase 8 4874109933647923646 251 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 251) [0, 1, 7, 4, 3] [1, 4, 3, 2, 6, 8, 5, 7, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_4_252 : Block 8 9432 [] 4874109933647923646 252 253 :=
  singleCase 8 4874109933647923646 252 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 252) [0, 2, 5, 6, 3, 8] [2, 8, 3, 4, 5, 6, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_253 : Block 8 9432 [] 4874109933647923646 253 254 :=
  singleCase 8 4874109933647923646 253 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 253) [2, 8, 0, 3] [2, 8, 3, 4, 6, 5, 7, 0, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_4_254 : Block 8 9432 [] 4874109933647923646 254 255 :=
  singleCase 8 4874109933647923646 254 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 254) [2, 0, 7, 5, 4, 1] [4, 1, 3, 6, 2, 5, 8, 0, 7] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_4_255 : Block 8 9432 [] 4874109933647923646 255 256 :=
  singleCase 8 4874109933647923646 255 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933647923646) 255) [0, 2, 5, 7, 1, 8, 4] [3, 0, 4, 5, 2, 6, 8, 1, 7] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nrow9_4 : Block 8 9432 [] 4874109933647923646 0 256 :=
  (merge (merge (merge (merge (merge (merge (merge (merge Nb9_4_0 Nb9_4_1) (merge Nb9_4_2 Nb9_4_3)) (merge (merge Nb9_4_4 Nb9_4_5) (merge Nb9_4_6 Nb9_4_7))) (merge (merge (merge Nb9_4_8 Nb9_4_9) (merge Nb9_4_10 Nb9_4_11)) (merge (merge Nb9_4_12 Nb9_4_13) (merge Nb9_4_14 Nb9_4_15)))) (merge (merge (merge (merge Nb9_4_16 Nb9_4_17) (merge Nb9_4_18 Nb9_4_19)) (merge (merge Nb9_4_20 Nb9_4_21) (merge Nb9_4_22 Nb9_4_23))) (merge (merge (merge Nb9_4_24 Nb9_4_25) (merge Nb9_4_26 Nb9_4_27)) (merge (merge Nb9_4_28 Nb9_4_29) (merge Nb9_4_30 Nb9_4_31))))) (merge (merge (merge (merge (merge Nb9_4_32 Nb9_4_33) (merge Nb9_4_34 Nb9_4_35)) (merge (merge Nb9_4_36 Nb9_4_37) (merge Nb9_4_38 Nb9_4_39))) (merge (merge (merge Nb9_4_40 Nb9_4_41) (merge Nb9_4_42 Nb9_4_43)) (merge (merge Nb9_4_44 Nb9_4_45) (merge Nb9_4_46 Nb9_4_47)))) (merge (merge (merge (merge Nb9_4_48 Nb9_4_49) (merge Nb9_4_50 Nb9_4_51)) (merge (merge Nb9_4_52 Nb9_4_53) (merge Nb9_4_54 Nb9_4_55))) (merge (merge (merge Nb9_4_56 Nb9_4_57) (merge Nb9_4_58 Nb9_4_59)) (merge (merge Nb9_4_60 Nb9_4_61) (merge Nb9_4_62 Nb9_4_63)))))) (merge (merge (merge (merge (merge (merge Nb9_4_64 Nb9_4_65) (merge Nb9_4_66 Nb9_4_67)) (merge (merge Nb9_4_68 Nb9_4_69) (merge Nb9_4_70 Nb9_4_71))) (merge (merge (merge Nb9_4_72 Nb9_4_73) (merge Nb9_4_74 Nb9_4_75)) (merge (merge Nb9_4_76 Nb9_4_77) (merge Nb9_4_78 Nb9_4_79)))) (merge (merge (merge (merge Nb9_4_80 Nb9_4_81) (merge Nb9_4_82 Nb9_4_83)) (merge (merge Nb9_4_84 Nb9_4_85) (merge Nb9_4_86 Nb9_4_87))) (merge (merge (merge Nb9_4_88 Nb9_4_89) (merge Nb9_4_90 Nb9_4_91)) (merge (merge Nb9_4_92 Nb9_4_93) (merge Nb9_4_94 Nb9_4_95))))) (merge (merge (merge (merge (merge Nb9_4_96 Nb9_4_97) (merge Nb9_4_98 Nb9_4_99)) (merge (merge Nb9_4_100 Nb9_4_101) (merge Nb9_4_102 Nb9_4_103))) (merge (merge (merge Nb9_4_104 Nb9_4_105) (merge Nb9_4_106 Nb9_4_107)) (merge (merge Nb9_4_108 Nb9_4_109) (merge Nb9_4_110 Nb9_4_111)))) (merge (merge (merge (merge Nb9_4_112 Nb9_4_113) (merge Nb9_4_114 Nb9_4_115)) (merge (merge Nb9_4_116 Nb9_4_117) (merge Nb9_4_118 Nb9_4_119))) (merge (merge (merge Nb9_4_120 Nb9_4_121) (merge Nb9_4_122 Nb9_4_123)) (merge (merge Nb9_4_124 Nb9_4_125) (merge Nb9_4_126 Nb9_4_127))))))) (merge (merge (merge (merge (merge (merge (merge Nb9_4_128 Nb9_4_129) (merge Nb9_4_130 Nb9_4_131)) (merge (merge Nb9_4_132 Nb9_4_133) (merge Nb9_4_134 Nb9_4_135))) (merge (merge (merge Nb9_4_136 Nb9_4_137) (merge Nb9_4_138 Nb9_4_139)) (merge (merge Nb9_4_140 Nb9_4_141) (merge Nb9_4_142 Nb9_4_143)))) (merge (merge (merge (merge Nb9_4_144 Nb9_4_145) (merge Nb9_4_146 Nb9_4_147)) (merge (merge Nb9_4_148 Nb9_4_149) (merge Nb9_4_150 Nb9_4_151))) (merge (merge (merge Nb9_4_152 Nb9_4_153) (merge Nb9_4_154 Nb9_4_155)) (merge (merge Nb9_4_156 Nb9_4_157) (merge Nb9_4_158 Nb9_4_159))))) (merge (merge (merge (merge (merge Nb9_4_160 Nb9_4_161) (merge Nb9_4_162 Nb9_4_163)) (merge (merge Nb9_4_164 Nb9_4_165) (merge Nb9_4_166 Nb9_4_167))) (merge (merge (merge Nb9_4_168 Nb9_4_169) (merge Nb9_4_170 Nb9_4_171)) (merge (merge Nb9_4_172 Nb9_4_173) (merge Nb9_4_174 Nb9_4_175)))) (merge (merge (merge (merge Nb9_4_176 Nb9_4_177) (merge Nb9_4_178 Nb9_4_179)) (merge (merge Nb9_4_180 Nb9_4_181) (merge Nb9_4_182 Nb9_4_183))) (merge (merge (merge Nb9_4_184 Nb9_4_185) (merge Nb9_4_186 Nb9_4_187)) (merge (merge Nb9_4_188 Nb9_4_189) (merge Nb9_4_190 Nb9_4_191)))))) (merge (merge (merge (merge (merge (merge Nb9_4_192 Nb9_4_193) (merge Nb9_4_194 Nb9_4_195)) (merge (merge Nb9_4_196 Nb9_4_197) (merge Nb9_4_198 Nb9_4_199))) (merge (merge (merge Nb9_4_200 Nb9_4_201) (merge Nb9_4_202 Nb9_4_203)) (merge (merge Nb9_4_204 Nb9_4_205) (merge Nb9_4_206 Nb9_4_207)))) (merge (merge (merge (merge Nb9_4_208 Nb9_4_209) (merge Nb9_4_210 Nb9_4_211)) (merge (merge Nb9_4_212 Nb9_4_213) (merge Nb9_4_214 Nb9_4_215))) (merge (merge (merge Nb9_4_216 Nb9_4_217) (merge Nb9_4_218 Nb9_4_219)) (merge (merge Nb9_4_220 Nb9_4_221) (merge Nb9_4_222 Nb9_4_223))))) (merge (merge (merge (merge (merge Nb9_4_224 Nb9_4_225) (merge Nb9_4_226 Nb9_4_227)) (merge (merge Nb9_4_228 Nb9_4_229) (merge Nb9_4_230 Nb9_4_231))) (merge (merge (merge Nb9_4_232 Nb9_4_233) (merge Nb9_4_234 Nb9_4_235)) (merge (merge Nb9_4_236 Nb9_4_237) (merge Nb9_4_238 Nb9_4_239)))) (merge (merge (merge (merge Nb9_4_240 Nb9_4_241) (merge Nb9_4_242 Nb9_4_243)) (merge (merge Nb9_4_244 Nb9_4_245) (merge Nb9_4_246 Nb9_4_247))) (merge (merge (merge Nb9_4_248 Nb9_4_249) (merge Nb9_4_250 Nb9_4_251)) (merge (merge Nb9_4_252 Nb9_4_253) (merge Nb9_4_254 Nb9_4_255))))))))
end NineCeiling
