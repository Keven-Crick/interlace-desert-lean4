module
public import NineCeiling.Nine.Values
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 3 from order 8.
theorem Nb9_3_0 : Block 8 9432 [] 4874109933631146422 0 1 :=
  singleCase 8 4874109933631146422 0 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 0) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953341197244416) (by decide +kernel)) Nv9_635825295953341197244416) (by decide))
theorem Nb9_3_1 : Block 8 9432 [] 4874109933631146422 1 2 :=
  singleCase 8 4874109933631146422 1 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 1) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_2 : Block 8 9432 [] 4874109933631146422 2 3 :=
  singleCase 8 4874109933631146422 2 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 2) [6, 1, 8] [0, 2, 1, 6, 8, 3, 4, 5, 7] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_3 : Block 8 9432 [] 4874109933631146422 3 4 :=
  singleCase 8 4874109933631146422 3 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 3) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_4 : Block 8 9432 [] 4874109933631146422 4 5 :=
  singleCase 8 4874109933631146422 4 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 4) [1, 2, 4, 8, 7] [0, 3, 2, 1, 4, 6, 8, 7, 5] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_5 : Block 8 9432 [] 4874109933631146422 5 6 :=
  singleCase 8 4874109933631146422 5 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 5) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_6 : Block 8 9432 [] 4874109933631146422 6 7 :=
  singleCase 8 4874109933631146422 6 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 6) [6, 1, 8] [0, 2, 3, 6, 8, 1, 7, 5, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_7 : Block 8 9432 [] 4874109933631146422 7 8 :=
  singleCase 8 4874109933631146422 7 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 7) [0, 3, 2, 6] [3, 2, 7, 0, 4, 5, 6, 1, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_8 : Block 8 9432 [] 4874109933631146422 8 9 :=
  singleCase 8 4874109933631146422 8 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 8) [2, 5] [0, 4, 2, 3, 1, 5, 6, 7, 8] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_9 : Block 8 9432 [] 4874109933631146422 9 10 :=
  singleCase 8 4874109933631146422 9 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 9) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_10 : Block 8 9432 [] 4874109933631146422 10 11 :=
  singleCase 8 4874109933631146422 10 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 10) [3, 7, 3] [0, 4, 2, 7, 1, 5, 6, 3, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_11 : Block 8 9432 [] 4874109933631146422 11 12 :=
  singleCase 8 4874109933631146422 11 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 11) [2, 1, 4, 5, 7] [0, 8, 1, 2, 5, 3, 7, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_12 : Block 8 9432 [] 4874109933631146422 12 13 :=
  singleCase 8 4874109933631146422 12 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 12) [2, 5] [0, 4, 2, 3, 1, 5, 6, 7, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_13 : Block 8 9432 [] 4874109933631146422 13 14 :=
  singleCase 8 4874109933631146422 13 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 13) [2, 3, 6, 8] [0, 7, 2, 3, 1, 6, 5, 4, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_14 : Block 8 9432 [] 4874109933631146422 14 15 :=
  singleCase 8 4874109933631146422 14 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 14) [7, 8, 3] [0, 8, 3, 6, 2, 7, 1, 5, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_15 : Block 8 9432 [] 4874109933631146422 15 16 :=
  singleCase 8 4874109933631146422 15 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 15) [1, 0, 2, 5, 7] [5, 1, 6, 0, 2, 3, 7, 8, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_16 : Block 8 9432 [] 4874109933631146422 16 17 :=
  singleCase 8 4874109933631146422 16 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 16) [6, 7, 6] [0, 5, 1, 8, 2, 4, 3, 6, 7] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_17 : Block 8 9432 [] 4874109933631146422 17 18 :=
  singleCase 8 4874109933631146422 17 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 17) [] [0, 1, 5, 3, 4, 2, 8, 7, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_18 : Block 8 9432 [] 4874109933631146422 18 19 :=
  singleCase 8 4874109933631146422 18 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 18) [6, 1, 8] [0, 2, 4, 6, 5, 7, 1, 8, 3] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_19 : Block 8 9432 [] 4874109933631146422 19 20 :=
  singleCase 8 4874109933631146422 19 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 19) [1, 2, 4, 5, 8, 7] [0, 7, 2, 1, 4, 6, 8, 3, 5] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_20 : Block 8 9432 [] 4874109933631146422 20 21 :=
  singleCase 8 4874109933631146422 20 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 20) [6, 7, 6] [0, 5, 3, 8, 6, 7, 1, 2, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_21 : Block 8 9432 [] 4874109933631146422 21 22 :=
  singleCase 8 4874109933631146422 21 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 21) [0, 3, 5, 8] [3, 5, 7, 0, 4, 2, 8, 1, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_22 : Block 8 9432 [] 4874109933631146422 22 23 :=
  singleCase 8 4874109933631146422 22 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 22) [0, 2, 1, 6, 0] [4, 0, 2, 7, 3, 8, 6, 1, 5] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_23 : Block 8 9432 [] 4874109933631146422 23 24 :=
  singleCase 8 4874109933631146422 23 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 23) [2, 4, 8, 7, 6] [0, 4, 2, 1, 3, 8, 6, 7, 5] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_24 : Block 8 9432 [] 4874109933631146422 24 25 :=
  singleCase 8 4874109933631146422 24 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 24) [3, 7, 3] [0, 4, 5, 7, 1, 2, 8, 3, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_25 : Block 8 9432 [] 4874109933631146422 25 26 :=
  singleCase 8 4874109933631146422 25 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 25) [4, 2, 1, 5, 7] [0, 6, 1, 5, 2, 3, 7, 8, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_26 : Block 8 9432 [] 4874109933631146422 26 27 :=
  singleCase 8 4874109933631146422 26 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 26) [1, 4, 2, 5, 7] [0, 4, 2, 3, 1, 5, 8, 7, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_27 : Block 8 9432 [] 4874109933631146422 27 28 :=
  singleCase 8 4874109933631146422 27 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 27) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_3_28 : Block 8 9432 [] 4874109933631146422 28 29 :=
  singleCase 8 4874109933631146422 28 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 28) [7, 6, 3] [0, 6, 3, 8, 5, 7, 1, 2, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_29 : Block 8 9432 [] 4874109933631146422 29 30 :=
  singleCase 8 4874109933631146422 29 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 29) [1, 0, 5, 2, 7] [2, 1, 8, 0, 5, 3, 7, 6, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_30 : Block 8 9432 [] 4874109933631146422 30 31 :=
  singleCase 8 4874109933631146422 30 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 30) [0, 1, 3, 7] [4, 0, 2, 7, 1, 5, 8, 3, 6] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_31 : Block 8 9432 [] 4874109933631146422 31 32 :=
  singleCase 8 4874109933631146422 31 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 31) [2, 6, 8, 4, 3] [0, 1, 2, 4, 7, 6, 5, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_32 : Block 8 9432 [] 4874109933631146422 32 33 :=
  singleCase 8 4874109933631146422 32 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 32) [2, 1, 5] [0, 6, 1, 2, 5, 3, 7, 8, 4] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_33 : Block 8 9432 [] 4874109933631146422 33 34 :=
  singleCase 8 4874109933631146422 33 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 33) [] [0, 1, 6, 3, 7, 8, 2, 4, 5] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_34 : Block 8 9432 [] 4874109933631146422 34 35 :=
  singleCase 8 4874109933631146422 34 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 34) [4, 5, 4] [0, 6, 1, 2, 8, 7, 3, 5, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_35 : Block 8 9432 [] 4874109933631146422 35 36 :=
  singleCase 8 4874109933631146422 35 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 35) [0, 1, 2, 6, 7, 4] [4, 2, 3, 0, 7, 6, 8, 1, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_36 : Block 8 9432 [] 4874109933631146422 36 37 :=
  singleCase 8 4874109933631146422 36 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 36) [2, 1, 5] [0, 6, 3, 2, 5, 1, 4, 8, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_37 : Block 8 9432 [] 4874109933631146422 37 38 :=
  singleCase 8 4874109933631146422 37 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 37) [0, 2, 3, 6] [3, 6, 4, 0, 7, 8, 2, 1, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_38 : Block 8 9432 [] 4874109933631146422 38 39 :=
  singleCase 8 4874109933631146422 38 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 38) [0, 1, 5, 2] [5, 4, 8, 0, 2, 3, 7, 6, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_39 : Block 8 9432 [] 4874109933631146422 39 40 :=
  singleCase 8 4874109933631146422 39 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 39) [1, 4, 2, 5, 7] [0, 4, 5, 3, 1, 2, 6, 7, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_40 : Block 8 9432 [] 4874109933631146422 40 41 :=
  singleCase 8 4874109933631146422 40 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 40) [2, 5] [0, 4, 6, 3, 7, 8, 2, 1, 5] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_41 : Block 8 9432 [] 4874109933631146422 41 42 :=
  singleCase 8 4874109933631146422 41 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 41) [4, 0, 3] [5, 0, 1, 2, 8, 7, 3, 6, 4] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_42 : Block 8 9432 [] 4874109933631146422 42 43 :=
  singleCase 8 4874109933631146422 42 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 42) [0, 2, 1, 5, 4] [2, 1, 6, 0, 8, 7, 3, 5, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_43 : Block 8 9432 [] 4874109933631146422 43 44 :=
  singleCase 8 4874109933631146422 43 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 43) [4, 5, 3] [0, 5, 1, 2, 8, 7, 3, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_44 : Block 8 9432 [] 4874109933631146422 44 45 :=
  singleCase 8 4874109933631146422 44 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 44) [0, 3, 5, 6] [3, 6, 1, 0, 7, 8, 2, 4, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_45 : Block 8 9432 [] 4874109933631146422 45 46 :=
  singleCase 8 4874109933631146422 45 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 45) [8, 1, 2, 5] [0, 5, 3, 8, 6, 1, 4, 2, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_46 : Block 8 9432 [] 4874109933631146422 46 47 :=
  singleCase 8 4874109933631146422 46 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 46) [1, 2, 0, 5] [8, 7, 6, 0, 5, 1, 4, 2, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_47 : Block 8 9432 [] 4874109933631146422 47 48 :=
  singleCase 8 4874109933631146422 47 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 47) [5, 8, 7, 2] [0, 2, 7, 6, 8, 3, 1, 5, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_48 : Block 8 9432 [] 4874109933631146422 48 49 :=
  singleCase 8 4874109933631146422 48 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 48) [1, 2, 4, 7] [0, 6, 1, 5, 8, 7, 3, 2, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_49 : Block 8 9432 [] 4874109933631146422 49 50 :=
  singleCase 8 4874109933631146422 49 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 49) [2, 5] [0, 4, 5, 3, 1, 2, 8, 7, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_50 : Block 8 9432 [] 4874109933631146422 50 51 :=
  singleCase 8 4874109933631146422 50 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 50) [1, 8, 3, 6] [0, 8, 1, 6, 2, 3, 4, 5, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_51 : Block 8 9432 [] 4874109933631146422 51 52 :=
  singleCase 8 4874109933631146422 51 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 51) [2, 0, 1, 4, 8, 7] [4, 2, 3, 0, 1, 6, 8, 7, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_52 : Block 8 9432 [] 4874109933631146422 52 53 :=
  singleCase 8 4874109933631146422 52 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 52) [0, 4, 2, 5, 7] [2, 4, 8, 0, 5, 3, 7, 6, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_53 : Block 8 9432 [] 4874109933631146422 53 54 :=
  singleCase 8 4874109933631146422 53 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 53) [0, 2, 3, 0, 8] [3, 5, 7, 0, 1, 2, 8, 4, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_54 : Block 8 9432 [] 4874109933631146422 54 55 :=
  singleCase 8 4874109933631146422 54 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 54) [4, 5, 4] [0, 6, 4, 2, 5, 3, 7, 8, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_55 : Block 8 9432 [] 4874109933631146422 55 56 :=
  singleCase 8 4874109933631146422 55 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 55) [1, 4, 7] [0, 1, 8, 3, 7, 6, 2, 4, 5] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_56 : Block 8 9432 [] 4874109933631146422 56 57 :=
  singleCase 8 4874109933631146422 56 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 56) [2, 6, 7, 5] [0, 5, 1, 8, 2, 4, 7, 6, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_57 : Block 8 9432 [] 4874109933631146422 57 58 :=
  singleCase 8 4874109933631146422 57 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 57) [2, 6, 7, 0] [5, 0, 1, 8, 2, 4, 7, 6, 3] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_58 : Block 8 9432 [] 4874109933631146422 58 59 :=
  singleCase 8 4874109933631146422 58 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 58) [2, 0, 4, 1, 6, 7] [1, 5, 3, 0, 4, 8, 6, 7, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_59 : Block 8 9432 [] 4874109933631146422 59 60 :=
  singleCase 8 4874109933631146422 59 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 59) [1, 6, 3, 5, 8] [0, 2, 1, 5, 8, 3, 4, 6, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_60 : Block 8 9432 [] 4874109933631146422 60 61 :=
  singleCase 8 4874109933631146422 60 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 60) [2, 3, 6, 7, 5] [0, 6, 3, 8, 5, 7, 4, 2, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_61 : Block 8 9432 [] 4874109933631146422 61 62 :=
  singleCase 8 4874109933631146422 61 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 61) [2, 6, 7, 5] [0, 5, 3, 8, 6, 7, 4, 2, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_62 : Block 8 9432 [] 4874109933631146422 62 63 :=
  singleCase 8 4874109933631146422 62 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 62) [1, 2, 3, 5] [0, 2, 1, 5, 8, 3, 7, 6, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_63 : Block 8 9432 [] 4874109933631146422 63 64 :=
  singleCase 8 4874109933631146422 63 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 63) [6, 1, 2, 5] [0, 2, 1, 6, 8, 3, 7, 5, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_64 : Block 8 9432 [] 4874109933631146422 64 65 :=
  singleCase 8 4874109933631146422 64 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 64) [6, 8] [0, 7, 2, 3, 4, 5, 6, 1, 8] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_65 : Block 8 9432 [] 4874109933631146422 65 66 :=
  singleCase 8 4874109933631146422 65 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 65) [] [0, 1, 6, 3, 7, 8, 2, 4, 5] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_66 : Block 8 9432 [] 4874109933631146422 66 67 :=
  singleCase 8 4874109933631146422 66 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 66) [6, 8] [0, 7, 2, 3, 4, 5, 6, 1, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_67 : Block 8 9432 [] 4874109933631146422 67 68 :=
  singleCase 8 4874109933631146422 67 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 67) [7, 0, 3] [8, 0, 1, 6, 5, 4, 3, 2, 7] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_68 : Block 8 9432 [] 4874109933631146422 68 69 :=
  singleCase 8 4874109933631146422 68 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 68) [6, 8] [0, 7, 2, 3, 4, 5, 6, 1, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_69 : Block 8 9432 [] 4874109933631146422 69 70 :=
  singleCase 8 4874109933631146422 69 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 69) [2, 3, 6, 5] [0, 4, 2, 3, 1, 6, 5, 7, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_70 : Block 8 9432 [] 4874109933631146422 70 71 :=
  singleCase 8 4874109933631146422 70 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 70) [0, 3, 5, 8] [4, 5, 1, 0, 3, 2, 8, 7, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_71 : Block 8 9432 [] 4874109933631146422 71 72 :=
  singleCase 8 4874109933631146422 71 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 71) [5, 1, 6, 8] [0, 8, 3, 5, 2, 1, 7, 6, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_72 : Block 8 9432 [] 4874109933631146422 72 73 :=
  singleCase 8 4874109933631146422 72 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 72) [2, 5] [0, 4, 6, 3, 7, 8, 2, 1, 5] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_73 : Block 8 9432 [] 4874109933631146422 73 74 :=
  singleCase 8 4874109933631146422 73 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 73) [0, 1, 0] [3, 0, 2, 1, 7, 5, 6, 4, 8] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_74 : Block 8 9432 [] 4874109933631146422 74 75 :=
  singleCase 8 4874109933631146422 74 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 74) [4, 2, 1, 7, 8, 5] [0, 2, 1, 8, 6, 3, 7, 5, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_75 : Block 8 9432 [] 4874109933631146422 75 76 :=
  singleCase 8 4874109933631146422 75 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 75) [1, 3, 1] [0, 3, 2, 1, 7, 5, 6, 4, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_76 : Block 8 9432 [] 4874109933631146422 76 77 :=
  singleCase 8 4874109933631146422 76 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 76) [2, 3, 8, 2] [0, 1, 2, 3, 7, 6, 5, 4, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_77 : Block 8 9432 [] 4874109933631146422 77 78 :=
  singleCase 8 4874109933631146422 77 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 77) [0, 1, 4, 7] [3, 0, 2, 1, 7, 5, 8, 4, 6] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_78 : Block 8 9432 [] 4874109933631146422 78 79 :=
  singleCase 8 4874109933631146422 78 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 78) [2, 0, 3] [3, 8, 1, 0, 4, 5, 6, 7, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_79 : Block 8 9432 [] 4874109933631146422 79 80 :=
  singleCase 8 4874109933631146422 79 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 79) [1, 4, 6, 3] [0, 6, 4, 8, 5, 1, 7, 2, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_80 : Block 8 9432 [] 4874109933631146422 80 81 :=
  singleCase 8 4874109933631146422 80 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 80) [6, 8] [0, 7, 5, 3, 4, 2, 8, 1, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_81 : Block 8 9432 [] 4874109933631146422 81 82 :=
  singleCase 8 4874109933631146422 81 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 81) [7, 0, 3] [6, 0, 1, 8, 2, 4, 3, 5, 7] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_82 : Block 8 9432 [] 4874109933631146422 82 83 :=
  singleCase 8 4874109933631146422 82 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 82) [2, 1, 4, 7, 3, 5] [0, 7, 2, 1, 3, 5, 8, 4, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_83 : Block 8 9432 [] 4874109933631146422 83 84 :=
  singleCase 8 4874109933631146422 83 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 83) [1, 4, 7] [0, 1, 6, 3, 7, 8, 5, 4, 2] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_84 : Block 8 9432 [] 4874109933631146422 84 85 :=
  singleCase 8 4874109933631146422 84 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 84) [0, 2, 3, 6] [4, 2, 1, 0, 3, 5, 6, 7, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_85 : Block 8 9432 [] 4874109933631146422 85 86 :=
  singleCase 8 4874109933631146422 85 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 85) [2, 1, 6, 8] [0, 6, 3, 2, 5, 1, 7, 8, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_86 : Block 8 9432 [] 4874109933631146422 86 87 :=
  singleCase 8 4874109933631146422 86 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 86) [3, 4, 3] [0, 7, 2, 4, 3, 5, 6, 1, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_87 : Block 8 9432 [] 4874109933631146422 87 88 :=
  singleCase 8 4874109933631146422 87 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 87) [2, 6, 5, 4, 3] [0, 3, 2, 4, 7, 6, 5, 1, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_88 : Block 8 9432 [] 4874109933631146422 88 89 :=
  singleCase 8 4874109933631146422 88 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 88) [4, 2, 1, 7, 6, 5] [0, 5, 1, 6, 8, 3, 7, 2, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_89 : Block 8 9432 [] 4874109933631146422 89 90 :=
  singleCase 8 4874109933631146422 89 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 89) [1, 3, 1] [0, 3, 5, 1, 7, 2, 8, 4, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_90 : Block 8 9432 [] 4874109933631146422 90 91 :=
  singleCase 8 4874109933631146422 90 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 90) [6, 8] [0, 7, 2, 3, 4, 5, 6, 1, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_3_91 : Block 8 9432 [] 4874109933631146422 91 92 :=
  singleCase 8 4874109933631146422 91 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 91) [1, 7, 3, 2, 4, 5] [0, 3, 2, 4, 7, 5, 8, 1, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_92 : Block 8 9432 [] 4874109933631146422 92 93 :=
  singleCase 8 4874109933631146422 92 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 92) [5, 0, 3] [3, 6, 1, 0, 4, 2, 8, 7, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_93 : Block 8 9432 [] 4874109933631146422 93 94 :=
  singleCase 8 4874109933631146422 93 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 93) [1, 4, 8, 3] [0, 8, 4, 6, 2, 1, 7, 5, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_94 : Block 8 9432 [] 4874109933631146422 94 95 :=
  singleCase 8 4874109933631146422 94 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 94) [4, 2, 8, 3] [0, 7, 2, 4, 1, 6, 5, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_95 : Block 8 9432 [] 4874109933631146422 95 96 :=
  singleCase 8 4874109933631146422 95 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 95) [2, 4, 3, 5] [0, 3, 2, 4, 7, 5, 6, 1, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_96 : Block 8 9432 [] 4874109933631146422 96 97 :=
  singleCase 8 4874109933631146422 96 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 96) [2, 1, 5] [0, 6, 7, 2, 8, 4, 1, 5, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_97 : Block 8 9432 [] 4874109933631146422 97 98 :=
  singleCase 8 4874109933631146422 97 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 97) [4, 6, 1, 7, 8] [0, 5, 1, 6, 8, 3, 4, 2, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_98 : Block 8 9432 [] 4874109933631146422 98 99 :=
  singleCase 8 4874109933631146422 98 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 98) [0, 2, 1, 4, 5] [8, 1, 5, 0, 2, 7, 3, 6, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_99 : Block 8 9432 [] 4874109933631146422 99 100 :=
  singleCase 8 4874109933631146422 99 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 99) [7, 8, 3] [0, 8, 1, 6, 5, 4, 3, 2, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_100 : Block 8 9432 [] 4874109933631146422 100 101 :=
  singleCase 8 4874109933631146422 100 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 100) [4, 5, 3] [0, 5, 3, 2, 6, 4, 1, 8, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_101 : Block 8 9432 [] 4874109933631146422 101 102 :=
  singleCase 8 4874109933631146422 101 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 101) [1, 0, 4, 6, 8] [8, 1, 2, 0, 6, 3, 4, 5, 7] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_102 : Block 8 9432 [] 4874109933631146422 102 103 :=
  singleCase 8 4874109933631146422 102 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 102) [1, 2, 0, 5] [2, 7, 5, 0, 6, 1, 4, 8, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_103 : Block 8 9432 [] 4874109933631146422 103 104 :=
  singleCase 8 4874109933631146422 103 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 103) [5, 4, 6, 8] [0, 6, 4, 2, 5, 3, 1, 8, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_104 : Block 8 9432 [] 4874109933631146422 104 105 :=
  singleCase 8 4874109933631146422 104 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 104) [4, 7, 6, 1, 5, 8] [0, 6, 1, 5, 2, 3, 4, 8, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_105 : Block 8 9432 [] 4874109933631146422 105 106 :=
  singleCase 8 4874109933631146422 105 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 105) [1, 3, 1] [0, 3, 6, 1, 4, 8, 2, 7, 5] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_106 : Block 8 9432 [] 4874109933631146422 106 107 :=
  singleCase 8 4874109933631146422 106 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 106) [2, 4, 5, 8, 2] [0, 5, 1, 8, 2, 7, 3, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_107 : Block 8 9432 [] 4874109933631146422 107 108 :=
  singleCase 8 4874109933631146422 107 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 107) [0, 1, 2, 6, 4, 7] [7, 2, 1, 0, 4, 6, 8, 3, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_108 : Block 8 9432 [] 4874109933631146422 108 109 :=
  singleCase 8 4874109933631146422 108 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 108) [6, 0, 3] [3, 5, 1, 0, 7, 8, 2, 4, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_109 : Block 8 9432 [] 4874109933631146422 109 110 :=
  singleCase 8 4874109933631146422 109 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 109) [1, 2, 7, 3] [0, 2, 7, 5, 8, 1, 4, 6, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_110 : Block 8 9432 [] 4874109933631146422 110 111 :=
  singleCase 8 4874109933631146422 110 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 110) [0, 3, 2] [4, 6, 3, 0, 7, 2, 8, 1, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_111 : Block 8 9432 [] 4874109933631146422 111 112 :=
  singleCase 8 4874109933631146422 111 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 111) [1, 3, 2, 6, 4, 5] [0, 6, 4, 8, 5, 1, 3, 2, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_112 : Block 8 9432 [] 4874109933631146422 112 113 :=
  singleCase 8 4874109933631146422 112 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 112) [2, 4, 3, 5] [0, 3, 5, 4, 7, 2, 8, 1, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_113 : Block 8 9432 [] 4874109933631146422 113 114 :=
  singleCase 8 4874109933631146422 113 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 113) [5, 4, 0, 8] [6, 0, 1, 2, 8, 7, 4, 5, 3] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_114 : Block 8 9432 [] 4874109933631146422 114 115 :=
  singleCase 8 4874109933631146422 114 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 114) [1, 4, 6, 0, 8] [5, 4, 2, 0, 6, 7, 1, 8, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_115 : Block 8 9432 [] 4874109933631146422 115 116 :=
  singleCase 8 4874109933631146422 115 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 115) [6, 1, 8] [0, 2, 1, 6, 8, 3, 4, 5, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_116 : Block 8 9432 [] 4874109933631146422 116 117 :=
  singleCase 8 4874109933631146422 116 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 116) [3, 5, 4, 6, 8] [0, 5, 3, 2, 6, 4, 7, 8, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_117 : Block 8 9432 [] 4874109933631146422 117 118 :=
  singleCase 8 4874109933631146422 117 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 117) [5, 4, 6, 8] [0, 6, 3, 2, 5, 4, 7, 8, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_118 : Block 8 9432 [] 4874109933631146422 118 119 :=
  singleCase 8 4874109933631146422 118 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 118) [0, 3, 2, 6] [4, 6, 3, 0, 1, 8, 2, 7, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_119 : Block 8 9432 [] 4874109933631146422 119 120 :=
  singleCase 8 4874109933631146422 119 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 119) [7, 0, 6, 8] [8, 1, 5, 0, 6, 3, 4, 2, 7] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_120 : Block 8 9432 [] 4874109933631146422 120 121 :=
  singleCase 8 4874109933631146422 120 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 120) [1, 2, 4, 6, 5, 7] [0, 5, 1, 6, 2, 7, 3, 8, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_121 : Block 8 9432 [] 4874109933631146422 121 122 :=
  singleCase 8 4874109933631146422 121 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 121) [2, 1, 3, 5] [0, 7, 5, 1, 3, 2, 8, 4, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_122 : Block 8 9432 [] 4874109933631146422 122 123 :=
  singleCase 8 4874109933631146422 122 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 122) [5, 1, 6, 8] [0, 8, 1, 5, 2, 3, 4, 6, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_123 : Block 8 9432 [] 4874109933631146422 123 124 :=
  singleCase 8 4874109933631146422 123 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 123) [1, 0, 6, 8, 4] [6, 4, 8, 0, 5, 7, 1, 2, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_124 : Block 8 9432 [] 4874109933631146422 124 125 :=
  singleCase 8 4874109933631146422 124 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 124) [0, 2, 3] [3, 6, 4, 0, 1, 2, 8, 7, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_125 : Block 8 9432 [] 4874109933631146422 125 126 :=
  singleCase 8 4874109933631146422 125 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 125) [5, 0, 3, 6] [1, 2, 4, 0, 3, 5, 6, 7, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_126 : Block 8 9432 [] 4874109933631146422 126 127 :=
  singleCase 8 4874109933631146422 126 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 126) [6, 0, 3] [4, 5, 7, 0, 1, 8, 2, 3, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_127 : Block 8 9432 [] 4874109933631146422 127 128 :=
  singleCase 8 4874109933631146422 127 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 127) [0, 3, 5, 6] [4, 6, 7, 0, 1, 8, 2, 3, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_128 : Block 8 9432 [] 4874109933631146422 128 129 :=
  singleCase 8 4874109933631146422 128 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 128) [2, 4, 2] [0, 8, 1, 5, 6, 7, 3, 2, 4] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_129 : Block 8 9432 [] 4874109933631146422 129 130 :=
  singleCase 8 4874109933631146422 129 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 129) [] [0, 1, 8, 3, 7, 6, 5, 4, 2] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_130 : Block 8 9432 [] 4874109933631146422 130 131 :=
  singleCase 8 4874109933631146422 130 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 130) [1, 4, 6, 7] [0, 2, 1, 8, 5, 4, 3, 6, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_131 : Block 8 9432 [] 4874109933631146422 131 132 :=
  singleCase 8 4874109933631146422 131 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 131) [2, 5] [0, 4, 2, 3, 1, 5, 6, 7, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_132 : Block 8 9432 [] 4874109933631146422 132 133 :=
  singleCase 8 4874109933631146422 132 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 132) [2, 4, 2] [0, 8, 3, 5, 2, 4, 1, 6, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_133 : Block 8 9432 [] 4874109933631146422 133 134 :=
  singleCase 8 4874109933631146422 133 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 133) [0, 3, 5, 6] [7, 6, 4, 0, 3, 8, 2, 1, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_134 : Block 8 9432 [] 4874109933631146422 134 135 :=
  singleCase 8 4874109933631146422 134 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 134) [0, 4, 5, 2, 7] [5, 4, 6, 0, 2, 3, 7, 8, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_135 : Block 8 9432 [] 4874109933631146422 135 136 :=
  singleCase 8 4874109933631146422 135 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 135) [0, 3, 0, 5, 6] [3, 2, 7, 0, 1, 5, 6, 4, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_136 : Block 8 9432 [] 4874109933631146422 136 137 :=
  singleCase 8 4874109933631146422 136 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 136) [2, 5] [0, 4, 8, 3, 7, 6, 5, 1, 2] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_137 : Block 8 9432 [] 4874109933631146422 137 138 :=
  singleCase 8 4874109933631146422 137 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 137) [4, 0, 3] [2, 0, 1, 5, 6, 7, 3, 8, 4] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_138 : Block 8 9432 [] 4874109933631146422 138 139 :=
  singleCase 8 4874109933631146422 138 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 138) [5, 8, 7, 2] [0, 2, 1, 6, 5, 4, 7, 8, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_139 : Block 8 9432 [] 4874109933631146422 139 140 :=
  singleCase 8 4874109933631146422 139 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 139) [5, 8, 7, 0] [2, 0, 1, 6, 5, 4, 7, 8, 3] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_140 : Block 8 9432 [] 4874109933631146422 140 141 :=
  singleCase 8 4874109933631146422 140 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 140) [0, 2, 3, 6] [7, 6, 1, 0, 3, 8, 2, 4, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_141 : Block 8 9432 [] 4874109933631146422 141 142 :=
  singleCase 8 4874109933631146422 141 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 141) [6, 1, 2, 5] [0, 2, 3, 6, 8, 1, 4, 5, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_142 : Block 8 9432 [] 4874109933631146422 142 143 :=
  singleCase 8 4874109933631146422 142 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 142) [2, 5, 7, 8, 3] [0, 8, 3, 6, 2, 7, 4, 5, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_143 : Block 8 9432 [] 4874109933631146422 143 144 :=
  singleCase 8 4874109933631146422 143 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 143) [5, 8, 7, 2] [0, 2, 3, 6, 8, 7, 4, 5, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_144 : Block 8 9432 [] 4874109933631146422 144 145 :=
  singleCase 8 4874109933631146422 144 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 144) [2, 4, 2] [0, 8, 1, 5, 6, 7, 3, 2, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_145 : Block 8 9432 [] 4874109933631146422 145 146 :=
  singleCase 8 4874109933631146422 145 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 145) [0, 1, 5, 8, 7, 4] [4, 5, 3, 0, 7, 8, 6, 1, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_146 : Block 8 9432 [] 4874109933631146422 146 147 :=
  singleCase 8 4874109933631146422 146 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 146) [1, 6, 3, 8] [0, 6, 1, 8, 5, 3, 4, 2, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_147 : Block 8 9432 [] 4874109933631146422 147 148 :=
  singleCase 8 4874109933631146422 147 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 147) [3, 1, 0, 8, 6, 4] [2, 4, 6, 0, 8, 7, 1, 5, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_148 : Block 8 9432 [] 4874109933631146422 148 149 :=
  singleCase 8 4874109933631146422 148 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 148) [0, 1, 2, 5] [2, 4, 6, 0, 5, 3, 7, 8, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_149 : Block 8 9432 [] 4874109933631146422 149 150 :=
  singleCase 8 4874109933631146422 149 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 149) [1, 4, 2, 5, 7] [0, 4, 2, 3, 1, 5, 8, 7, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_150 : Block 8 9432 [] 4874109933631146422 150 151 :=
  singleCase 8 4874109933631146422 150 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 150) [2, 1, 5] [0, 6, 1, 2, 5, 3, 7, 8, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_151 : Block 8 9432 [] 4874109933631146422 151 152 :=
  singleCase 8 4874109933631146422 151 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 151) [1, 4, 7] [0, 1, 6, 3, 7, 8, 5, 4, 2] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_152 : Block 8 9432 [] 4874109933631146422 152 153 :=
  singleCase 8 4874109933631146422 152 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 152) [0, 5, 1, 2, 4] [5, 1, 8, 0, 6, 7, 3, 2, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_153 : Block 8 9432 [] 4874109933631146422 153 154 :=
  singleCase 8 4874109933631146422 153 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 153) [4, 2, 3] [0, 2, 1, 5, 6, 7, 3, 8, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_154 : Block 8 9432 [] 4874109933631146422 154 155 :=
  singleCase 8 4874109933631146422 154 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 154) [3, 1, 6, 4, 0, 8] [8, 4, 5, 0, 2, 7, 1, 6, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_155 : Block 8 9432 [] 4874109933631146422 155 156 :=
  singleCase 8 4874109933631146422 155 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 155) [1, 6, 2, 3, 8] [0, 5, 1, 2, 6, 3, 4, 8, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_156 : Block 8 9432 [] 4874109933631146422 156 157 :=
  singleCase 8 4874109933631146422 156 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 156) [1, 5, 0, 2] [6, 7, 8, 0, 2, 1, 4, 5, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_157 : Block 8 9432 [] 4874109933631146422 157 158 :=
  singleCase 8 4874109933631146422 157 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 157) [2, 6, 7, 5] [0, 5, 7, 8, 6, 3, 1, 2, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_158 : Block 8 9432 [] 4874109933631146422 158 159 :=
  singleCase 8 4874109933631146422 158 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 158) [1, 4, 3, 7] [0, 4, 8, 7, 3, 6, 2, 1, 5] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_159 : Block 8 9432 [] 4874109933631146422 159 160 :=
  singleCase 8 4874109933631146422 159 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 159) [8, 1, 2, 5] [0, 5, 1, 8, 6, 3, 7, 2, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_160 : Block 8 9432 [] 4874109933631146422 160 161 :=
  singleCase 8 4874109933631146422 160 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 160) [2, 1, 5] [0, 6, 4, 2, 8, 7, 3, 5, 1] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_161 : Block 8 9432 [] 4874109933631146422 161 162 :=
  singleCase 8 4874109933631146422 161 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 161) [1, 6, 7, 8, 5, 4] [0, 4, 2, 1, 7, 6, 8, 3, 5] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_162 : Block 8 9432 [] 4874109933631146422 162 163 :=
  singleCase 8 4874109933631146422 162 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 162) [1, 5, 2, 3] [0, 5, 1, 2, 6, 3, 7, 8, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_163 : Block 8 9432 [] 4874109933631146422 163 164 :=
  singleCase 8 4874109933631146422 163 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 163) [3, 1, 0, 2, 5, 4] [2, 4, 5, 0, 8, 7, 3, 6, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_164 : Block 8 9432 [] 4874109933631146422 164 165 :=
  singleCase 8 4874109933631146422 164 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 164) [0, 6, 1, 2, 0] [7, 0, 2, 4, 1, 8, 6, 3, 5] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_165 : Block 8 9432 [] 4874109933631146422 165 166 :=
  singleCase 8 4874109933631146422 165 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 165) [2, 3, 5, 7, 3] [0, 1, 2, 7, 4, 5, 6, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_166 : Block 8 9432 [] 4874109933631146422 166 167 :=
  singleCase 8 4874109933631146422 166 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 166) [7, 8, 7] [0, 2, 7, 6, 8, 3, 4, 5, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_167 : Block 8 9432 [] 4874109933631146422 167 168 :=
  singleCase 8 4874109933631146422 167 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 167) [1, 4, 7] [0, 1, 5, 3, 4, 2, 6, 7, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_168 : Block 8 9432 [] 4874109933631146422 168 169 :=
  singleCase 8 4874109933631146422 168 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 168) [2, 1, 4, 6, 7, 8] [0, 1, 2, 4, 7, 6, 8, 3, 5] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_169 : Block 8 9432 [] 4874109933631146422 169 170 :=
  singleCase 8 4874109933631146422 169 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 169) [1, 4, 7] [0, 1, 2, 3, 4, 5, 8, 7, 6] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_170 : Block 8 9432 [] 4874109933631146422 170 171 :=
  singleCase 8 4874109933631146422 170 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 170) [1, 2, 0, 4, 5] [2, 4, 6, 0, 8, 7, 3, 5, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_171 : Block 8 9432 [] 4874109933631146422 171 172 :=
  singleCase 8 4874109933631146422 171 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 171) [2, 1, 5] [0, 6, 1, 2, 5, 3, 7, 8, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_172 : Block 8 9432 [] 4874109933631146422 172 173 :=
  singleCase 8 4874109933631146422 172 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 172) [3, 7, 3] [0, 4, 2, 7, 1, 5, 6, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_173 : Block 8 9432 [] 4874109933631146422 173 174 :=
  singleCase 8 4874109933631146422 173 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 173) [2, 6, 8, 7, 3] [0, 3, 2, 7, 4, 6, 5, 1, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_174 : Block 8 9432 [] 4874109933631146422 174 175 :=
  singleCase 8 4874109933631146422 174 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 174) [0, 3, 2, 6] [7, 2, 3, 0, 1, 5, 6, 4, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_175 : Block 8 9432 [] 4874109933631146422 175 176 :=
  singleCase 8 4874109933631146422 175 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 175) [4, 0, 2, 5] [5, 1, 8, 0, 2, 3, 7, 6, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_176 : Block 8 9432 [] 4874109933631146422 176 177 :=
  singleCase 8 4874109933631146422 176 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 176) [1, 2, 3, 5] [0, 2, 1, 5, 8, 3, 7, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_177 : Block 8 9432 [] 4874109933631146422 177 178 :=
  singleCase 8 4874109933631146422 177 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 177) [2, 1, 0, 4, 8, 7] [7, 8, 3, 0, 1, 5, 2, 4, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_178 : Block 8 9432 [] 4874109933631146422 178 179 :=
  singleCase 8 4874109933631146422 178 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 178) [2, 4, 6, 8] [0, 8, 1, 5, 6, 7, 4, 2, 3] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_179 : Block 8 9432 [] 4874109933631146422 179 180 :=
  singleCase 8 4874109933631146422 179 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 179) [1, 4, 7] [0, 1, 2, 3, 4, 5, 8, 7, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_180 : Block 8 9432 [] 4874109933631146422 180 181 :=
  singleCase 8 4874109933631146422 180 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 180) [6, 1, 8] [0, 2, 1, 6, 8, 3, 4, 5, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_181 : Block 8 9432 [] 4874109933631146422 181 182 :=
  singleCase 8 4874109933631146422 181 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 181) [1, 4, 7] [0, 1, 2, 3, 4, 5, 8, 7, 6] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_182 : Block 8 9432 [] 4874109933631146422 182 183 :=
  singleCase 8 4874109933631146422 182 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 182) [2, 0, 6, 7, 8] [1, 0, 2, 4, 7, 8, 6, 3, 5] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_183 : Block 8 9432 [] 4874109933631146422 183 184 :=
  singleCase 8 4874109933631146422 183 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 183) [0, 4, 7] [1, 0, 2, 3, 4, 5, 8, 7, 6] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_184 : Block 8 9432 [] 4874109933631146422 184 185 :=
  singleCase 8 4874109933631146422 184 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 184) [1, 2, 4, 0, 5] [5, 4, 8, 0, 6, 7, 3, 2, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_185 : Block 8 9432 [] 4874109933631146422 185 186 :=
  singleCase 8 4874109933631146422 185 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 185) [5, 1, 2] [0, 8, 1, 5, 2, 3, 7, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_186 : Block 8 9432 [] 4874109933631146422 186 187 :=
  singleCase 8 4874109933631146422 186 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 186) [1, 4, 3, 7] [0, 4, 2, 7, 1, 5, 8, 3, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_187 : Block 8 9432 [] 4874109933631146422 187 188 :=
  singleCase 8 4874109933631146422 187 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 187) [2, 5] [0, 4, 2, 3, 1, 5, 6, 7, 8] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_3_188 : Block 8 9432 [] 4874109933631146422 188 189 :=
  singleCase 8 4874109933631146422 188 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 188) [0, 3, 5, 8] [7, 5, 3, 0, 1, 2, 8, 4, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_189 : Block 8 9432 [] 4874109933631146422 189 190 :=
  singleCase 8 4874109933631146422 189 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 189) [4, 0, 5, 2] [2, 1, 6, 0, 5, 3, 7, 8, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_190 : Block 8 9432 [] 4874109933631146422 190 191 :=
  singleCase 8 4874109933631146422 190 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 190) [6, 1, 3, 8] [0, 4, 2, 1, 7, 5, 6, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_191 : Block 8 9432 [] 4874109933631146422 191 192 :=
  singleCase 8 4874109933631146422 191 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 191) [1, 3, 2, 6, 8] [0, 4, 2, 1, 3, 6, 5, 7, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_192 : Block 8 9432 [] 4874109933631146422 192 193 :=
  singleCase 8 4874109933631146422 192 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 192) [2, 4, 2] [0, 8, 7, 5, 6, 1, 4, 2, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_193 : Block 8 9432 [] 4874109933631146422 193 194 :=
  singleCase 8 4874109933631146422 193 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 193) [4, 7, 6, 1, 8] [0, 2, 1, 8, 6, 3, 4, 5, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_194 : Block 8 9432 [] 4874109933631146422 194 195 :=
  singleCase 8 4874109933631146422 194 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 194) [2, 4, 3, 5] [0, 3, 2, 4, 7, 5, 6, 1, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_195 : Block 8 9432 [] 4874109933631146422 195 196 :=
  singleCase 8 4874109933631146422 195 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 195) [2, 4, 0, 6] [8, 0, 1, 5, 6, 7, 4, 2, 3] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_196 : Block 8 9432 [] 4874109933631146422 196 197 :=
  singleCase 8 4874109933631146422 196 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 196) [4, 2, 3] [0, 2, 3, 5, 8, 4, 1, 6, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_197 : Block 8 9432 [] 4874109933631146422 197 198 :=
  singleCase 8 4874109933631146422 197 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 197) [1, 0, 4, 8, 6] [6, 1, 5, 0, 8, 3, 4, 2, 7] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_198 : Block 8 9432 [] 4874109933631146422 198 199 :=
  singleCase 8 4874109933631146422 198 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 198) [2, 3, 4, 6, 8] [0, 2, 3, 5, 8, 4, 7, 6, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_199 : Block 8 9432 [] 4874109933631146422 199 200 :=
  singleCase 8 4874109933631146422 199 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 199) [2, 4, 6, 8] [0, 8, 3, 5, 2, 4, 7, 6, 1] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_200 : Block 8 9432 [] 4874109933631146422 200 201 :=
  singleCase 8 4874109933631146422 200 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 200) [2, 1, 4, 7, 6, 8] [0, 8, 1, 2, 5, 3, 4, 6, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_201 : Block 8 9432 [] 4874109933631146422 201 202 :=
  singleCase 8 4874109933631146422 201 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 201) [1, 3, 1] [0, 3, 8, 1, 4, 6, 5, 7, 2] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_202 : Block 8 9432 [] 4874109933631146422 202 203 :=
  singleCase 8 4874109933631146422 202 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 202) [1, 2, 4, 8, 5, 7] [0, 2, 1, 8, 5, 7, 3, 6, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_203 : Block 8 9432 [] 4874109933631146422 203 204 :=
  singleCase 8 4874109933631146422 203 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 203) [2, 1, 3, 5] [0, 7, 2, 1, 3, 5, 6, 4, 8] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_204 : Block 8 9432 [] 4874109933631146422 204 205 :=
  singleCase 8 4874109933631146422 204 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 204) [8, 0, 3] [3, 2, 1, 0, 7, 6, 5, 4, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_205 : Block 8 9432 [] 4874109933631146422 205 206 :=
  singleCase 8 4874109933631146422 205 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 205) [1, 5, 7, 3] [0, 5, 7, 2, 6, 1, 4, 8, 3] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_206 : Block 8 9432 [] 4874109933631146422 206 207 :=
  singleCase 8 4874109933631146422 206 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 206) [0, 3, 2] [1, 6, 7, 0, 3, 2, 8, 4, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_207 : Block 8 9432 [] 4874109933631146422 207 208 :=
  singleCase 8 4874109933631146422 207 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 207) [2, 0, 3, 8] [1, 5, 4, 0, 3, 2, 8, 7, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_208 : Block 8 9432 [] 4874109933631146422 208 209 :=
  singleCase 8 4874109933631146422 208 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 208) [0, 4, 2, 1, 5] [6, 1, 2, 0, 5, 7, 3, 8, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_209 : Block 8 9432 [] 4874109933631146422 209 210 :=
  singleCase 8 4874109933631146422 209 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 209) [7, 6, 3] [0, 6, 1, 8, 2, 4, 3, 5, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_210 : Block 8 9432 [] 4874109933631146422 210 211 :=
  singleCase 8 4874109933631146422 210 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 210) [1, 4, 8, 0, 6] [2, 4, 5, 0, 8, 7, 1, 6, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_211 : Block 8 9432 [] 4874109933631146422 211 212 :=
  singleCase 8 4874109933631146422 211 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 211) [8, 1, 6] [0, 5, 1, 8, 6, 3, 4, 2, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_212 : Block 8 9432 [] 4874109933631146422 212 213 :=
  singleCase 8 4874109933631146422 212 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 212) [1, 5, 0, 2] [5, 7, 2, 0, 8, 1, 4, 6, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_213 : Block 8 9432 [] 4874109933631146422 213 214 :=
  singleCase 8 4874109933631146422 213 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 213) [2, 4, 6, 8] [0, 8, 4, 5, 2, 3, 1, 6, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_214 : Block 8 9432 [] 4874109933631146422 214 215 :=
  singleCase 8 4874109933631146422 214 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 214) [0, 3, 5, 6] [1, 6, 3, 0, 4, 8, 2, 7, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_215 : Block 8 9432 [] 4874109933631146422 215 216 :=
  singleCase 8 4874109933631146422 215 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 215) [7, 0, 8, 6] [6, 1, 2, 0, 8, 3, 4, 5, 7] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_216 : Block 8 9432 [] 4874109933631146422 216 217 :=
  singleCase 8 4874109933631146422 216 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 216) [2, 4, 5, 6, 2] [0, 2, 1, 6, 5, 7, 3, 8, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_217 : Block 8 9432 [] 4874109933631146422 217 218 :=
  singleCase 8 4874109933631146422 217 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 217) [0, 1, 5, 8, 4, 7] [7, 5, 1, 0, 4, 8, 6, 3, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_218 : Block 8 9432 [] 4874109933631146422 218 219 :=
  singleCase 8 4874109933631146422 218 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 218) [2, 1, 6, 8] [0, 6, 1, 2, 5, 3, 4, 8, 7] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_219 : Block 8 9432 [] 4874109933631146422 219 220 :=
  singleCase 8 4874109933631146422 219 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 219) [1, 0, 8, 6, 4] [8, 4, 6, 0, 2, 7, 1, 5, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_220 : Block 8 9432 [] 4874109933631146422 220 221 :=
  singleCase 8 4874109933631146422 220 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 220) [0, 2, 3] [7, 6, 1, 0, 4, 2, 8, 3, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_221 : Block 8 9432 [] 4874109933631146422 221 222 :=
  singleCase 8 4874109933631146422 221 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 221) [1, 3, 5, 7, 6, 8] [0, 5, 7, 2, 6, 1, 3, 8, 4] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_222 : Block 8 9432 [] 4874109933631146422 222 223 :=
  singleCase 8 4874109933631146422 222 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 222) [8, 0, 3] [4, 2, 7, 0, 1, 6, 5, 3, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_223 : Block 8 9432 [] 4874109933631146422 223 224 :=
  singleCase 8 4874109933631146422 223 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 223) [0, 3, 2, 6] [1, 6, 7, 0, 4, 8, 2, 3, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_224 : Block 8 9432 [] 4874109933631146422 224 225 :=
  singleCase 8 4874109933631146422 224 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 224) [1, 4, 7, 6, 8] [0, 7, 2, 3, 4, 5, 8, 1, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_225 : Block 8 9432 [] 4874109933631146422 225 226 :=
  singleCase 8 4874109933631146422 225 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 225) [] [0, 1, 6, 3, 7, 8, 2, 4, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_3_226 : Block 8 9432 [] 4874109933631146422 226 227 :=
  singleCase 8 4874109933631146422 226 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 226) [3, 1, 2, 0, 4, 5] [8, 4, 6, 0, 2, 7, 3, 5, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_227 : Block 8 9432 [] 4874109933631146422 227 228 :=
  singleCase 8 4874109933631146422 227 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 227) [1, 2, 3, 8, 5] [0, 6, 1, 8, 5, 3, 7, 2, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_228 : Block 8 9432 [] 4874109933631146422 228 229 :=
  singleCase 8 4874109933631146422 228 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 228) [0, 1, 3, 4] [7, 0, 2, 4, 3, 5, 8, 1, 6] (unpack9 635825295953341197244930) (by decide +kernel)) Nv9_635825295953341197244930) (by decide))
