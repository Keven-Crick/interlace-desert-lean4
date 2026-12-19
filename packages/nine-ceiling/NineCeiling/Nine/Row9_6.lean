module
public import NineCeiling.Nine.Values
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 6 from order 8.
theorem Nb9_6_0 : Block 8 9432 [] 5017662176036017320 0 1 :=
  singleCase 8 5017662176036017320 0 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 0) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 654677868466921084723200) (by decide +kernel)) Nv9_654677868466921084723200) (by decide))
theorem Nb9_6_1 : Block 8 9432 [] 5017662176036017320 1 2 :=
  singleCase 8 5017662176036017320 1 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 1) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_2 : Block 8 9432 [] 5017662176036017320 2 3 :=
  singleCase 8 5017662176036017320 2 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 2) [] [0, 2, 1, 4, 3, 8, 7, 6, 5] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_3 : Block 8 9432 [] 5017662176036017320 3 4 :=
  singleCase 8 5017662176036017320 3 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 3) [0, 1, 4] [1, 4, 3, 8, 5, 0, 2, 7, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_4 : Block 8 9432 [] 5017662176036017320 4 5 :=
  singleCase 8 5017662176036017320 4 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 4) [] [0, 3, 6, 1, 4, 5, 2, 7, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_5 : Block 8 9432 [] 5017662176036017320 5 6 :=
  singleCase 8 5017662176036017320 5 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 5) [0, 1] [0, 6, 1, 5, 4, 8, 7, 2, 3] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_6 : Block 8 9432 [] 5017662176036017320 6 7 :=
  singleCase 8 5017662176036017320 6 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 6) [0, 2, 5] [2, 4, 5, 1, 6, 0, 3, 8, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_7 : Block 8 9432 [] 5017662176036017320 7 8 :=
  singleCase 8 5017662176036017320 7 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 7) [2, 0, 4, 6, 8] [6, 1, 5, 8, 7, 0, 2, 3, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_8 : Block 8 9432 [] 5017662176036017320 8 9 :=
  singleCase 8 5017662176036017320 8 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 8) [] [0, 4, 7, 2, 3, 8, 1, 6, 5] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_9 : Block 8 9432 [] 5017662176036017320 9 10 :=
  singleCase 8 5017662176036017320 9 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 9) [0, 1, 6] [1, 5, 6, 2, 7, 0, 4, 3, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_10 : Block 8 9432 [] 5017662176036017320 10 11 :=
  singleCase 8 5017662176036017320 10 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 10) [0, 2] [0, 7, 2, 8, 3, 5, 6, 1, 4] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_11 : Block 8 9432 [] 5017662176036017320 11 12 :=
  singleCase 8 5017662176036017320 11 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 11) [1, 0, 3, 5, 7] [7, 2, 6, 3, 8, 0, 1, 4, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_12 : Block 8 9432 [] 5017662176036017320 12 13 :=
  singleCase 8 5017662176036017320 12 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 12) [0, 3, 2] [3, 5, 2, 6, 7, 0, 4, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_13 : Block 8 9432 [] 5017662176036017320 13 14 :=
  singleCase 8 5017662176036017320 13 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 13) [1, 0, 2, 6, 8, 4] [4, 6, 1, 7, 8, 0, 5, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_14 : Block 8 9432 [] 5017662176036017320 14 15 :=
  singleCase 8 5017662176036017320 14 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 14) [1, 2, 0, 5, 7, 3] [3, 7, 2, 6, 5, 0, 8, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_15 : Block 8 9432 [] 5017662176036017320 15 16 :=
  singleCase 8 5017662176036017320 15 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 15) [0, 3, 0] [0, 2, 3, 5, 4, 8, 7, 6, 1] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_16 : Block 8 9432 [] 5017662176036017320 16 17 :=
  singleCase 8 5017662176036017320 16 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 16) [] [0, 5, 8, 1, 4, 3, 2, 7, 6] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_17 : Block 8 9432 [] 5017662176036017320 17 18 :=
  singleCase 8 5017662176036017320 17 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 17) [0, 1] [0, 8, 1, 3, 4, 6, 7, 2, 5] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_18 : Block 8 9432 [] 5017662176036017320 18 19 :=
  singleCase 8 5017662176036017320 18 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 18) [0, 2, 3] [2, 4, 3, 1, 8, 0, 5, 6, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_19 : Block 8 9432 [] 5017662176036017320 19 20 :=
  singleCase 8 5017662176036017320 19 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 19) [2, 0, 4, 6, 8] [8, 1, 3, 6, 7, 0, 2, 5, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_20 : Block 8 9432 [] 5017662176036017320 20 21 :=
  singleCase 8 5017662176036017320 20 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 20) [0, 3] [0, 8, 2, 5, 3, 4, 1, 6, 7] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_21 : Block 8 9432 [] 5017662176036017320 21 22 :=
  singleCase 8 5017662176036017320 21 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 21) [0, 1, 0] [4, 0, 2, 3, 1, 5, 8, 7, 6] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_22 : Block 8 9432 [] 5017662176036017320 22 23 :=
  singleCase 8 5017662176036017320 22 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 22) [2, 0, 4, 7, 6, 8] [7, 5, 1, 8, 6, 0, 2, 3, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_23 : Block 8 9432 [] 5017662176036017320 23 24 :=
  singleCase 8 5017662176036017320 23 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 23) [0] [4, 1, 3, 6, 5, 0, 2, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_24 : Block 8 9432 [] 5017662176036017320 24 25 :=
  singleCase 8 5017662176036017320 24 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 24) [0, 4, 1] [4, 6, 1, 7, 8, 0, 5, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_25 : Block 8 9432 [] 5017662176036017320 25 26 :=
  singleCase 8 5017662176036017320 25 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 25) [1, 0, 2, 6, 8, 4] [4, 8, 1, 7, 6, 0, 3, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_26 : Block 8 9432 [] 5017662176036017320 26 27 :=
  singleCase 8 5017662176036017320 26 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 26) [1, 2, 0, 3, 7, 5] [5, 7, 2, 8, 3, 0, 6, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_27 : Block 8 9432 [] 5017662176036017320 27 28 :=
  singleCase 8 5017662176036017320 27 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 27) [0, 4, 0] [0, 1, 3, 6, 5, 4, 2, 7, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_28 : Block 8 9432 [] 5017662176036017320 28 29 :=
  singleCase 8 5017662176036017320 28 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 28) [1, 2, 6, 4, 0, 8] [1, 5, 6, 2, 7, 0, 4, 3, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_29 : Block 8 9432 [] 5017662176036017320 29 30 :=
  singleCase 8 5017662176036017320 29 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 29) [0, 2, 6, 8] [4, 0, 7, 2, 3, 8, 1, 6, 5] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_30 : Block 8 9432 [] 5017662176036017320 30 31 :=
  singleCase 8 5017662176036017320 30 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 30) [0, 2, 0] [0, 7, 3, 4, 2, 5, 6, 1, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_31 : Block 8 9432 [] 5017662176036017320 31 32 :=
  singleCase 8 5017662176036017320 31 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 31) [1, 3, 5, 0, 7] [4, 1, 3, 6, 5, 0, 2, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_32 : Block 8 9432 [] 5017662176036017320 32 33 :=
  singleCase 8 5017662176036017320 32 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 32) [] [0, 6, 3, 2, 5, 4, 1, 8, 7] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_33 : Block 8 9432 [] 5017662176036017320 33 34 :=
  singleCase 8 5017662176036017320 33 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 33) [0, 1, 4] [1, 5, 3, 8, 4, 0, 6, 7, 2] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_34 : Block 8 9432 [] 5017662176036017320 34 35 :=
  singleCase 8 5017662176036017320 34 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 34) [0, 2] [0, 3, 2, 4, 5, 7, 8, 1, 6] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_35 : Block 8 9432 [] 5017662176036017320 35 36 :=
  singleCase 8 5017662176036017320 35 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 35) [1, 0, 3, 5, 7] [3, 2, 4, 7, 8, 0, 1, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_36 : Block 8 9432 [] 5017662176036017320 36 37 :=
  singleCase 8 5017662176036017320 36 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 36) [0, 3, 2] [3, 2, 5, 4, 7, 0, 6, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_37 : Block 8 9432 [] 5017662176036017320 37 38 :=
  singleCase 8 5017662176036017320 37 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 37) [2, 4, 6, 0, 8] [2, 3, 5, 8, 7, 0, 6, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_38 : Block 8 9432 [] 5017662176036017320 38 39 :=
  singleCase 8 5017662176036017320 38 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 38) [1, 3, 0, 5, 7] [1, 6, 4, 7, 8, 0, 3, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_39 : Block 8 9432 [] 5017662176036017320 39 40 :=
  singleCase 8 5017662176036017320 39 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 39) [0, 1, 3, 5, 7] [0, 6, 1, 5, 4, 8, 7, 2, 3] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_40 : Block 8 9432 [] 5017662176036017320 40 41 :=
  singleCase 8 5017662176036017320 40 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 40) [0, 4] [0, 3, 1, 6, 4, 5, 2, 7, 8] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_41 : Block 8 9432 [] 5017662176036017320 41 42 :=
  singleCase 8 5017662176036017320 41 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 41) [1, 0, 5, 8, 3, 7] [8, 4, 2, 7, 3, 0, 1, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_42 : Block 8 9432 [] 5017662176036017320 42 43 :=
  singleCase 8 5017662176036017320 42 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 42) [0, 2, 0] [5, 0, 1, 4, 2, 6, 3, 8, 7] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_43 : Block 8 9432 [] 5017662176036017320 43 44 :=
  singleCase 8 5017662176036017320 43 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 43) [0] [5, 2, 4, 7, 6, 0, 1, 8, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_44 : Block 8 9432 [] 5017662176036017320 44 45 :=
  singleCase 8 5017662176036017320 44 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 44) [1, 3, 0, 5, 7] [7, 6, 2, 1, 8, 0, 3, 4, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_45 : Block 8 9432 [] 5017662176036017320 45 46 :=
  singleCase 8 5017662176036017320 45 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 45) [0, 1, 0] [0, 6, 1, 5, 4, 8, 7, 2, 3] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_46 : Block 8 9432 [] 5017662176036017320 46 47 :=
  singleCase 8 5017662176036017320 46 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 46) [0] [5, 6, 2, 1, 4, 0, 3, 8, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_47 : Block 8 9432 [] 5017662176036017320 47 48 :=
  singleCase 8 5017662176036017320 47 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 47) [1, 0, 8, 2, 4, 6] [5, 2, 1, 7, 8, 0, 4, 6, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_48 : Block 8 9432 [] 5017662176036017320 48 49 :=
  singleCase 8 5017662176036017320 48 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 48) [0, 5, 2] [5, 7, 2, 8, 3, 0, 6, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_49 : Block 8 9432 [] 5017662176036017320 49 50 :=
  singleCase 8 5017662176036017320 49 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 49) [1, 0, 2, 4, 8, 6] [6, 8, 1, 3, 4, 0, 7, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_50 : Block 8 9432 [] 5017662176036017320 50 51 :=
  singleCase 8 5017662176036017320 50 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 50) [1, 2, 0, 3, 7, 5] [5, 3, 2, 8, 7, 0, 4, 1, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_51 : Block 8 9432 [] 5017662176036017320 51 52 :=
  singleCase 8 5017662176036017320 51 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 51) [0, 5, 0] [0, 2, 4, 7, 6, 5, 1, 8, 3] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_52 : Block 8 9432 [] 5017662176036017320 52 53 :=
  singleCase 8 5017662176036017320 52 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 52) [2, 4, 6, 0, 8] [8, 3, 1, 2, 7, 0, 6, 5, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_53 : Block 8 9432 [] 5017662176036017320 53 54 :=
  singleCase 8 5017662176036017320 53 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 53) [0] [4, 3, 1, 2, 5, 0, 6, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_54 : Block 8 9432 [] 5017662176036017320 54 55 :=
  singleCase 8 5017662176036017320 54 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 54) [0, 2, 0] [0, 3, 2, 4, 5, 7, 8, 1, 6] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_55 : Block 8 9432 [] 5017662176036017320 55 56 :=
  singleCase 8 5017662176036017320 55 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 55) [1, 0, 3, 4, 5, 7] [5, 6, 3, 7, 8, 0, 4, 2, 1] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_56 : Block 8 9432 [] 5017662176036017320 56 57 :=
  singleCase 8 5017662176036017320 56 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 56) [1, 2, 3, 5, 0, 7] [2, 4, 3, 1, 8, 0, 5, 6, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_57 : Block 8 9432 [] 5017662176036017320 57 58 :=
  singleCase 8 5017662176036017320 57 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 57) [0, 1, 0] [0, 8, 4, 5, 1, 6, 7, 2, 3] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_58 : Block 8 9432 [] 5017662176036017320 58 59 :=
  singleCase 8 5017662176036017320 58 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 58) [0, 1, 3, 7] [5, 0, 8, 1, 4, 3, 2, 7, 6] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_59 : Block 8 9432 [] 5017662176036017320 59 60 :=
  singleCase 8 5017662176036017320 59 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 59) [2, 4, 6, 0, 8] [5, 2, 4, 7, 6, 0, 1, 8, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_60 : Block 8 9432 [] 5017662176036017320 60 61 :=
  singleCase 8 5017662176036017320 60 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 60) [0, 4, 0] [0, 3, 1, 2, 5, 4, 6, 7, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_61 : Block 8 9432 [] 5017662176036017320 61 62 :=
  singleCase 8 5017662176036017320 61 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 61) [1, 3, 5, 0, 7] [4, 3, 1, 2, 5, 0, 6, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_62 : Block 8 9432 [] 5017662176036017320 62 63 :=
  singleCase 8 5017662176036017320 62 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 62) [2, 4, 6, 0, 8] [5, 6, 2, 1, 4, 0, 3, 8, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_63 : Block 8 9432 [] 5017662176036017320 63 64 :=
  singleCase 8 5017662176036017320 63 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 63) [0, 1, 4] [5, 2, 1, 7, 8, 0, 4, 6, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_64 : Block 8 9432 [] 5017662176036017320 64 65 :=
  singleCase 8 5017662176036017320 64 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 64) [] [0, 7, 4, 1, 6, 5, 2, 3, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_65 : Block 8 9432 [] 5017662176036017320 65 66 :=
  singleCase 8 5017662176036017320 65 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 65) [0, 1] [0, 4, 1, 5, 6, 8, 3, 2, 7] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_66 : Block 8 9432 [] 5017662176036017320 66 67 :=
  singleCase 8 5017662176036017320 66 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 66) [0, 2, 3] [2, 8, 3, 1, 4, 0, 7, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_67 : Block 8 9432 [] 5017662176036017320 67 68 :=
  singleCase 8 5017662176036017320 67 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 67) [2, 0, 4, 6, 8] [4, 1, 3, 6, 5, 0, 2, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_68 : Block 8 9432 [] 5017662176036017320 68 69 :=
  singleCase 8 5017662176036017320 68 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 68) [0, 3] [0, 4, 2, 7, 3, 8, 1, 6, 5] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_69 : Block 8 9432 [] 5017662176036017320 69 70 :=
  singleCase 8 5017662176036017320 69 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 69) [0, 1, 0] [8, 0, 2, 3, 1, 7, 4, 5, 6] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_70 : Block 8 9432 [] 5017662176036017320 70 71 :=
  singleCase 8 5017662176036017320 70 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 70) [2, 0, 5, 4, 6, 8] [5, 3, 1, 6, 4, 0, 2, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_71 : Block 8 9432 [] 5017662176036017320 71 72 :=
  singleCase 8 5017662176036017320 71 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 71) [0] [8, 1, 3, 6, 7, 0, 2, 5, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_72 : Block 8 9432 [] 5017662176036017320 72 73 :=
  singleCase 8 5017662176036017320 72 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 72) [0, 4, 1] [4, 1, 6, 5, 8, 0, 7, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_73 : Block 8 9432 [] 5017662176036017320 73 74 :=
  singleCase 8 5017662176036017320 73 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 73) [2, 4, 0, 6, 8] [2, 7, 3, 6, 5, 0, 4, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_74 : Block 8 9432 [] 5017662176036017320 74 75 :=
  singleCase 8 5017662176036017320 74 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 74) [1, 3, 5, 7, 0] [1, 4, 6, 3, 8, 0, 7, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_75 : Block 8 9432 [] 5017662176036017320 75 76 :=
  singleCase 8 5017662176036017320 75 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 75) [0, 1, 3, 5, 7] [0, 4, 1, 5, 6, 8, 3, 2, 7] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_76 : Block 8 9432 [] 5017662176036017320 76 77 :=
  singleCase 8 5017662176036017320 76 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 76) [2, 4, 0, 6, 8] [6, 7, 1, 2, 5, 0, 4, 3, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_77 : Block 8 9432 [] 5017662176036017320 77 78 :=
  singleCase 8 5017662176036017320 77 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 77) [0] [8, 7, 1, 2, 3, 0, 4, 5, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_78 : Block 8 9432 [] 5017662176036017320 78 79 :=
  singleCase 8 5017662176036017320 78 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 78) [0, 2, 0] [0, 7, 2, 8, 3, 5, 6, 1, 4] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_79 : Block 8 9432 [] 5017662176036017320 79 80 :=
  singleCase 8 5017662176036017320 79 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 79) [1, 0, 3, 5, 2, 7] [8, 1, 2, 6, 5, 0, 3, 7, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_80 : Block 8 9432 [] 5017662176036017320 80 81 :=
  singleCase 8 5017662176036017320 80 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 80) [0, 5] [0, 4, 2, 7, 5, 6, 1, 8, 3] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_81 : Block 8 9432 [] 5017662176036017320 81 82 :=
  singleCase 8 5017662176036017320 81 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 81) [0, 1, 0] [6, 0, 2, 3, 4, 7, 1, 5, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_82 : Block 8 9432 [] 5017662176036017320 82 83 :=
  singleCase 8 5017662176036017320 82 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 82) [2, 0, 3, 4, 6, 8] [3, 5, 1, 8, 4, 0, 2, 7, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_83 : Block 8 9432 [] 5017662176036017320 83 84 :=
  singleCase 8 5017662176036017320 83 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 83) [0] [6, 1, 5, 8, 7, 0, 2, 3, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_84 : Block 8 9432 [] 5017662176036017320 84 85 :=
  singleCase 8 5017662176036017320 84 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 84) [0, 3, 0] [2, 0, 6, 1, 4, 7, 3, 5, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_85 : Block 8 9432 [] 5017662176036017320 85 86 :=
  singleCase 8 5017662176036017320 85 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 85) [0, 1] [0, 1, 4, 3, 6, 8, 5, 2, 7] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_86 : Block 8 9432 [] 5017662176036017320 86 87 :=
  singleCase 8 5017662176036017320 86 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 86) [0, 4, 6, 8] [2, 0, 1, 4, 3, 8, 7, 6, 5] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_87 : Block 8 9432 [] 5017662176036017320 87 88 :=
  singleCase 8 5017662176036017320 87 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 87) [1, 0, 4, 2, 6, 8] [1, 6, 5, 4, 7, 0, 2, 3, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_88 : Block 8 9432 [] 5017662176036017320 88 89 :=
  singleCase 8 5017662176036017320 88 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 88) [2, 4, 0, 6, 8] [8, 7, 1, 2, 3, 0, 4, 5, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_89 : Block 8 9432 [] 5017662176036017320 89 90 :=
  singleCase 8 5017662176036017320 89 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 89) [0] [6, 7, 1, 2, 5, 0, 4, 3, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_90 : Block 8 9432 [] 5017662176036017320 90 91 :=
  singleCase 8 5017662176036017320 90 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 90) [0, 2, 0] [0, 7, 2, 6, 5, 3, 8, 1, 4] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_91 : Block 8 9432 [] 5017662176036017320 91 92 :=
  singleCase 8 5017662176036017320 91 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 91) [1, 0, 3, 2, 5, 7] [6, 1, 2, 8, 3, 0, 5, 7, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_92 : Block 8 9432 [] 5017662176036017320 92 93 :=
  singleCase 8 5017662176036017320 92 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 92) [0] [2, 7, 3, 6, 5, 0, 4, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_93 : Block 8 9432 [] 5017662176036017320 93 94 :=
  singleCase 8 5017662176036017320 93 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 93) [1, 0, 2, 6, 8, 4] [4, 1, 6, 5, 8, 0, 7, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_94 : Block 8 9432 [] 5017662176036017320 94 95 :=
  singleCase 8 5017662176036017320 94 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 94) [1, 3, 5, 7, 0] [2, 7, 3, 6, 5, 0, 4, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_95 : Block 8 9432 [] 5017662176036017320 95 96 :=
  singleCase 8 5017662176036017320 95 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 95) [0, 3, 0] [0, 3, 2, 5, 8, 4, 7, 6, 1] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_96 : Block 8 9432 [] 5017662176036017320 96 97 :=
  singleCase 8 5017662176036017320 96 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 96) [0, 6, 1] [6, 8, 1, 3, 4, 0, 7, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_97 : Block 8 9432 [] 5017662176036017320 97 98 :=
  singleCase 8 5017662176036017320 97 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 97) [1, 0, 2, 4, 8, 6] [6, 4, 1, 3, 8, 0, 5, 2, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_98 : Block 8 9432 [] 5017662176036017320 98 99 :=
  singleCase 8 5017662176036017320 98 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 98) [1, 2, 0, 3, 5, 7] [7, 3, 2, 4, 5, 0, 8, 1, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_99 : Block 8 9432 [] 5017662176036017320 99 100 :=
  singleCase 8 5017662176036017320 99 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 99) [0, 6, 0] [0, 1, 5, 8, 7, 6, 2, 3, 4] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_100 : Block 8 9432 [] 5017662176036017320 100 101 :=
  singleCase 8 5017662176036017320 100 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 100) [2, 4, 6, 0, 8] [4, 3, 1, 2, 5, 0, 6, 7, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_101 : Block 8 9432 [] 5017662176036017320 101 102 :=
  singleCase 8 5017662176036017320 101 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 101) [0] [8, 3, 1, 2, 7, 0, 6, 5, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_102 : Block 8 9432 [] 5017662176036017320 102 103 :=
  singleCase 8 5017662176036017320 102 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 102) [0, 2, 0] [0, 3, 2, 8, 7, 5, 4, 1, 6] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_103 : Block 8 9432 [] 5017662176036017320 103 104 :=
  singleCase 8 5017662176036017320 103 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 103) [1, 0, 3, 5, 7, 8] [7, 6, 3, 5, 4, 0, 8, 2, 1] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_104 : Block 8 9432 [] 5017662176036017320 104 105 :=
  singleCase 8 5017662176036017320 104 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 104) [1, 3, 5, 7, 0] [3, 4, 2, 1, 8, 0, 7, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_105 : Block 8 9432 [] 5017662176036017320 105 106 :=
  singleCase 8 5017662176036017320 105 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 105) [0, 1, 0] [0, 4, 1, 5, 6, 8, 3, 2, 7] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_106 : Block 8 9432 [] 5017662176036017320 106 107 :=
  singleCase 8 5017662176036017320 106 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 106) [0] [5, 4, 2, 1, 6, 0, 7, 8, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_107 : Block 8 9432 [] 5017662176036017320 107 108 :=
  singleCase 8 5017662176036017320 107 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 107) [1, 0, 8, 2, 6, 4] [5, 2, 1, 3, 8, 0, 6, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_108 : Block 8 9432 [] 5017662176036017320 108 109 :=
  singleCase 8 5017662176036017320 108 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 108) [0, 1, 3, 5, 7] [0, 4, 2, 7, 3, 8, 1, 6, 5] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_109 : Block 8 9432 [] 5017662176036017320 109 110 :=
  singleCase 8 5017662176036017320 109 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 109) [1, 0, 3, 5, 7, 8] [1, 6, 2, 7, 3, 0, 8, 4, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_110 : Block 8 9432 [] 5017662176036017320 110 111 :=
  singleCase 8 5017662176036017320 110 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 110) [2, 0, 4, 5, 6, 8] [2, 7, 1, 6, 4, 0, 5, 3, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_111 : Block 8 9432 [] 5017662176036017320 111 112 :=
  singleCase 8 5017662176036017320 111 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 111) [0, 1, 8] [5, 2, 4, 3, 6, 0, 8, 1, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_112 : Block 8 9432 [] 5017662176036017320 112 113 :=
  singleCase 8 5017662176036017320 112 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 112) [1, 2, 4, 6, 0, 8] [1, 5, 3, 8, 4, 0, 6, 7, 2] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_113 : Block 8 9432 [] 5017662176036017320 113 114 :=
  singleCase 8 5017662176036017320 113 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 113) [0, 2, 4, 8] [6, 0, 3, 2, 5, 4, 1, 8, 7] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_114 : Block 8 9432 [] 5017662176036017320 114 115 :=
  singleCase 8 5017662176036017320 114 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 114) [0, 2, 0] [0, 3, 5, 6, 2, 7, 8, 1, 4] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_115 : Block 8 9432 [] 5017662176036017320 115 116 :=
  singleCase 8 5017662176036017320 115 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 115) [1, 3, 5, 7, 0] [6, 1, 5, 8, 7, 0, 2, 3, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_116 : Block 8 9432 [] 5017662176036017320 116 117 :=
  singleCase 8 5017662176036017320 116 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 116) [0] [2, 3, 5, 8, 7, 0, 6, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_117 : Block 8 9432 [] 5017662176036017320 117 118 :=
  singleCase 8 5017662176036017320 117 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 117) [1, 0, 2, 4, 8, 6] [6, 1, 4, 5, 8, 0, 3, 2, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_118 : Block 8 9432 [] 5017662176036017320 118 119 :=
  singleCase 8 5017662176036017320 118 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 118) [1, 3, 5, 7, 0] [2, 3, 5, 8, 7, 0, 6, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_119 : Block 8 9432 [] 5017662176036017320 119 120 :=
  singleCase 8 5017662176036017320 119 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 119) [0, 5, 0] [0, 5, 2, 7, 4, 6, 3, 8, 1] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_120 : Block 8 9432 [] 5017662176036017320 120 121 :=
  singleCase 8 5017662176036017320 120 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 120) [0, 5, 0] [0, 4, 2, 1, 6, 5, 7, 8, 3] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_121 : Block 8 9432 [] 5017662176036017320 121 122 :=
  singleCase 8 5017662176036017320 121 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 121) [1, 3, 5, 7, 0] [6, 7, 1, 2, 5, 0, 4, 3, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_122 : Block 8 9432 [] 5017662176036017320 122 123 :=
  singleCase 8 5017662176036017320 122 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 122) [2, 4, 6, 0, 8] [5, 4, 2, 1, 6, 0, 7, 8, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_123 : Block 8 9432 [] 5017662176036017320 123 124 :=
  singleCase 8 5017662176036017320 123 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 123) [0, 1, 6] [5, 2, 1, 3, 8, 0, 6, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_124 : Block 8 9432 [] 5017662176036017320 124 125 :=
  singleCase 8 5017662176036017320 124 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 124) [1, 2, 3, 0, 5, 7] [5, 6, 3, 1, 8, 0, 2, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_125 : Block 8 9432 [] 5017662176036017320 125 126 :=
  singleCase 8 5017662176036017320 125 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 125) [0, 1, 0] [0, 1, 4, 5, 8, 6, 3, 2, 7] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_126 : Block 8 9432 [] 5017662176036017320 126 127 :=
  singleCase 8 5017662176036017320 126 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 126) [0, 2, 3] [5, 6, 3, 1, 8, 0, 2, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_127 : Block 8 9432 [] 5017662176036017320 127 128 :=
  singleCase 8 5017662176036017320 127 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 127) [1, 2, 8, 4, 6, 0] [5, 2, 4, 3, 6, 0, 8, 1, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_128 : Block 8 9432 [] 5017662176036017320 128 129 :=
  singleCase 8 5017662176036017320 128 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 128) [] [0, 8, 5, 2, 3, 4, 1, 6, 7] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_129 : Block 8 9432 [] 5017662176036017320 129 130 :=
  singleCase 8 5017662176036017320 129 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 129) [0, 1, 4] [1, 3, 4, 2, 5, 0, 8, 7, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_130 : Block 8 9432 [] 5017662176036017320 130 131 :=
  singleCase 8 5017662176036017320 130 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 130) [0, 2] [0, 5, 2, 4, 3, 7, 6, 1, 8] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_131 : Block 8 9432 [] 5017662176036017320 131 132 :=
  singleCase 8 5017662176036017320 131 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 131) [1, 0, 3, 5, 7] [5, 2, 4, 7, 6, 0, 1, 8, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_132 : Block 8 9432 [] 5017662176036017320 132 133 :=
  singleCase 8 5017662176036017320 132 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 132) [0, 3, 2] [3, 7, 2, 6, 5, 0, 8, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_133 : Block 8 9432 [] 5017662176036017320 133 134 :=
  singleCase 8 5017662176036017320 133 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 133) [1, 0, 2, 4, 6, 8] [8, 6, 1, 5, 4, 0, 7, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_134 : Block 8 9432 [] 5017662176036017320 134 135 :=
  singleCase 8 5017662176036017320 134 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 134) [1, 2, 0, 5, 7, 3] [3, 5, 2, 6, 7, 0, 4, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_135 : Block 8 9432 [] 5017662176036017320 135 136 :=
  singleCase 8 5017662176036017320 135 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 135) [0, 3, 0] [0, 2, 3, 7, 8, 4, 5, 6, 1] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_136 : Block 8 9432 [] 5017662176036017320 136 137 :=
  singleCase 8 5017662176036017320 136 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 136) [0, 4] [0, 5, 1, 2, 3, 4, 8, 7, 6] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_137 : Block 8 9432 [] 5017662176036017320 137 138 :=
  singleCase 8 5017662176036017320 137 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 137) [1, 0, 3, 6, 5, 7] [6, 4, 2, 7, 5, 0, 1, 8, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_138 : Block 8 9432 [] 5017662176036017320 138 139 :=
  singleCase 8 5017662176036017320 138 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 138) [0, 2, 0] [3, 0, 1, 4, 2, 8, 5, 6, 7] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_139 : Block 8 9432 [] 5017662176036017320 139 140 :=
  singleCase 8 5017662176036017320 139 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 139) [0] [3, 2, 4, 7, 8, 0, 1, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_140 : Block 8 9432 [] 5017662176036017320 140 141 :=
  singleCase 8 5017662176036017320 140 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 140) [1, 2, 5, 3, 0, 7] [2, 4, 5, 1, 6, 0, 3, 8, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_141 : Block 8 9432 [] 5017662176036017320 141 142 :=
  singleCase 8 5017662176036017320 141 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 141) [0, 1, 0] [0, 6, 4, 3, 1, 8, 7, 2, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_142 : Block 8 9432 [] 5017662176036017320 142 143 :=
  singleCase 8 5017662176036017320 142 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 142) [0, 1, 5, 7] [3, 0, 6, 1, 4, 5, 2, 7, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_143 : Block 8 9432 [] 5017662176036017320 143 144 :=
  singleCase 8 5017662176036017320 143 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 143) [2, 4, 6, 8, 0] [3, 2, 4, 7, 8, 0, 1, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_144 : Block 8 9432 [] 5017662176036017320 144 145 :=
  singleCase 8 5017662176036017320 144 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 144) [0, 5, 2] [5, 2, 3, 4, 7, 0, 8, 1, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_145 : Block 8 9432 [] 5017662176036017320 145 146 :=
  singleCase 8 5017662176036017320 145 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 145) [2, 4, 6, 8, 0] [2, 5, 3, 6, 7, 0, 8, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_146 : Block 8 9432 [] 5017662176036017320 146 147 :=
  singleCase 8 5017662176036017320 146 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 146) [1, 3, 5, 0, 7] [1, 8, 4, 7, 6, 0, 5, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_147 : Block 8 9432 [] 5017662176036017320 147 148 :=
  singleCase 8 5017662176036017320 147 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 147) [0, 1, 3, 5, 7] [0, 8, 1, 3, 4, 6, 7, 2, 5] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_148 : Block 8 9432 [] 5017662176036017320 148 149 :=
  singleCase 8 5017662176036017320 148 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 148) [2, 4, 6, 8, 0] [6, 5, 1, 2, 7, 0, 8, 3, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_149 : Block 8 9432 [] 5017662176036017320 149 150 :=
  singleCase 8 5017662176036017320 149 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 149) [0] [4, 5, 1, 2, 3, 0, 8, 7, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_150 : Block 8 9432 [] 5017662176036017320 150 151 :=
  singleCase 8 5017662176036017320 150 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 150) [0, 2, 0] [0, 5, 2, 4, 3, 7, 6, 1, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_151 : Block 8 9432 [] 5017662176036017320 151 152 :=
  singleCase 8 5017662176036017320 151 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 151) [1, 0, 3, 5, 7, 2] [4, 1, 2, 6, 7, 0, 3, 5, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_152 : Block 8 9432 [] 5017662176036017320 152 153 :=
  singleCase 8 5017662176036017320 152 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 152) [1, 3, 5, 0, 7] [7, 8, 2, 1, 6, 0, 5, 4, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_153 : Block 8 9432 [] 5017662176036017320 153 154 :=
  singleCase 8 5017662176036017320 153 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 153) [0, 1, 0] [0, 8, 1, 3, 4, 6, 7, 2, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_154 : Block 8 9432 [] 5017662176036017320 154 155 :=
  singleCase 8 5017662176036017320 154 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 154) [0] [3, 8, 2, 1, 4, 0, 5, 6, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_155 : Block 8 9432 [] 5017662176036017320 155 156 :=
  singleCase 8 5017662176036017320 155 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 155) [1, 0, 6, 2, 4, 8] [3, 2, 1, 7, 6, 0, 4, 8, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_156 : Block 8 9432 [] 5017662176036017320 156 157 :=
  singleCase 8 5017662176036017320 156 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 156) [0, 3, 0] [0, 8, 2, 1, 4, 3, 5, 6, 7] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_157 : Block 8 9432 [] 5017662176036017320 157 158 :=
  singleCase 8 5017662176036017320 157 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 157) [1, 3, 5, 0, 7] [4, 5, 1, 2, 3, 0, 8, 7, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_158 : Block 8 9432 [] 5017662176036017320 158 159 :=
  singleCase 8 5017662176036017320 158 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 158) [2, 4, 6, 8, 0] [3, 8, 2, 1, 4, 0, 5, 6, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_159 : Block 8 9432 [] 5017662176036017320 159 160 :=
  singleCase 8 5017662176036017320 159 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 159) [0, 1, 4] [3, 2, 1, 7, 6, 0, 4, 8, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_160 : Block 8 9432 [] 5017662176036017320 160 161 :=
  singleCase 8 5017662176036017320 160 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 160) [0, 6] [0, 5, 1, 8, 6, 7, 2, 3, 4] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_161 : Block 8 9432 [] 5017662176036017320 161 162 :=
  singleCase 8 5017662176036017320 161 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 161) [1, 0, 4, 3, 5, 7] [4, 8, 2, 5, 3, 0, 1, 6, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_162 : Block 8 9432 [] 5017662176036017320 162 163 :=
  singleCase 8 5017662176036017320 162 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 162) [0, 2, 0] [7, 0, 1, 4, 3, 6, 2, 8, 5] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_163 : Block 8 9432 [] 5017662176036017320 163 164 :=
  singleCase 8 5017662176036017320 163 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 163) [0] [7, 2, 6, 3, 8, 0, 1, 4, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_164 : Block 8 9432 [] 5017662176036017320 164 165 :=
  singleCase 8 5017662176036017320 164 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 164) [1, 3, 0, 5, 7] [5, 6, 2, 1, 4, 0, 3, 8, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_165 : Block 8 9432 [] 5017662176036017320 165 166 :=
  singleCase 8 5017662176036017320 165 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 165) [0, 1, 0] [0, 6, 1, 7, 8, 4, 5, 2, 3] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_166 : Block 8 9432 [] 5017662176036017320 166 167 :=
  singleCase 8 5017662176036017320 166 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 166) [0] [7, 6, 2, 1, 8, 0, 3, 4, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_167 : Block 8 9432 [] 5017662176036017320 167 168 :=
  singleCase 8 5017662176036017320 167 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 167) [1, 0, 4, 2, 8, 6] [7, 2, 1, 5, 4, 0, 8, 6, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_168 : Block 8 9432 [] 5017662176036017320 168 169 :=
  singleCase 8 5017662176036017320 168 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 168) [0, 4, 0] [1, 0, 7, 2, 3, 6, 4, 8, 5] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_169 : Block 8 9432 [] 5017662176036017320 169 170 :=
  singleCase 8 5017662176036017320 169 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 169) [0, 3, 5, 7] [1, 0, 2, 3, 4, 5, 6, 7, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_170 : Block 8 9432 [] 5017662176036017320 170 171 :=
  singleCase 8 5017662176036017320 170 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 170) [0, 2] [0, 2, 3, 8, 5, 7, 4, 1, 6] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_171 : Block 8 9432 [] 5017662176036017320 171 172 :=
  singleCase 8 5017662176036017320 171 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 171) [1, 0, 3, 2, 5, 7] [2, 5, 4, 3, 6, 0, 1, 8, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_172 : Block 8 9432 [] 5017662176036017320 172 173 :=
  singleCase 8 5017662176036017320 172 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 172) [0] [1, 6, 4, 7, 8, 0, 3, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_173 : Block 8 9432 [] 5017662176036017320 173 174 :=
  singleCase 8 5017662176036017320 173 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 173) [2, 4, 6, 8, 0] [1, 6, 4, 7, 8, 0, 3, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_174 : Block 8 9432 [] 5017662176036017320 174 175 :=
  singleCase 8 5017662176036017320 174 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 174) [1, 2, 0, 5, 7, 3] [3, 2, 5, 4, 7, 0, 6, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_175 : Block 8 9432 [] 5017662176036017320 175 176 :=
  singleCase 8 5017662176036017320 175 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 175) [0, 4, 0] [0, 4, 1, 8, 5, 3, 6, 7, 2] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_176 : Block 8 9432 [] 5017662176036017320 176 177 :=
  singleCase 8 5017662176036017320 176 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 176) [1, 3, 5, 0, 7] [3, 8, 2, 1, 4, 0, 5, 6, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_177 : Block 8 9432 [] 5017662176036017320 177 178 :=
  singleCase 8 5017662176036017320 177 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 177) [0, 1, 0] [0, 8, 1, 7, 6, 4, 3, 2, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_178 : Block 8 9432 [] 5017662176036017320 178 179 :=
  singleCase 8 5017662176036017320 178 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 178) [0] [7, 8, 2, 1, 6, 0, 5, 4, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_179 : Block 8 9432 [] 5017662176036017320 179 180 :=
  singleCase 8 5017662176036017320 179 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 179) [1, 0, 4, 2, 6, 8] [7, 2, 1, 3, 4, 0, 6, 8, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_180 : Block 8 9432 [] 5017662176036017320 180 181 :=
  singleCase 8 5017662176036017320 180 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 180) [0, 1, 3, 5, 7] [0, 8, 2, 5, 3, 4, 1, 6, 7] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_181 : Block 8 9432 [] 5017662176036017320 181 182 :=
  singleCase 8 5017662176036017320 181 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 181) [1, 0, 3, 4, 5, 7] [1, 6, 2, 5, 3, 0, 4, 8, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_182 : Block 8 9432 [] 5017662176036017320 182 183 :=
  singleCase 8 5017662176036017320 182 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 182) [2, 0, 4, 6, 7, 8] [2, 3, 1, 8, 6, 0, 7, 5, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_183 : Block 8 9432 [] 5017662176036017320 183 184 :=
  singleCase 8 5017662176036017320 183 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 183) [0, 1, 4] [7, 2, 6, 5, 8, 0, 4, 1, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_184 : Block 8 9432 [] 5017662176036017320 184 185 :=
  singleCase 8 5017662176036017320 184 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 184) [0] [1, 8, 4, 7, 6, 0, 5, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_185 : Block 8 9432 [] 5017662176036017320 185 186 :=
  singleCase 8 5017662176036017320 185 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 185) [2, 4, 6, 8, 0] [1, 8, 4, 7, 6, 0, 5, 2, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_186 : Block 8 9432 [] 5017662176036017320 186 187 :=
  singleCase 8 5017662176036017320 186 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 186) [1, 2, 0, 3, 7, 5] [5, 2, 3, 4, 7, 0, 8, 1, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_187 : Block 8 9432 [] 5017662176036017320 187 188 :=
  singleCase 8 5017662176036017320 187 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 187) [0, 4, 0] [0, 4, 1, 6, 3, 5, 8, 7, 2] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_188 : Block 8 9432 [] 5017662176036017320 188 189 :=
  singleCase 8 5017662176036017320 188 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 188) [1, 2, 6, 0, 4, 8] [4, 3, 6, 2, 7, 0, 1, 5, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_189 : Block 8 9432 [] 5017662176036017320 189 190 :=
  singleCase 8 5017662176036017320 189 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 189) [0, 1, 6] [4, 3, 6, 2, 7, 0, 1, 5, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_190 : Block 8 9432 [] 5017662176036017320 190 191 :=
  singleCase 8 5017662176036017320 190 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 190) [0, 2, 0] [0, 2, 3, 4, 7, 5, 8, 1, 6] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_191 : Block 8 9432 [] 5017662176036017320 191 192 :=
  singleCase 8 5017662176036017320 191 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 191) [1, 0, 3, 4, 5, 7] [7, 6, 2, 5, 8, 0, 4, 3, 1] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_192 : Block 8 9432 [] 5017662176036017320 192 193 :=
  singleCase 8 5017662176036017320 192 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 192) [0, 7, 2] [7, 3, 2, 4, 5, 0, 8, 1, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_193 : Block 8 9432 [] 5017662176036017320 193 194 :=
  singleCase 8 5017662176036017320 193 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 193) [1, 0, 2, 4, 6, 8] [8, 4, 1, 5, 6, 0, 3, 2, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_194 : Block 8 9432 [] 5017662176036017320 194 195 :=
  singleCase 8 5017662176036017320 194 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 194) [1, 2, 0, 3, 5, 7] [7, 5, 2, 4, 3, 0, 6, 1, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_195 : Block 8 9432 [] 5017662176036017320 195 196 :=
  singleCase 8 5017662176036017320 195 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 195) [0, 7, 0] [0, 2, 6, 3, 8, 7, 1, 4, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_196 : Block 8 9432 [] 5017662176036017320 196 197 :=
  singleCase 8 5017662176036017320 196 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 196) [1, 2, 4, 6, 8, 0] [1, 3, 4, 2, 5, 0, 8, 7, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_197 : Block 8 9432 [] 5017662176036017320 197 198 :=
  singleCase 8 5017662176036017320 197 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 197) [0, 2, 4, 6] [8, 0, 5, 2, 3, 4, 1, 6, 7] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_198 : Block 8 9432 [] 5017662176036017320 198 199 :=
  singleCase 8 5017662176036017320 198 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 198) [0, 2, 0] [0, 5, 3, 8, 2, 7, 6, 1, 4] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_199 : Block 8 9432 [] 5017662176036017320 199 200 :=
  singleCase 8 5017662176036017320 199 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 199) [1, 3, 5, 7, 0] [8, 1, 3, 6, 7, 0, 2, 5, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_200 : Block 8 9432 [] 5017662176036017320 200 201 :=
  singleCase 8 5017662176036017320 200 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 200) [1, 3, 5, 7, 0] [5, 4, 2, 1, 6, 0, 7, 8, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_201 : Block 8 9432 [] 5017662176036017320 201 202 :=
  singleCase 8 5017662176036017320 201 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 201) [0, 1, 0] [0, 4, 1, 3, 8, 6, 5, 2, 7] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_202 : Block 8 9432 [] 5017662176036017320 202 203 :=
  singleCase 8 5017662176036017320 202 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 202) [0] [3, 4, 2, 1, 8, 0, 7, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_203 : Block 8 9432 [] 5017662176036017320 203 204 :=
  singleCase 8 5017662176036017320 203 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 203) [1, 0, 6, 2, 8, 4] [3, 2, 1, 5, 6, 0, 8, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_204 : Block 8 9432 [] 5017662176036017320 204 205 :=
  singleCase 8 5017662176036017320 204 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 204) [0, 3, 0] [0, 4, 2, 1, 8, 3, 7, 6, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_205 : Block 8 9432 [] 5017662176036017320 205 206 :=
  singleCase 8 5017662176036017320 205 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 205) [1, 3, 5, 7, 0] [8, 7, 1, 2, 3, 0, 4, 5, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_206 : Block 8 9432 [] 5017662176036017320 206 207 :=
  singleCase 8 5017662176036017320 206 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 206) [2, 4, 6, 8, 0] [3, 4, 2, 1, 8, 0, 7, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_207 : Block 8 9432 [] 5017662176036017320 207 208 :=
  singleCase 8 5017662176036017320 207 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 207) [0, 1, 8] [3, 2, 1, 5, 6, 0, 8, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_208 : Block 8 9432 [] 5017662176036017320 208 209 :=
  singleCase 8 5017662176036017320 208 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 208) [2, 4, 6, 8, 0] [4, 5, 1, 2, 3, 0, 8, 7, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_209 : Block 8 9432 [] 5017662176036017320 209 210 :=
  singleCase 8 5017662176036017320 209 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 209) [0] [6, 5, 1, 2, 7, 0, 8, 3, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_210 : Block 8 9432 [] 5017662176036017320 210 211 :=
  singleCase 8 5017662176036017320 210 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 210) [0, 2, 0] [0, 5, 2, 6, 7, 3, 4, 1, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_211 : Block 8 9432 [] 5017662176036017320 211 212 :=
  singleCase 8 5017662176036017320 211 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 211) [1, 0, 3, 2, 7, 5] [6, 1, 2, 4, 3, 0, 7, 5, 8] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_212 : Block 8 9432 [] 5017662176036017320 212 213 :=
  singleCase 8 5017662176036017320 212 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 212) [0] [2, 5, 3, 6, 7, 0, 8, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_213 : Block 8 9432 [] 5017662176036017320 213 214 :=
  singleCase 8 5017662176036017320 213 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 213) [1, 0, 2, 4, 6, 8] [8, 1, 4, 3, 6, 0, 5, 2, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_214 : Block 8 9432 [] 5017662176036017320 214 215 :=
  singleCase 8 5017662176036017320 214 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 214) [1, 3, 5, 7, 0] [2, 5, 3, 6, 7, 0, 8, 1, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_215 : Block 8 9432 [] 5017662176036017320 215 216 :=
  singleCase 8 5017662176036017320 215 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 215) [0, 3, 0] [0, 3, 2, 7, 4, 8, 5, 6, 1] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_216 : Block 8 9432 [] 5017662176036017320 216 217 :=
  singleCase 8 5017662176036017320 216 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 216) [0, 1, 3, 5, 7] [0, 4, 2, 7, 5, 6, 1, 8, 3] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nb9_6_217 : Block 8 9432 [] 5017662176036017320 217 218 :=
  singleCase 8 5017662176036017320 217 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 217) [1, 0, 3, 5, 6, 7] [1, 8, 2, 7, 5, 0, 6, 4, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_218 : Block 8 9432 [] 5017662176036017320 218 219 :=
  singleCase 8 5017662176036017320 218 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 218) [2, 0, 3, 4, 6, 8] [2, 7, 1, 8, 4, 0, 3, 5, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_219 : Block 8 9432 [] 5017662176036017320 219 220 :=
  singleCase 8 5017662176036017320 219 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 219) [0, 1, 6] [3, 2, 4, 5, 8, 0, 6, 1, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_220 : Block 8 9432 [] 5017662176036017320 220 221 :=
  singleCase 8 5017662176036017320 220 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 220) [1, 2, 5, 0, 3, 7] [3, 8, 5, 1, 6, 0, 2, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_221 : Block 8 9432 [] 5017662176036017320 221 222 :=
  singleCase 8 5017662176036017320 221 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 221) [0, 1, 0] [0, 1, 4, 3, 6, 8, 5, 2, 7] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_222 : Block 8 9432 [] 5017662176036017320 222 223 :=
  singleCase 8 5017662176036017320 222 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 222) [0, 2, 5] [3, 8, 5, 1, 6, 0, 2, 4, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_223 : Block 8 9432 [] 5017662176036017320 223 224 :=
  singleCase 8 5017662176036017320 223 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 223) [1, 2, 6, 4, 8, 0] [3, 2, 4, 5, 8, 0, 6, 1, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_224 : Block 8 9432 [] 5017662176036017320 224 225 :=
  singleCase 8 5017662176036017320 224 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 224) [1, 2, 3, 5, 7, 0] [2, 8, 3, 1, 4, 0, 7, 6, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_225 : Block 8 9432 [] 5017662176036017320 225 226 :=
  singleCase 8 5017662176036017320 225 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 225) [0, 1, 0] [0, 4, 6, 7, 1, 8, 3, 2, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_226 : Block 8 9432 [] 5017662176036017320 226 227 :=
  singleCase 8 5017662176036017320 226 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 226) [0, 1, 3, 5] [7, 0, 4, 1, 6, 5, 2, 3, 8] (unpack9 654677868466921084723714) (by decide +kernel)) Nv9_654677868466921084723714) (by decide))