theorem Nb9_3_229 : Block 8 9432 [] 4874109933631146422 229 230 :=
  singleCase 8 4874109933631146422 229 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 229) [2, 6, 5, 7, 3] [0, 1, 2, 7, 4, 6, 5, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_230 : Block 8 9432 [] 4874109933631146422 230 231 :=
  singleCase 8 4874109933631146422 230 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 230) [1, 4, 6, 3] [0, 6, 1, 8, 5, 4, 3, 2, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_231 : Block 8 9432 [] 4874109933631146422 231 232 :=
  singleCase 8 4874109933631146422 231 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 231) [2, 1, 6, 8] [0, 6, 1, 2, 5, 3, 4, 8, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_232 : Block 8 9432 [] 4874109933631146422 232 233 :=
  singleCase 8 4874109933631146422 232 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 232) [2, 5] [0, 4, 6, 3, 7, 8, 2, 1, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_3_233 : Block 8 9432 [] 4874109933631146422 233 234 :=
  singleCase 8 4874109933631146422 233 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 233) [1, 4, 3, 6, 7, 8] [0, 3, 2, 7, 1, 5, 8, 4, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_234 : Block 8 9432 [] 4874109933631146422 234 235 :=
  singleCase 8 4874109933631146422 234 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 234) [8, 1, 2, 5] [0, 5, 1, 8, 6, 3, 7, 2, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_235 : Block 8 9432 [] 4874109933631146422 235 236 :=
  singleCase 8 4874109933631146422 235 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 235) [1, 0, 2, 5, 4] [8, 4, 5, 0, 2, 7, 3, 6, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_236 : Block 8 9432 [] 4874109933631146422 236 237 :=
  singleCase 8 4874109933631146422 236 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 236) [7, 6, 5, 3] [0, 4, 2, 7, 1, 6, 5, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_237 : Block 8 9432 [] 4874109933631146422 237 238 :=
  singleCase 8 4874109933631146422 237 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 237) [6, 7, 3, 8] [0, 3, 2, 7, 1, 5, 6, 4, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_238 : Block 8 9432 [] 4874109933631146422 238 239 :=
  singleCase 8 4874109933631146422 238 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 238) [2, 0, 3] [7, 8, 4, 0, 1, 5, 6, 3, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_239 : Block 8 9432 [] 4874109933631146422 239 240 :=
  singleCase 8 4874109933631146422 239 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 239) [0, 3, 5, 8] [1, 5, 4, 0, 7, 2, 8, 3, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_240 : Block 8 9432 [] 4874109933631146422 240 241 :=
  singleCase 8 4874109933631146422 240 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 240) [2, 4, 8, 0, 7, 1] [1, 8, 4, 0, 7, 5, 2, 3, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_241 : Block 8 9432 [] 4874109933631146422 241 242 :=
  singleCase 8 4874109933631146422 241 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 241) [1, 2, 3, 6, 5] [0, 8, 1, 6, 2, 3, 7, 5, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_242 : Block 8 9432 [] 4874109933631146422 242 243 :=
  singleCase 8 4874109933631146422 242 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 242) [1, 7, 3, 4] [0, 7, 2, 4, 3, 5, 8, 1, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_243 : Block 8 9432 [] 4874109933631146422 243 244 :=
  singleCase 8 4874109933631146422 243 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 243) [6, 8] [0, 7, 6, 3, 1, 8, 2, 4, 5] (unpack9 635825295988594289072694) (by decide +kernel)) Nv9_635825295988594289072694) (by decide))