theorem Nb9_6_227 : Block 8 9432 [] 5017662176036017320 227 228 :=
  singleCase 8 5017662176036017320 227 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 227) [2, 4, 6, 8, 0] [7, 2, 6, 3, 8, 0, 1, 4, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_228 : Block 8 9432 [] 5017662176036017320 228 229 :=
  singleCase 8 5017662176036017320 228 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 228) [0, 7, 0] [0, 6, 2, 1, 8, 7, 3, 4, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_229 : Block 8 9432 [] 5017662176036017320 229 230 :=
  singleCase 8 5017662176036017320 229 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 229) [1, 3, 5, 7, 0] [8, 3, 1, 2, 7, 0, 6, 5, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_230 : Block 8 9432 [] 5017662176036017320 230 231 :=
  singleCase 8 5017662176036017320 230 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 230) [2, 4, 6, 8, 0] [7, 6, 2, 1, 8, 0, 3, 4, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_231 : Block 8 9432 [] 5017662176036017320 231 232 :=
  singleCase 8 5017662176036017320 231 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 231) [0, 1, 8] [7, 2, 1, 5, 4, 0, 8, 6, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_232 : Block 8 9432 [] 5017662176036017320 232 233 :=
  singleCase 8 5017662176036017320 232 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 232) [0] [1, 4, 6, 3, 8, 0, 7, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_233 : Block 8 9432 [] 5017662176036017320 233 234 :=
  singleCase 8 5017662176036017320 233 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 233) [2, 4, 6, 8, 0] [1, 4, 6, 3, 8, 0, 7, 2, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_234 : Block 8 9432 [] 5017662176036017320 234 235 :=
  singleCase 8 5017662176036017320 234 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 234) [1, 2, 0, 3, 5, 7] [7, 2, 3, 8, 5, 0, 4, 1, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_235 : Block 8 9432 [] 5017662176036017320 235 236 :=
  singleCase 8 5017662176036017320 235 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 235) [0, 6, 0] [0, 6, 1, 8, 5, 7, 4, 3, 2] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_236 : Block 8 9432 [] 5017662176036017320 236 237 :=
  singleCase 8 5017662176036017320 236 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 236) [1, 2, 4, 0, 6, 8] [8, 7, 4, 2, 5, 0, 1, 3, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_237 : Block 8 9432 [] 5017662176036017320 237 238 :=
  singleCase 8 5017662176036017320 237 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 237) [0, 1, 4] [8, 7, 4, 2, 5, 0, 1, 3, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_238 : Block 8 9432 [] 5017662176036017320 238 239 :=
  singleCase 8 5017662176036017320 238 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 238) [0, 2, 0] [0, 2, 3, 8, 5, 7, 4, 1, 6] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_239 : Block 8 9432 [] 5017662176036017320 239 240 :=
  singleCase 8 5017662176036017320 239 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 239) [1, 0, 3, 5, 7, 8] [5, 6, 2, 7, 4, 0, 8, 3, 1] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_240 : Block 8 9432 [] 5017662176036017320 240 241 :=
  singleCase 8 5017662176036017320 240 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 240) [0, 6, 0] [0, 5, 1, 2, 7, 6, 8, 3, 4] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_241 : Block 8 9432 [] 5017662176036017320 241 242 :=
  singleCase 8 5017662176036017320 241 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 241) [1, 3, 5, 7, 0] [6, 5, 1, 2, 7, 0, 8, 3, 4] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_242 : Block 8 9432 [] 5017662176036017320 242 243 :=
  singleCase 8 5017662176036017320 242 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 242) [2, 4, 6, 8, 0] [7, 8, 2, 1, 6, 0, 5, 4, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_243 : Block 8 9432 [] 5017662176036017320 243 244 :=
  singleCase 8 5017662176036017320 243 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 243) [0, 1, 6] [7, 2, 1, 3, 4, 0, 6, 8, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_244 : Block 8 9432 [] 5017662176036017320 244 245 :=
  singleCase 8 5017662176036017320 244 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 244) [1, 2, 3, 0, 5, 7] [7, 6, 3, 1, 4, 0, 2, 8, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_245 : Block 8 9432 [] 5017662176036017320 245 246 :=
  singleCase 8 5017662176036017320 245 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 245) [0, 1, 0] [0, 1, 6, 7, 4, 8, 5, 2, 3] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_246 : Block 8 9432 [] 5017662176036017320 246 247 :=
  singleCase 8 5017662176036017320 246 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 246) [0, 2, 3] [7, 6, 3, 1, 4, 0, 2, 8, 5] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_247 : Block 8 9432 [] 5017662176036017320 247 248 :=
  singleCase 8 5017662176036017320 247 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 247) [1, 2, 4, 6, 8, 0] [7, 2, 6, 5, 8, 0, 4, 1, 3] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_248 : Block 8 9432 [] 5017662176036017320 248 249 :=
  singleCase 8 5017662176036017320 248 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 248) [1, 2, 4, 0, 6, 8] [6, 7, 3, 8, 4, 0, 1, 5, 2] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_249 : Block 8 9432 [] 5017662176036017320 249 250 :=
  singleCase 8 5017662176036017320 249 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 249) [0, 1, 4] [6, 7, 3, 8, 4, 0, 1, 5, 2] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_250 : Block 8 9432 [] 5017662176036017320 250 251 :=
  singleCase 8 5017662176036017320 250 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 250) [0, 2, 0] [0, 2, 5, 6, 3, 7, 4, 1, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_6_251 : Block 8 9432 [] 5017662176036017320 251 252 :=
  singleCase 8 5017662176036017320 251 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 251) [1, 0, 3, 5, 6, 7] [3, 8, 2, 7, 4, 0, 6, 5, 1] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_252 : Block 8 9432 [] 5017662176036017320 252 253 :=
  singleCase 8 5017662176036017320 252 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 252) [0, 3, 2] [1, 6, 4, 5, 8, 0, 2, 3, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_253 : Block 8 9432 [] 5017662176036017320 253 254 :=
  singleCase 8 5017662176036017320 253 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 253) [1, 0, 2, 4, 6, 8] [2, 7, 3, 8, 5, 0, 1, 4, 6] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_254 : Block 8 9432 [] 5017662176036017320 254 255 :=
  singleCase 8 5017662176036017320 254 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 254) [1, 2, 0, 3, 5, 7] [1, 6, 4, 5, 8, 0, 2, 3, 7] (unpack9 635825296094284852689430) (by decide +kernel)) Nv9_635825296094284852689430) (by decide))