theorem Nb9_3_244 : Block 8 9432 [] 4874109933631146422 244 245 :=
  singleCase 8 4874109933631146422 244 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 244) [1, 4, 8, 3] [0, 8, 1, 6, 2, 4, 3, 5, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_245 : Block 8 9432 [] 4874109933631146422 245 246 :=
  singleCase 8 4874109933631146422 245 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 245) [5, 1, 6, 8] [0, 8, 1, 5, 2, 3, 4, 6, 7] (unpack9 635825295953341197507078) (by decide +kernel)) Nv9_635825295953341197507078) (by decide))
theorem Nb9_3_246 : Block 8 9432 [] 4874109933631146422 246 247 :=
  singleCase 8 4874109933631146422 246 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 246) [2, 1, 3, 5] [0, 7, 2, 1, 3, 5, 6, 4, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_247 : Block 8 9432 [] 4874109933631146422 247 248 :=
  singleCase 8 4874109933631146422 247 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 247) [1, 2, 5, 8, 3] [0, 7, 2, 1, 4, 6, 5, 3, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_248 : Block 8 9432 [] 4874109933631146422 248 249 :=
  singleCase 8 4874109933631146422 248 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 248) [6, 1, 2, 5] [0, 2, 1, 6, 8, 3, 7, 5, 4] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_249 : Block 8 9432 [] 4874109933631146422 249 250 :=
  singleCase 8 4874109933631146422 249 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 249) [1, 0, 5, 2, 4] [6, 4, 2, 0, 5, 7, 3, 8, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_250 : Block 8 9432 [] 4874109933631146422 250 251 :=
  singleCase 8 4874109933631146422 250 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 250) [1, 4, 2, 5, 7] [0, 4, 6, 3, 7, 8, 5, 1, 2] (unpack9 635825295953409916721682) (by decide +kernel)) Nv9_635825295953409916721682) (by decide))