theorem Nb9_6_255 : Block 8 9432 [] 5017662176036017320 255 256 :=
  singleCase 8 5017662176036017320 255 (low 9432 [] (Maps.value (certify 9 (extend (unpack 5017662176036017320) 255) [0, 1, 3, 5, 7] [0, 1, 4, 3, 6, 8, 5, 2, 7] (unpack9 635825296129469224778294) (by decide +kernel)) Nv9_635825296129469224778294) (by decide))
theorem Nrow9_6 : Block 8 9432 [] 5017662176036017320 0 256 :=
  (merge (merge (merge (merge (merge (merge (merge (merge Nb9_6_0 Nb9_6_1) (merge Nb9_6_2 Nb9_6_3)) (merge (merge Nb9_6_4 Nb9_6_5) (merge Nb9_6_6 Nb9_6_7))) (merge (merge (merge Nb9_6_8 Nb9_6_9) (merge Nb9_6_10 Nb9_6_11)) (merge (merge Nb9_6_12 Nb9_6_13) (merge Nb9_6_14 Nb9_6_15)))) (merge (merge (merge (merge Nb9_6_16 Nb9_6_17) (merge Nb9_6_18 Nb9_6_19)) (merge (merge Nb9_6_20 Nb9_6_21) (merge Nb9_6_22 Nb9_6_23))) (merge (merge (merge Nb9_6_24 Nb9_6_25) (merge Nb9_6_26 Nb9_6_27)) (merge (merge Nb9_6_28 Nb9_6_29) (merge Nb9_6_30 Nb9_6_31))))) (merge (merge (merge (merge (merge Nb9_6_32 Nb9_6_33) (merge Nb9_6_34 Nb9_6_35)) (merge (merge Nb9_6_36 Nb9_6_37) (merge Nb9_6_38 Nb9_6_39))) (merge (merge (merge Nb9_6_40 Nb9_6_41) (merge Nb9_6_42 Nb9_6_43)) (merge (merge Nb9_6_44 Nb9_6_45) (merge Nb9_6_46 Nb9_6_47)))) (merge (merge (merge (merge Nb9_6_48 Nb9_6_49) (merge Nb9_6_50 Nb9_6_51)) (merge (merge Nb9_6_52 Nb9_6_53) (merge Nb9_6_54 Nb9_6_55))) (merge (merge (merge Nb9_6_56 Nb9_6_57) (merge Nb9_6_58 Nb9_6_59)) (merge (merge Nb9_6_60 Nb9_6_61) (merge Nb9_6_62 Nb9_6_63)))))) (merge (merge (merge (merge (merge (merge Nb9_6_64 Nb9_6_65) (merge Nb9_6_66 Nb9_6_67)) (merge (merge Nb9_6_68 Nb9_6_69) (merge Nb9_6_70 Nb9_6_71))) (merge (merge (merge Nb9_6_72 Nb9_6_73) (merge Nb9_6_74 Nb9_6_75)) (merge (merge Nb9_6_76 Nb9_6_77) (merge Nb9_6_78 Nb9_6_79)))) (merge (merge (merge (merge Nb9_6_80 Nb9_6_81) (merge Nb9_6_82 Nb9_6_83)) (merge (merge Nb9_6_84 Nb9_6_85) (merge Nb9_6_86 Nb9_6_87))) (merge (merge (merge Nb9_6_88 Nb9_6_89) (merge Nb9_6_90 Nb9_6_91)) (merge (merge Nb9_6_92 Nb9_6_93) (merge Nb9_6_94 Nb9_6_95))))) (merge (merge (merge (merge (merge Nb9_6_96 Nb9_6_97) (merge Nb9_6_98 Nb9_6_99)) (merge (merge Nb9_6_100 Nb9_6_101) (merge Nb9_6_102 Nb9_6_103))) (merge (merge (merge Nb9_6_104 Nb9_6_105) (merge Nb9_6_106 Nb9_6_107)) (merge (merge Nb9_6_108 Nb9_6_109) (merge Nb9_6_110 Nb9_6_111)))) (merge (merge (merge (merge Nb9_6_112 Nb9_6_113) (merge Nb9_6_114 Nb9_6_115)) (merge (merge Nb9_6_116 Nb9_6_117) (merge Nb9_6_118 Nb9_6_119))) (merge (merge (merge Nb9_6_120 Nb9_6_121) (merge Nb9_6_122 Nb9_6_123)) (merge (merge Nb9_6_124 Nb9_6_125) (merge Nb9_6_126 Nb9_6_127))))))) (merge (merge (merge (merge (merge (merge (merge Nb9_6_128 Nb9_6_129) (merge Nb9_6_130 Nb9_6_131)) (merge (merge Nb9_6_132 Nb9_6_133) (merge Nb9_6_134 Nb9_6_135))) (merge (merge (merge Nb9_6_136 Nb9_6_137) (merge Nb9_6_138 Nb9_6_139)) (merge (merge Nb9_6_140 Nb9_6_141) (merge Nb9_6_142 Nb9_6_143)))) (merge (merge (merge (merge Nb9_6_144 Nb9_6_145) (merge Nb9_6_146 Nb9_6_147)) (merge (merge Nb9_6_148 Nb9_6_149) (merge Nb9_6_150 Nb9_6_151))) (merge (merge (merge Nb9_6_152 Nb9_6_153) (merge Nb9_6_154 Nb9_6_155)) (merge (merge Nb9_6_156 Nb9_6_157) (merge Nb9_6_158 Nb9_6_159))))) (merge (merge (merge (merge (merge Nb9_6_160 Nb9_6_161) (merge Nb9_6_162 Nb9_6_163)) (merge (merge Nb9_6_164 Nb9_6_165) (merge Nb9_6_166 Nb9_6_167))) (merge (merge (merge Nb9_6_168 Nb9_6_169) (merge Nb9_6_170 Nb9_6_171)) (merge (merge Nb9_6_172 Nb9_6_173) (merge Nb9_6_174 Nb9_6_175)))) (merge (merge (merge (merge Nb9_6_176 Nb9_6_177) (merge Nb9_6_178 Nb9_6_179)) (merge (merge Nb9_6_180 Nb9_6_181) (merge Nb9_6_182 Nb9_6_183))) (merge (merge (merge Nb9_6_184 Nb9_6_185) (merge Nb9_6_186 Nb9_6_187)) (merge (merge Nb9_6_188 Nb9_6_189) (merge Nb9_6_190 Nb9_6_191)))))) (merge (merge (merge (merge (merge (merge Nb9_6_192 Nb9_6_193) (merge Nb9_6_194 Nb9_6_195)) (merge (merge Nb9_6_196 Nb9_6_197) (merge Nb9_6_198 Nb9_6_199))) (merge (merge (merge Nb9_6_200 Nb9_6_201) (merge Nb9_6_202 Nb9_6_203)) (merge (merge Nb9_6_204 Nb9_6_205) (merge Nb9_6_206 Nb9_6_207)))) (merge (merge (merge (merge Nb9_6_208 Nb9_6_209) (merge Nb9_6_210 Nb9_6_211)) (merge (merge Nb9_6_212 Nb9_6_213) (merge Nb9_6_214 Nb9_6_215))) (merge (merge (merge Nb9_6_216 Nb9_6_217) (merge Nb9_6_218 Nb9_6_219)) (merge (merge Nb9_6_220 Nb9_6_221) (merge Nb9_6_222 Nb9_6_223))))) (merge (merge (merge (merge (merge Nb9_6_224 Nb9_6_225) (merge Nb9_6_226 Nb9_6_227)) (merge (merge Nb9_6_228 Nb9_6_229) (merge Nb9_6_230 Nb9_6_231))) (merge (merge (merge Nb9_6_232 Nb9_6_233) (merge Nb9_6_234 Nb9_6_235)) (merge (merge Nb9_6_236 Nb9_6_237) (merge Nb9_6_238 Nb9_6_239)))) (merge (merge (merge (merge Nb9_6_240 Nb9_6_241) (merge Nb9_6_242 Nb9_6_243)) (merge (merge Nb9_6_244 Nb9_6_245) (merge Nb9_6_246 Nb9_6_247))) (merge (merge (merge Nb9_6_248 Nb9_6_249) (merge Nb9_6_250 Nb9_6_251)) (merge (merge Nb9_6_252 Nb9_6_253) (merge Nb9_6_254 Nb9_6_255))))))))
end NineCeiling