theorem Nb9_3_251 : Block 8 9432 [] 4874109933631146422 251 252 :=
  singleCase 8 4874109933631146422 251 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 251) [3, 1, 4, 7] [0, 3, 2, 1, 7, 5, 8, 4, 6] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_252 : Block 8 9432 [] 4874109933631146422 252 253 :=
  singleCase 8 4874109933631146422 252 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 252) [5, 0, 3] [7, 6, 4, 0, 1, 2, 8, 3, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_253 : Block 8 9432 [] 4874109933631146422 253 254 :=
  singleCase 8 4874109933631146422 253 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 253) [0, 2, 3, 6] [1, 2, 4, 0, 7, 5, 6, 3, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_3_254 : Block 8 9432 [] 4874109933631146422 254 255 :=
  singleCase 8 4874109933631146422 254 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 254) [1, 2, 8, 3] [0, 3, 2, 1, 4, 6, 5, 7, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nb9_3_255 : Block 8 9432 [] 4874109933631146422 255 256 :=
  singleCase 8 4874109933631146422 255 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933631146422) 255) [1, 3, 1] [0, 3, 2, 1, 7, 5, 6, 4, 8] (unpack9 635825295953341331462666) (by decide +kernel)) Nv9_635825295953341331462666) (by decide))
theorem Nrow9_3 : Block 8 9432 [] 4874109933631146422 0 256 :=
  (merge (merge (merge (merge (merge (merge (merge (merge Nb9_3_0 Nb9_3_1) (merge Nb9_3_2 Nb9_3_3)) (merge (merge Nb9_3_4 Nb9_3_5) (merge Nb9_3_6 Nb9_3_7))) (merge (merge (merge Nb9_3_8 Nb9_3_9) (merge Nb9_3_10 Nb9_3_11)) (merge (merge Nb9_3_12 Nb9_3_13) (merge Nb9_3_14 Nb9_3_15)))) (merge (merge (merge (merge Nb9_3_16 Nb9_3_17) (merge Nb9_3_18 Nb9_3_19)) (merge (merge Nb9_3_20 Nb9_3_21) (merge Nb9_3_22 Nb9_3_23))) (merge (merge (merge Nb9_3_24 Nb9_3_25) (merge Nb9_3_26 Nb9_3_27)) (merge (merge Nb9_3_28 Nb9_3_29) (merge Nb9_3_30 Nb9_3_31))))) (merge (merge (merge (merge (merge Nb9_3_32 Nb9_3_33) (merge Nb9_3_34 Nb9_3_35)) (merge (merge Nb9_3_36 Nb9_3_37) (merge Nb9_3_38 Nb9_3_39))) (merge (merge (merge Nb9_3_40 Nb9_3_41) (merge Nb9_3_42 Nb9_3_43)) (merge (merge Nb9_3_44 Nb9_3_45) (merge Nb9_3_46 Nb9_3_47)))) (merge (merge (merge (merge Nb9_3_48 Nb9_3_49) (merge Nb9_3_50 Nb9_3_51)) (merge (merge Nb9_3_52 Nb9_3_53) (merge Nb9_3_54 Nb9_3_55))) (merge (merge (merge Nb9_3_56 Nb9_3_57) (merge Nb9_3_58 Nb9_3_59)) (merge (merge Nb9_3_60 Nb9_3_61) (merge Nb9_3_62 Nb9_3_63)))))) (merge (merge (merge (merge (merge (merge Nb9_3_64 Nb9_3_65) (merge Nb9_3_66 Nb9_3_67)) (merge (merge Nb9_3_68 Nb9_3_69) (merge Nb9_3_70 Nb9_3_71))) (merge (merge (merge Nb9_3_72 Nb9_3_73) (merge Nb9_3_74 Nb9_3_75)) (merge (merge Nb9_3_76 Nb9_3_77) (merge Nb9_3_78 Nb9_3_79)))) (merge (merge (merge (merge Nb9_3_80 Nb9_3_81) (merge Nb9_3_82 Nb9_3_83)) (merge (merge Nb9_3_84 Nb9_3_85) (merge Nb9_3_86 Nb9_3_87))) (merge (merge (merge Nb9_3_88 Nb9_3_89) (merge Nb9_3_90 Nb9_3_91)) (merge (merge Nb9_3_92 Nb9_3_93) (merge Nb9_3_94 Nb9_3_95))))) (merge (merge (merge (merge (merge Nb9_3_96 Nb9_3_97) (merge Nb9_3_98 Nb9_3_99)) (merge (merge Nb9_3_100 Nb9_3_101) (merge Nb9_3_102 Nb9_3_103))) (merge (merge (merge Nb9_3_104 Nb9_3_105) (merge Nb9_3_106 Nb9_3_107)) (merge (merge Nb9_3_108 Nb9_3_109) (merge Nb9_3_110 Nb9_3_111)))) (merge (merge (merge (merge Nb9_3_112 Nb9_3_113) (merge Nb9_3_114 Nb9_3_115)) (merge (merge Nb9_3_116 Nb9_3_117) (merge Nb9_3_118 Nb9_3_119))) (merge (merge (merge Nb9_3_120 Nb9_3_121) (merge Nb9_3_122 Nb9_3_123)) (merge (merge Nb9_3_124 Nb9_3_125) (merge Nb9_3_126 Nb9_3_127))))))) (merge (merge (merge (merge (merge (merge (merge Nb9_3_128 Nb9_3_129) (merge Nb9_3_130 Nb9_3_131)) (merge (merge Nb9_3_132 Nb9_3_133) (merge Nb9_3_134 Nb9_3_135))) (merge (merge (merge Nb9_3_136 Nb9_3_137) (merge Nb9_3_138 Nb9_3_139)) (merge (merge Nb9_3_140 Nb9_3_141) (merge Nb9_3_142 Nb9_3_143)))) (merge (merge (merge (merge Nb9_3_144 Nb9_3_145) (merge Nb9_3_146 Nb9_3_147)) (merge (merge Nb9_3_148 Nb9_3_149) (merge Nb9_3_150 Nb9_3_151))) (merge (merge (merge Nb9_3_152 Nb9_3_153) (merge Nb9_3_154 Nb9_3_155)) (merge (merge Nb9_3_156 Nb9_3_157) (merge Nb9_3_158 Nb9_3_159))))) (merge (merge (merge (merge (merge Nb9_3_160 Nb9_3_161) (merge Nb9_3_162 Nb9_3_163)) (merge (merge Nb9_3_164 Nb9_3_165) (merge Nb9_3_166 Nb9_3_167))) (merge (merge (merge Nb9_3_168 Nb9_3_169) (merge Nb9_3_170 Nb9_3_171)) (merge (merge Nb9_3_172 Nb9_3_173) (merge Nb9_3_174 Nb9_3_175)))) (merge (merge (merge (merge Nb9_3_176 Nb9_3_177) (merge Nb9_3_178 Nb9_3_179)) (merge (merge Nb9_3_180 Nb9_3_181) (merge Nb9_3_182 Nb9_3_183))) (merge (merge (merge Nb9_3_184 Nb9_3_185) (merge Nb9_3_186 Nb9_3_187)) (merge (merge Nb9_3_188 Nb9_3_189) (merge Nb9_3_190 Nb9_3_191)))))) (merge (merge (merge (merge (merge (merge Nb9_3_192 Nb9_3_193) (merge Nb9_3_194 Nb9_3_195)) (merge (merge Nb9_3_196 Nb9_3_197) (merge Nb9_3_198 Nb9_3_199))) (merge (merge (merge Nb9_3_200 Nb9_3_201) (merge Nb9_3_202 Nb9_3_203)) (merge (merge Nb9_3_204 Nb9_3_205) (merge Nb9_3_206 Nb9_3_207)))) (merge (merge (merge (merge Nb9_3_208 Nb9_3_209) (merge Nb9_3_210 Nb9_3_211)) (merge (merge Nb9_3_212 Nb9_3_213) (merge Nb9_3_214 Nb9_3_215))) (merge (merge (merge Nb9_3_216 Nb9_3_217) (merge Nb9_3_218 Nb9_3_219)) (merge (merge Nb9_3_220 Nb9_3_221) (merge Nb9_3_222 Nb9_3_223))))) (merge (merge (merge (merge (merge Nb9_3_224 Nb9_3_225) (merge Nb9_3_226 Nb9_3_227)) (merge (merge Nb9_3_228 Nb9_3_229) (merge Nb9_3_230 Nb9_3_231))) (merge (merge (merge Nb9_3_232 Nb9_3_233) (merge Nb9_3_234 Nb9_3_235)) (merge (merge Nb9_3_236 Nb9_3_237) (merge Nb9_3_238 Nb9_3_239)))) (merge (merge (merge (merge Nb9_3_240 Nb9_3_241) (merge Nb9_3_242 Nb9_3_243)) (merge (merge Nb9_3_244 Nb9_3_245) (merge Nb9_3_246 Nb9_3_247))) (merge (merge (merge Nb9_3_248 Nb9_3_249) (merge Nb9_3_250 Nb9_3_251)) (merge (merge Nb9_3_252 Nb9_3_253) (merge Nb9_3_254 Nb9_3_255))))))))
end NineCeiling
