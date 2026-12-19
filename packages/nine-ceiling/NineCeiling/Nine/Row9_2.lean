module
public import NineCeiling.Nine.Values
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 2 from order 8.
theorem Nb9_2_0 : Block 8 9432 [] 4874109933614433722 0 1 :=
  singleCase 8 4874109933614433722 0 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 0) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953204024633344) (by decide +kernel)) Nv9_635825295953204024633344) (by decide))
theorem Nb9_2_1 : Block 8 9432 [] 4874109933614433722 1 2 :=
  singleCase 8 4874109933614433722 1 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 1) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_2 : Block 8 9432 [] 4874109933614433722 2 3 :=
  singleCase 8 4874109933614433722 2 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 2) [1, 6, 4, 3] [0, 2, 5, 1, 7, 4, 3, 6, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_3 : Block 8 9432 [] 4874109933614433722 3 4 :=
  singleCase 8 4874109933614433722 3 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 3) [3, 2, 0, 4, 6] [2, 5, 0, 4, 3, 1, 6, 7, 8] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_4 : Block 8 9432 [] 4874109933614433722 4 5 :=
  singleCase 8 4874109933614433722 4 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 4) [2, 4] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_5 : Block 8 9432 [] 4874109933614433722 5 6 :=
  singleCase 8 4874109933614433722 5 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 5) [0, 2, 1, 6, 8] [0, 6, 4, 7, 1, 5, 2, 8, 3] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_6 : Block 8 9432 [] 4874109933614433722 6 7 :=
  singleCase 8 4874109933614433722 6 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 6) [0, 4, 1, 2, 5, 7] [2, 6, 0, 4, 5, 3, 7, 8, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_7 : Block 8 9432 [] 4874109933614433722 7 8 :=
  singleCase 8 4874109933614433722 7 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 7) [3, 0, 2, 5, 7] [2, 7, 0, 6, 3, 8, 4, 5, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_8 : Block 8 9432 [] 4874109933614433722 8 9 :=
  singleCase 8 4874109933614433722 8 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 8) [3, 6, 5, 8] [0, 4, 2, 8, 1, 6, 5, 7, 3] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_9 : Block 8 9432 [] 4874109933614433722 9 10 :=
  singleCase 8 4874109933614433722 9 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 9) [0, 6, 1, 8] [0, 2, 3, 7, 1, 8, 6, 5, 4] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_10 : Block 8 9432 [] 4874109933614433722 10 11 :=
  singleCase 8 4874109933614433722 10 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 10) [0, 4, 0] [3, 1, 0, 5, 6, 7, 8, 2, 4] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_11 : Block 8 9432 [] 4874109933614433722 11 12 :=
  singleCase 8 4874109933614433722 11 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 11) [1, 7, 3, 4, 8] [7, 1, 8, 0, 2, 6, 5, 3, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_12 : Block 8 9432 [] 4874109933614433722 12 13 :=
  singleCase 8 4874109933614433722 12 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 12) [0, 1, 2, 4, 7] [4, 8, 0, 2, 1, 3, 7, 6, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_13 : Block 8 9432 [] 4874109933614433722 13 14 :=
  singleCase 8 4874109933614433722 13 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 13) [0, 3, 1, 8, 6] [3, 2, 0, 7, 1, 8, 6, 5, 4] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_14 : Block 8 9432 [] 4874109933614433722 14 15 :=
  singleCase 8 4874109933614433722 14 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 14) [0, 4, 0] [3, 1, 0, 5, 6, 7, 8, 2, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_15 : Block 8 9432 [] 4874109933614433722 15 16 :=
  singleCase 8 4874109933614433722 15 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 15) [1, 3, 6, 4, 8, 2] [4, 2, 6, 0, 3, 7, 1, 5, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_16 : Block 8 9432 [] 4874109933614433722 16 17 :=
  singleCase 8 4874109933614433722 16 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 16) [3, 4, 7, 6] [0, 5, 2, 4, 3, 1, 7, 6, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_17 : Block 8 9432 [] 4874109933614433722 17 18 :=
  singleCase 8 4874109933614433722 17 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 17) [1, 2, 0, 7] [0, 2, 1, 8, 4, 5, 6, 7, 3] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_18 : Block 8 9432 [] 4874109933614433722 18 19 :=
  singleCase 8 4874109933614433722 18 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 18) [2, 0, 8, 1, 6] [8, 7, 0, 3, 4, 6, 1, 5, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_19 : Block 8 9432 [] 4874109933614433722 19 20 :=
  singleCase 8 4874109933614433722 19 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 19) [1, 6, 8, 5] [8, 1, 7, 0, 2, 3, 4, 6, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_20 : Block 8 9432 [] 4874109933614433722 20 21 :=
  singleCase 8 4874109933614433722 20 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 20) [0, 3, 0, 6, 8] [4, 7, 0, 2, 8, 1, 6, 5, 3] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_21 : Block 8 9432 [] 4874109933614433722 21 22 :=
  singleCase 8 4874109933614433722 21 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 21) [1, 0, 2, 6] [4, 0, 6, 3, 1, 5, 2, 8, 7] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_22 : Block 8 9432 [] 4874109933614433722 22 23 :=
  singleCase 8 4874109933614433722 22 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 22) [1, 4, 2, 5] [2, 1, 3, 0, 8, 7, 6, 4, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_23 : Block 8 9432 [] 4874109933614433722 23 24 :=
  singleCase 8 4874109933614433722 23 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 23) [0, 1, 4, 8, 2] [2, 3, 0, 7, 6, 4, 1, 5, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_24 : Block 8 9432 [] 4874109933614433722 24 25 :=
  singleCase 8 4874109933614433722 24 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 24) [0, 1, 6, 2, 4, 8] [4, 6, 0, 7, 1, 5, 2, 8, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_25 : Block 8 9432 [] 4874109933614433722 25 26 :=
  singleCase 8 4874109933614433722 25 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 25) [1, 2, 0, 4, 7] [4, 8, 0, 2, 1, 3, 7, 6, 5] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_26 : Block 8 9432 [] 4874109933614433722 26 27 :=
  singleCase 8 4874109933614433722 26 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 26) [1, 2, 3, 5, 8, 6] [6, 1, 4, 0, 5, 7, 2, 3, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_27 : Block 8 9432 [] 4874109933614433722 27 28 :=
  singleCase 8 4874109933614433722 27 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 27) [0, 1, 2, 3, 8, 6, 5] [6, 4, 0, 7, 2, 3, 1, 8, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_28 : Block 8 9432 [] 4874109933614433722 28 29 :=
  singleCase 8 4874109933614433722 28 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 28) [0, 3, 0, 6, 8] [4, 7, 0, 2, 8, 1, 6, 5, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_29 : Block 8 9432 [] 4874109933614433722 29 30 :=
  singleCase 8 4874109933614433722 29 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 29) [0, 1, 3, 7] [4, 0, 5, 7, 1, 2, 6, 3, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_30 : Block 8 9432 [] 4874109933614433722 30 31 :=
  singleCase 8 4874109933614433722 30 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 30) [0, 1, 3, 7, 5, 4] [1, 8, 0, 5, 4, 7, 3, 6, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_31 : Block 8 9432 [] 4874109933614433722 31 32 :=
  singleCase 8 4874109933614433722 31 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 31) [3, 0, 1, 8, 4] [0, 5, 6, 8, 4, 3, 7, 1, 2] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_32 : Block 8 9432 [] 4874109933614433722 32 33 :=
  singleCase 8 4874109933614433722 32 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 32) [2, 4, 5, 7] [0, 6, 7, 3, 5, 4, 1, 2, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_33 : Block 8 9432 [] 4874109933614433722 33 34 :=
  singleCase 8 4874109933614433722 33 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 33) [0, 4, 1, 2] [0, 3, 1, 8, 7, 6, 5, 4, 2] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_34 : Block 8 9432 [] 4874109933614433722 34 35 :=
  singleCase 8 4874109933614433722 34 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 34) [0, 3, 4, 3, 6, 8] [6, 7, 0, 1, 8, 2, 4, 3, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_35 : Block 8 9432 [] 4874109933614433722 35 36 :=
  singleCase 8 4874109933614433722 35 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 35) [4, 6, 0, 2, 7] [2, 8, 0, 3, 6, 7, 5, 4, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_36 : Block 8 9432 [] 4874109933614433722 36 37 :=
  singleCase 8 4874109933614433722 36 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 36) [3, 4, 5, 2, 0] [0, 1, 3, 2, 7, 6, 4, 5, 8] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_37 : Block 8 9432 [] 4874109933614433722 37 38 :=
  singleCase 8 4874109933614433722 37 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 37) [2, 8] [8, 2, 1, 0, 3, 4, 5, 6, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_38 : Block 8 9432 [] 4874109933614433722 38 39 :=
  singleCase 8 4874109933614433722 38 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 38) [3, 5, 1, 4, 8] [1, 7, 4, 0, 2, 6, 3, 5, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_39 : Block 8 9432 [] 4874109933614433722 39 40 :=
  singleCase 8 4874109933614433722 39 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 39) [0, 5, 6, 3, 8] [7, 4, 0, 6, 1, 8, 2, 3, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_40 : Block 8 9432 [] 4874109933614433722 40 41 :=
  singleCase 8 4874109933614433722 40 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 40) [3, 4, 0, 2, 7] [5, 2, 0, 8, 3, 1, 7, 6, 4] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_41 : Block 8 9432 [] 4874109933614433722 41 42 :=
  singleCase 8 4874109933614433722 41 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 41) [1, 0, 2, 7, 3, 8] [5, 0, 3, 2, 4, 1, 6, 8, 7] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_42 : Block 8 9432 [] 4874109933614433722 42 43 :=
  singleCase 8 4874109933614433722 42 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 42) [1, 6, 8, 5] [5, 1, 7, 0, 6, 4, 3, 2, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_43 : Block 8 9432 [] 4874109933614433722 43 44 :=
  singleCase 8 4874109933614433722 43 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 43) [0, 1, 8, 5, 6] [5, 7, 0, 4, 3, 2, 1, 8, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_44 : Block 8 9432 [] 4874109933614433722 44 45 :=
  singleCase 8 4874109933614433722 44 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 44) [2, 8, 3, 0, 4, 6] [5, 6, 0, 7, 3, 4, 8, 2, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_45 : Block 8 9432 [] 4874109933614433722 45 46 :=
  singleCase 8 4874109933614433722 45 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 45) [0, 5, 4, 6, 7] [5, 8, 0, 7, 6, 3, 2, 1, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_46 : Block 8 9432 [] 4874109933614433722 46 47 :=
  singleCase 8 4874109933614433722 46 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 46) [1, 5, 6, 7, 4] [7, 3, 1, 0, 4, 2, 5, 8, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_47 : Block 8 9432 [] 4874109933614433722 47 48 :=
  singleCase 8 4874109933614433722 47 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 47) [2, 1, 7, 3, 5, 6] [3, 2, 6, 0, 1, 8, 4, 7, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_48 : Block 8 9432 [] 4874109933614433722 48 49 :=
  singleCase 8 4874109933614433722 48 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 48) [0, 1, 2, 5, 8, 7] [5, 7, 0, 2, 1, 6, 8, 3, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_49 : Block 8 9432 [] 4874109933614433722 49 50 :=
  singleCase 8 4874109933614433722 49 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 49) [1, 3, 8, 0, 6] [6, 2, 0, 8, 1, 7, 3, 4, 5] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_50 : Block 8 9432 [] 4874109933614433722 50 51 :=
  singleCase 8 4874109933614433722 50 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 50) [6, 7, 5, 0, 1] [8, 5, 0, 2, 3, 6, 7, 4, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_51 : Block 8 9432 [] 4874109933614433722 51 52 :=
  singleCase 8 4874109933614433722 51 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 51) [6, 0, 2, 3, 5, 7] [7, 2, 3, 0, 4, 8, 1, 6, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_52 : Block 8 9432 [] 4874109933614433722 52 53 :=
  singleCase 8 4874109933614433722 52 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 52) [1, 3, 0, 5, 4, 6] [5, 2, 0, 1, 7, 4, 6, 3, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_53 : Block 8 9432 [] 4874109933614433722 53 54 :=
  singleCase 8 4874109933614433722 53 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 53) [0, 6, 3, 4] [6, 5, 0, 1, 3, 4, 2, 8, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_54 : Block 8 9432 [] 4874109933614433722 54 55 :=
  singleCase 8 4874109933614433722 54 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 54) [1, 4, 3, 5, 7] [8, 6, 1, 0, 5, 2, 4, 7, 3] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_55 : Block 8 9432 [] 4874109933614433722 55 56 :=
  singleCase 8 4874109933614433722 55 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 55) [0, 1, 3, 8, 2, 6, 4] [2, 6, 1, 0, 3, 7, 5, 8, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_56 : Block 8 9432 [] 4874109933614433722 56 57 :=
  singleCase 8 4874109933614433722 56 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 56) [3, 4, 0, 2, 7] [5, 2, 0, 8, 3, 1, 7, 6, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_57 : Block 8 9432 [] 4874109933614433722 57 58 :=
  singleCase 8 4874109933614433722 57 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 57) [0, 1] [5, 0, 4, 3, 2, 1, 8, 7, 6] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_58 : Block 8 9432 [] 4874109933614433722 58 59 :=
  singleCase 8 4874109933614433722 58 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 58) [0, 1, 4, 5, 6, 7] [1, 7, 0, 4, 5, 8, 6, 3, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_59 : Block 8 9432 [] 4874109933614433722 59 60 :=
  singleCase 8 4874109933614433722 59 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 59) [6, 0, 1, 5, 8] [0, 4, 3, 7, 5, 6, 8, 1, 2] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_60 : Block 8 9432 [] 4874109933614433722 60 61 :=
  singleCase 8 4874109933614433722 60 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 60) [2, 3, 0, 8, 6, 5] [4, 3, 0, 8, 6, 5, 7, 2, 1] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_61 : Block 8 9432 [] 4874109933614433722 61 62 :=
  singleCase 8 4874109933614433722 61 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 61) [3, 0, 4, 5, 7] [0, 7, 4, 8, 3, 6, 2, 1, 5] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_62 : Block 8 9432 [] 4874109933614433722 62 63 :=
  singleCase 8 4874109933614433722 62 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 62) [3, 0, 2, 5, 8] [1, 4, 0, 5, 7, 2, 8, 3, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_63 : Block 8 9432 [] 4874109933614433722 63 64 :=
  singleCase 8 4874109933614433722 63 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 63) [3, 0, 2, 5, 8] [1, 4, 0, 5, 7, 2, 8, 3, 6] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_64 : Block 8 9432 [] 4874109933614433722 64 65 :=
  singleCase 8 4874109933614433722 64 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 64) [6, 8] [0, 7, 5, 4, 3, 2, 8, 1, 6] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_65 : Block 8 9432 [] 4874109933614433722 65 66 :=
  singleCase 8 4874109933614433722 65 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 65) [0, 5, 8, 7, 3] [0, 3, 8, 4, 7, 2, 6, 5, 1] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_66 : Block 8 9432 [] 4874109933614433722 66 67 :=
  singleCase 8 4874109933614433722 66 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 66) [0, 4, 8, 7, 6] [0, 5, 8, 6, 7, 1, 4, 3, 2] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_67 : Block 8 9432 [] 4874109933614433722 67 68 :=
  singleCase 8 4874109933614433722 67 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 67) [7, 0, 3] [8, 0, 3, 1, 7, 2, 6, 5, 4] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_68 : Block 8 9432 [] 4874109933614433722 68 69 :=
  singleCase 8 4874109933614433722 68 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 68) [3, 4, 0] [0, 1, 3, 5, 6, 7, 8, 2, 4] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_69 : Block 8 9432 [] 4874109933614433722 69 70 :=
  singleCase 8 4874109933614433722 69 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 69) [0, 5] [4, 5, 1, 0, 3, 2, 8, 7, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_70 : Block 8 9432 [] 4874109933614433722 70 71 :=
  singleCase 8 4874109933614433722 70 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 70) [0, 1, 7, 2, 5] [8, 7, 0, 6, 1, 2, 5, 4, 3] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_71 : Block 8 9432 [] 4874109933614433722 71 72 :=
  singleCase 8 4874109933614433722 71 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 71) [0, 2, 6, 1, 4] [8, 4, 0, 5, 1, 3, 6, 7, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_72 : Block 8 9432 [] 4874109933614433722 72 73 :=
  singleCase 8 4874109933614433722 72 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 72) [7, 6, 5, 8, 0] [0, 1, 7, 8, 3, 4, 6, 5, 2] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_73 : Block 8 9432 [] 4874109933614433722 73 74 :=
  singleCase 8 4874109933614433722 73 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 73) [8, 2] [3, 8, 1, 0, 4, 5, 6, 7, 2] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_74 : Block 8 9432 [] 4874109933614433722 74 75 :=
  singleCase 8 4874109933614433722 74 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 74) [1, 5, 7, 0] [3, 0, 6, 1, 4, 7, 2, 5, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_75 : Block 8 9432 [] 4874109933614433722 75 76 :=
  singleCase 8 4874109933614433722 75 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 75) [2, 0, 5, 7] [3, 6, 0, 7, 2, 1, 5, 4, 8] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_76 : Block 8 9432 [] 4874109933614433722 76 77 :=
  singleCase 8 4874109933614433722 76 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 76) [0, 4, 7, 6] [4, 5, 0, 1, 7, 6, 8, 2, 3] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_77 : Block 8 9432 [] 4874109933614433722 77 78 :=
  singleCase 8 4874109933614433722 77 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 77) [5, 8] [4, 6, 7, 0, 3, 2, 8, 1, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_78 : Block 8 9432 [] 4874109933614433722 78 79 :=
  singleCase 8 4874109933614433722 78 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 78) [0, 7, 6, 1, 8] [3, 0, 2, 8, 5, 7, 1, 6, 4] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_79 : Block 8 9432 [] 4874109933614433722 79 80 :=
  singleCase 8 4874109933614433722 79 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 79) [2, 0, 5, 7] [3, 6, 0, 7, 2, 1, 5, 4, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_80 : Block 8 9432 [] 4874109933614433722 80 81 :=
  singleCase 8 4874109933614433722 80 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 80) [0, 2, 4, 7, 0] [6, 3, 0, 8, 2, 1, 4, 5, 7] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_81 : Block 8 9432 [] 4874109933614433722 81 82 :=
  singleCase 8 4874109933614433722 81 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 81) [1, 0, 4, 8] [6, 0, 3, 2, 8, 5, 1, 7, 4] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_82 : Block 8 9432 [] 4874109933614433722 82 83 :=
  singleCase 8 4874109933614433722 82 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 82) [7, 8, 2] [6, 7, 1, 0, 5, 4, 3, 8, 2] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_83 : Block 8 9432 [] 4874109933614433722 83 84 :=
  singleCase 8 4874109933614433722 83 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 83) [0, 3, 4, 3, 8] [0, 1, 8, 7, 6, 5, 3, 4, 2] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_84 : Block 8 9432 [] 4874109933614433722 84 85 :=
  singleCase 8 4874109933614433722 84 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 84) [0, 1, 4, 3, 6, 7] [3, 1, 5, 0, 4, 2, 8, 6, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_85 : Block 8 9432 [] 4874109933614433722 85 86 :=
  singleCase 8 4874109933614433722 85 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 85) [2, 1, 0, 4, 5, 8] [6, 2, 0, 1, 5, 3, 8, 7, 4] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_86 : Block 8 9432 [] 4874109933614433722 86 87 :=
  singleCase 8 4874109933614433722 86 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 86) [0, 2, 5, 6, 7, 4] [8, 3, 0, 1, 5, 4, 7, 6, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_87 : Block 8 9432 [] 4874109933614433722 87 88 :=
  singleCase 8 4874109933614433722 87 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 87) [7, 0, 2, 8, 3, 5] [4, 5, 0, 6, 8, 3, 2, 7, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_88 : Block 8 9432 [] 4874109933614433722 88 89 :=
  singleCase 8 4874109933614433722 88 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 88) [1, 7, 0, 5, 6, 4] [5, 8, 0, 1, 3, 6, 4, 7, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_89 : Block 8 9432 [] 4874109933614433722 89 90 :=
  singleCase 8 4874109933614433722 89 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 89) [0, 4, 7, 6] [4, 5, 0, 1, 7, 6, 8, 2, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_90 : Block 8 9432 [] 4874109933614433722 90 91 :=
  singleCase 8 4874109933614433722 90 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 90) [0, 5, 8, 7, 3] [5, 4, 0, 1, 8, 3, 7, 2, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_91 : Block 8 9432 [] 4874109933614433722 91 92 :=
  singleCase 8 4874109933614433722 91 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 91) [5, 0, 2, 4, 7] [3, 8, 0, 2, 5, 4, 6, 7, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_92 : Block 8 9432 [] 4874109933614433722 92 93 :=
  singleCase 8 4874109933614433722 92 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 92) [1, 8, 4, 3, 5] [3, 6, 2, 0, 4, 7, 1, 8, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_93 : Block 8 9432 [] 4874109933614433722 93 94 :=
  singleCase 8 4874109933614433722 93 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 93) [4, 0, 1, 2, 5, 7] [7, 6, 0, 3, 5, 4, 2, 1, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_94 : Block 8 9432 [] 4874109933614433722 94 95 :=
  singleCase 8 4874109933614433722 94 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 94) [4, 0, 3, 8, 7, 6] [0, 2, 8, 6, 3, 4, 1, 7, 5] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_95 : Block 8 9432 [] 4874109933614433722 95 96 :=
  singleCase 8 4874109933614433722 95 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 95) [5, 0, 2, 4, 7] [3, 8, 0, 2, 5, 4, 6, 7, 1] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_96 : Block 8 9432 [] 4874109933614433722 96 97 :=
  singleCase 8 4874109933614433722 96 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 96) [0, 1, 3, 8, 6] [6, 2, 0, 8, 1, 7, 3, 4, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_97 : Block 8 9432 [] 4874109933614433722 97 98 :=
  singleCase 8 4874109933614433722 97 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 97) [0, 4, 1, 2, 7] [7, 8, 0, 3, 1, 2, 4, 5, 6] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_98 : Block 8 9432 [] 4874109933614433722 98 99 :=
  singleCase 8 4874109933614433722 98 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 98) [4, 7, 8] [4, 3, 8, 0, 1, 7, 2, 6, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_99 : Block 8 9432 [] 4874109933614433722 99 100 :=
  singleCase 8 4874109933614433722 99 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 99) [0, 7, 3, 8] [0, 1, 8, 4, 5, 6, 2, 7, 3] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_100 : Block 8 9432 [] 4874109933614433722 100 101 :=
  singleCase 8 4874109933614433722 100 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 100) [0, 3, 6, 5] [4, 3, 0, 2, 5, 6, 1, 8, 7] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_101 : Block 8 9432 [] 4874109933614433722 101 102 :=
  singleCase 8 4874109933614433722 101 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 101) [2, 5] [6, 4, 3, 0, 7, 8, 2, 1, 5] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_102 : Block 8 9432 [] 4874109933614433722 102 103 :=
  singleCase 8 4874109933614433722 102 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 102) [2, 8] [8, 2, 1, 0, 3, 4, 5, 6, 7] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_103 : Block 8 9432 [] 4874109933614433722 103 104 :=
  singleCase 8 4874109933614433722 103 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 103) [0, 5, 6, 3, 8] [7, 4, 0, 6, 1, 8, 2, 3, 5] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_104 : Block 8 9432 [] 4874109933614433722 104 105 :=
  singleCase 8 4874109933614433722 104 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 104) [7, 0, 4, 6, 8, 2] [5, 4, 0, 3, 7, 6, 2, 8, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_105 : Block 8 9432 [] 4874109933614433722 105 106 :=
  singleCase 8 4874109933614433722 105 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 105) [0, 5, 4, 3, 6] [5, 2, 0, 3, 4, 7, 8, 1, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_106 : Block 8 9432 [] 4874109933614433722 106 107 :=
  singleCase 8 4874109933614433722 106 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 106) [0, 4, 5, 2, 0] [3, 1, 0, 2, 7, 6, 4, 5, 8] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_107 : Block 8 9432 [] 4874109933614433722 107 108 :=
  singleCase 8 4874109933614433722 107 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 107) [1, 2, 3, 5, 8, 6] [8, 1, 4, 0, 3, 2, 7, 5, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_108 : Block 8 9432 [] 4874109933614433722 108 109 :=
  singleCase 8 4874109933614433722 108 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 108) [0, 3, 6, 5] [4, 3, 0, 2, 5, 6, 1, 8, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_109 : Block 8 9432 [] 4874109933614433722 109 110 :=
  singleCase 8 4874109933614433722 109 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 109) [2, 1, 3, 8, 5] [4, 6, 8, 0, 2, 3, 7, 5, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_110 : Block 8 9432 [] 4874109933614433722 110 111 :=
  singleCase 8 4874109933614433722 110 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 110) [0, 4, 5, 2, 0] [3, 1, 0, 2, 7, 6, 4, 5, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_111 : Block 8 9432 [] 4874109933614433722 111 112 :=
  singleCase 8 4874109933614433722 111 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 111) [1, 3, 7, 2, 4] [4, 5, 7, 0, 2, 1, 6, 3, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_112 : Block 8 9432 [] 4874109933614433722 112 113 :=
  singleCase 8 4874109933614433722 112 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 112) [0, 2, 4, 7, 0] [6, 3, 0, 8, 2, 1, 4, 5, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_113 : Block 8 9432 [] 4874109933614433722 113 114 :=
  singleCase 8 4874109933614433722 113 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 113) [0, 1, 2, 3] [6, 0, 5, 4, 8, 1, 3, 2, 7] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_114 : Block 8 9432 [] 4874109933614433722 114 115 :=
  singleCase 8 4874109933614433722 114 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 114) [4, 7, 8] [5, 3, 8, 0, 6, 2, 7, 1, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_115 : Block 8 9432 [] 4874109933614433722 115 116 :=
  singleCase 8 4874109933614433722 115 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 115) [0, 7, 5, 4] [3, 8, 0, 7, 4, 5, 1, 2, 6] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_116 : Block 8 9432 [] 4874109933614433722 116 117 :=
  singleCase 8 4874109933614433722 116 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 116) [1, 2, 6, 7, 5] [5, 4, 8, 0, 2, 1, 3, 6, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_117 : Block 8 9432 [] 4874109933614433722 117 118 :=
  singleCase 8 4874109933614433722 117 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 117) [2, 1, 0, 4, 5, 8] [6, 2, 0, 1, 5, 3, 8, 7, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_118 : Block 8 9432 [] 4874109933614433722 118 119 :=
  singleCase 8 4874109933614433722 118 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 118) [2, 1, 4, 7, 0] [5, 3, 7, 0, 2, 8, 6, 4, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_119 : Block 8 9432 [] 4874109933614433722 119 120 :=
  singleCase 8 4874109933614433722 119 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 119) [0, 7, 5, 4] [3, 8, 0, 7, 4, 5, 1, 2, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_120 : Block 8 9432 [] 4874109933614433722 120 121 :=
  singleCase 8 4874109933614433722 120 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 120) [4, 0, 5, 8, 2, 7] [6, 7, 0, 2, 4, 5, 3, 8, 1] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_121 : Block 8 9432 [] 4874109933614433722 121 122 :=
  singleCase 8 4874109933614433722 121 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 121) [4, 0, 5, 3, 6] [0, 2, 5, 3, 4, 7, 8, 1, 6] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_122 : Block 8 9432 [] 4874109933614433722 122 123 :=
  singleCase 8 4874109933614433722 122 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 122) [5, 0, 4, 7, 1, 2] [8, 3, 0, 6, 4, 5, 2, 1, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_123 : Block 8 9432 [] 4874109933614433722 123 124 :=
  singleCase 8 4874109933614433722 123 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 123) [4, 0, 6, 5] [6, 3, 2, 0, 5, 1, 8, 7, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_124 : Block 8 9432 [] 4874109933614433722 124 125 :=
  singleCase 8 4874109933614433722 124 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 124) [2, 5] [5, 4, 3, 0, 1, 2, 8, 7, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_125 : Block 8 9432 [] 4874109933614433722 125 126 :=
  singleCase 8 4874109933614433722 125 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 125) [5, 0] [2, 1, 5, 0, 3, 4, 6, 7, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_126 : Block 8 9432 [] 4874109933614433722 126 127 :=
  singleCase 8 4874109933614433722 126 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 126) [4, 0, 7, 8] [2, 1, 4, 0, 6, 5, 3, 8, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_127 : Block 8 9432 [] 4874109933614433722 127 128 :=
  singleCase 8 4874109933614433722 127 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 127) [5, 6] [2, 8, 7, 0, 3, 4, 6, 5, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_128 : Block 8 9432 [] 4874109933614433722 128 129 :=
  singleCase 8 4874109933614433722 128 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 128) [1, 4, 6, 7] [0, 8, 2, 4, 7, 6, 3, 1, 5] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_129 : Block 8 9432 [] 4874109933614433722 129 130 :=
  singleCase 8 4874109933614433722 129 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 129) [4, 7, 8, 0, 6] [8, 5, 0, 6, 7, 1, 4, 3, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_130 : Block 8 9432 [] 4874109933614433722 130 131 :=
  singleCase 8 4874109933614433722 130 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 130) [3, 2, 0, 5, 7] [2, 7, 0, 6, 3, 8, 4, 5, 1] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_131 : Block 8 9432 [] 4874109933614433722 131 132 :=
  singleCase 8 4874109933614433722 131 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 131) [3, 6, 1, 0, 5] [0, 4, 8, 6, 5, 7, 3, 2, 1] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_132 : Block 8 9432 [] 4874109933614433722 132 133 :=
  singleCase 8 4874109933614433722 132 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 132) [0, 2, 3, 4, 6] [0, 4, 3, 5, 2, 8, 7, 6, 1] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_133 : Block 8 9432 [] 4874109933614433722 133 134 :=
  singleCase 8 4874109933614433722 133 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 133) [3, 0, 7] [2, 0, 6, 5, 4, 8, 3, 1, 7] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_134 : Block 8 9432 [] 4874109933614433722 134 135 :=
  singleCase 8 4874109933614433722 134 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 134) [3, 0, 2, 4, 6] [2, 5, 0, 4, 3, 1, 6, 7, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_135 : Block 8 9432 [] 4874109933614433722 135 136 :=
  singleCase 8 4874109933614433722 135 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 135) [0, 1, 4, 5, 8] [2, 0, 7, 6, 4, 1, 5, 3, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_136 : Block 8 9432 [] 4874109933614433722 136 137 :=
  singleCase 8 4874109933614433722 136 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 136) [0, 2, 4, 6, 7, 6] [4, 3, 0, 1, 2, 8, 6, 7, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_137 : Block 8 9432 [] 4874109933614433722 137 138 :=
  singleCase 8 4874109933614433722 137 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 137) [4, 0, 6, 8, 3] [8, 2, 0, 7, 4, 3, 5, 6, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_138 : Block 8 9432 [] 4874109933614433722 138 139 :=
  singleCase 8 4874109933614433722 138 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 138) [5, 6, 5, 8] [1, 5, 7, 0, 8, 2, 3, 4, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_139 : Block 8 9432 [] 4874109933614433722 139 140 :=
  singleCase 8 4874109933614433722 139 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 139) [5, 6, 5, 8] [6, 5, 7, 0, 4, 3, 2, 8, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_140 : Block 8 9432 [] 4874109933614433722 140 141 :=
  singleCase 8 4874109933614433722 140 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 140) [3, 2, 6] [6, 7, 2, 0, 1, 3, 8, 4, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_141 : Block 8 9432 [] 4874109933614433722 141 142 :=
  singleCase 8 4874109933614433722 141 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 141) [0, 3, 7, 2] [0, 1, 2, 6, 5, 4, 8, 3, 7] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_142 : Block 8 9432 [] 4874109933614433722 142 143 :=
  singleCase 8 4874109933614433722 142 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 142) [1, 5, 8, 7, 2] [7, 3, 5, 0, 2, 4, 1, 6, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_143 : Block 8 9432 [] 4874109933614433722 143 144 :=
  singleCase 8 4874109933614433722 143 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 143) [0, 2, 3, 7, 0] [2, 1, 0, 6, 5, 4, 8, 3, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_144 : Block 8 9432 [] 4874109933614433722 144 145 :=
  singleCase 8 4874109933614433722 144 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 144) [5, 0, 4, 1, 2] [5, 3, 0, 6, 7, 8, 1, 2, 4] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_145 : Block 8 9432 [] 4874109933614433722 145 146 :=
  singleCase 8 4874109933614433722 145 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 145) [1, 4, 2, 5] [5, 1, 3, 0, 4, 6, 7, 8, 2] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_146 : Block 8 9432 [] 4874109933614433722 146 147 :=
  singleCase 8 4874109933614433722 146 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 146) [2, 1, 6, 0] [0, 3, 4, 7, 8, 2, 5, 1, 6] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_147 : Block 8 9432 [] 4874109933614433722 147 148 :=
  singleCase 8 4874109933614433722 147 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 147) [0, 3, 6, 5, 1] [5, 6, 0, 4, 8, 1, 2, 3, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_148 : Block 8 9432 [] 4874109933614433722 148 149 :=
  singleCase 8 4874109933614433722 148 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 148) [3, 2, 8] [8, 3, 1, 0, 2, 7, 6, 5, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_149 : Block 8 9432 [] 4874109933614433722 149 150 :=
  singleCase 8 4874109933614433722 149 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 149) [0, 2, 6, 7, 6] [0, 1, 2, 3, 4, 5, 7, 6, 8] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_150 : Block 8 9432 [] 4874109933614433722 150 151 :=
  singleCase 8 4874109933614433722 150 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 150) [1, 4, 2, 7] [8, 6, 4, 0, 2, 5, 1, 3, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_151 : Block 8 9432 [] 4874109933614433722 151 152 :=
  singleCase 8 4874109933614433722 151 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 151) [0, 2, 0, 6, 7, 6] [2, 1, 0, 3, 4, 5, 7, 6, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_152 : Block 8 9432 [] 4874109933614433722 152 153 :=
  singleCase 8 4874109933614433722 152 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 152) [4, 3, 5, 0, 1] [2, 5, 0, 8, 7, 4, 3, 6, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_153 : Block 8 9432 [] 4874109933614433722 153 154 :=
  singleCase 8 4874109933614433722 153 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 153) [2, 4, 3, 7, 5, 8] [5, 3, 6, 0, 4, 1, 2, 7, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_154 : Block 8 9432 [] 4874109933614433722 154 155 :=
  singleCase 8 4874109933614433722 154 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 154) [4, 0, 2] [1, 3, 0, 8, 7, 6, 5, 4, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_155 : Block 8 9432 [] 4874109933614433722 155 156 :=
  singleCase 8 4874109933614433722 155 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 155) [4, 0, 2] [1, 3, 0, 8, 7, 6, 5, 4, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_156 : Block 8 9432 [] 4874109933614433722 156 157 :=
  singleCase 8 4874109933614433722 156 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 156) [3, 2, 6] [5, 7, 2, 0, 4, 8, 3, 1, 6] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_157 : Block 8 9432 [] 4874109933614433722 157 158 :=
  singleCase 8 4874109933614433722 157 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 157) [0, 3, 5, 6] [7, 2, 0, 3, 6, 5, 1, 8, 4] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_158 : Block 8 9432 [] 4874109933614433722 158 159 :=
  singleCase 8 4874109933614433722 158 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 158) [3, 5, 1, 4, 6] [2, 3, 5, 0, 1, 8, 7, 4, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_159 : Block 8 9432 [] 4874109933614433722 159 160 :=
  singleCase 8 4874109933614433722 159 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 159) [1, 2, 6, 5, 4, 7] [2, 5, 8, 0, 1, 3, 6, 7, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_160 : Block 8 9432 [] 4874109933614433722 160 161 :=
  singleCase 8 4874109933614433722 160 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 160) [0, 6, 0] [7, 1, 0, 5, 4, 3, 2, 8, 6] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_161 : Block 8 9432 [] 4874109933614433722 161 162 :=
  singleCase 8 4874109933614433722 161 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 161) [1, 2, 6, 3, 7] [6, 1, 2, 0, 7, 5, 4, 8, 3] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_162 : Block 8 9432 [] 4874109933614433722 162 163 :=
  singleCase 8 4874109933614433722 162 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 162) [2, 4, 5, 4] [1, 5, 3, 0, 2, 8, 7, 6, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_163 : Block 8 9432 [] 4874109933614433722 163 164 :=
  singleCase 8 4874109933614433722 163 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 163) [2, 4, 5, 4] [1, 5, 3, 0, 2, 8, 7, 6, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_164 : Block 8 9432 [] 4874109933614433722 164 165 :=
  singleCase 8 4874109933614433722 164 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 164) [1, 3, 0, 5] [7, 0, 2, 5, 8, 3, 6, 1, 4] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_165 : Block 8 9432 [] 4874109933614433722 165 166 :=
  singleCase 8 4874109933614433722 165 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 165) [5, 8, 0, 3] [7, 4, 0, 3, 8, 1, 5, 6, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_166 : Block 8 9432 [] 4874109933614433722 166 167 :=
  singleCase 8 4874109933614433722 166 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 166) [4, 8, 0, 6] [7, 6, 0, 5, 8, 2, 3, 4, 1] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_167 : Block 8 9432 [] 4874109933614433722 167 168 :=
  singleCase 8 4874109933614433722 167 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 167) [3, 0, 4, 6, 7, 8] [0, 3, 1, 5, 8, 4, 6, 2, 7] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_168 : Block 8 9432 [] 4874109933614433722 168 169 :=
  singleCase 8 4874109933614433722 168 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 168) [1, 4, 2, 5] [5, 1, 3, 0, 4, 6, 7, 8, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_169 : Block 8 9432 [] 4874109933614433722 169 170 :=
  singleCase 8 4874109933614433722 169 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 169) [0, 1, 2, 5, 4] [5, 3, 0, 6, 7, 8, 1, 2, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_170 : Block 8 9432 [] 4874109933614433722 170 171 :=
  singleCase 8 4874109933614433722 170 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 170) [0, 2, 0, 7] [1, 2, 0, 8, 4, 5, 6, 7, 3] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_171 : Block 8 9432 [] 4874109933614433722 171 172 :=
  singleCase 8 4874109933614433722 171 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 171) [0, 2, 0, 7] [1, 2, 0, 8, 4, 5, 6, 7, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_172 : Block 8 9432 [] 4874109933614433722 172 173 :=
  singleCase 8 4874109933614433722 172 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 172) [0, 6, 5, 8, 0] [7, 1, 0, 8, 3, 4, 6, 5, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_173 : Block 8 9432 [] 4874109933614433722 173 174 :=
  singleCase 8 4874109933614433722 173 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 173) [1, 3, 2, 4, 7, 5] [4, 2, 7, 0, 5, 8, 3, 6, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_174 : Block 8 9432 [] 4874109933614433722 174 175 :=
  singleCase 8 4874109933614433722 174 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 174) [1, 7, 6, 0] [0, 6, 3, 8, 4, 7, 2, 5, 1] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_175 : Block 8 9432 [] 4874109933614433722 175 176 :=
  singleCase 8 4874109933614433722 175 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 175) [0, 3, 1, 4, 6, 7] [1, 8, 0, 6, 7, 4, 2, 5, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_176 : Block 8 9432 [] 4874109933614433722 176 177 :=
  singleCase 8 4874109933614433722 176 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 176) [1, 3, 2, 4, 7, 5] [4, 2, 7, 0, 5, 8, 3, 6, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_177 : Block 8 9432 [] 4874109933614433722 177 178 :=
  singleCase 8 4874109933614433722 177 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 177) [0, 1, 2, 4, 5, 8, 7] [4, 6, 0, 3, 8, 7, 1, 2, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_178 : Block 8 9432 [] 4874109933614433722 178 179 :=
  singleCase 8 4874109933614433722 178 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 178) [6, 0, 8] [1, 7, 0, 2, 3, 4, 5, 6, 8] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_179 : Block 8 9432 [] 4874109933614433722 179 180 :=
  singleCase 8 4874109933614433722 179 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 179) [6, 0, 8] [1, 7, 0, 2, 3, 4, 5, 6, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_180 : Block 8 9432 [] 4874109933614433722 180 181 :=
  singleCase 8 4874109933614433722 180 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 180) [0, 2, 5, 3, 7] [5, 6, 0, 1, 2, 7, 3, 8, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_181 : Block 8 9432 [] 4874109933614433722 181 182 :=
  singleCase 8 4874109933614433722 181 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 181) [3, 0, 8, 5, 6] [7, 2, 0, 8, 5, 6, 4, 3, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_182 : Block 8 9432 [] 4874109933614433722 182 183 :=
  singleCase 8 4874109933614433722 182 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 182) [2, 4, 5, 4] [4, 5, 3, 0, 6, 7, 8, 2, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_183 : Block 8 9432 [] 4874109933614433722 183 184 :=
  singleCase 8 4874109933614433722 183 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 183) [7, 3, 4, 8] [3, 4, 8, 0, 5, 6, 2, 7, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_184 : Block 8 9432 [] 4874109933614433722 184 185 :=
  singleCase 8 4874109933614433722 184 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 184) [0, 1, 6, 5, 4, 3] [1, 3, 0, 6, 5, 2, 4, 7, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_185 : Block 8 9432 [] 4874109933614433722 185 186 :=
  singleCase 8 4874109933614433722 185 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 185) [4, 0, 1, 2, 5] [0, 3, 5, 6, 7, 8, 1, 2, 4] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_186 : Block 8 9432 [] 4874109933614433722 186 187 :=
  singleCase 8 4874109933614433722 186 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 186) [2, 0, 3, 5, 7, 8] [1, 0, 4, 2, 3, 5, 7, 8, 6] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_187 : Block 8 9432 [] 4874109933614433722 187 188 :=
  singleCase 8 4874109933614433722 187 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 187) [0, 3, 5, 6, 4, 7] [1, 0, 3, 4, 2, 5, 8, 6, 7] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_188 : Block 8 9432 [] 4874109933614433722 188 189 :=
  singleCase 8 4874109933614433722 188 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 188) [5, 0, 3, 1, 6, 8] [2, 7, 0, 4, 6, 5, 8, 1, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_189 : Block 8 9432 [] 4874109933614433722 189 190 :=
  singleCase 8 4874109933614433722 189 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 189) [2, 5, 4, 6] [4, 6, 3, 0, 5, 1, 2, 8, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_190 : Block 8 9432 [] 4874109933614433722 190 191 :=
  singleCase 8 4874109933614433722 190 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 190) [2, 0, 6, 8] [1, 7, 0, 6, 4, 3, 8, 2, 5] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_191 : Block 8 9432 [] 4874109933614433722 191 192 :=
  singleCase 8 4874109933614433722 191 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 191) [2, 0, 6, 8] [1, 7, 0, 6, 4, 3, 8, 2, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_192 : Block 8 9432 [] 4874109933614433722 192 193 :=
  singleCase 8 4874109933614433722 192 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 192) [0, 3, 4, 5, 2, 7] [7, 2, 0, 1, 3, 8, 5, 4, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_193 : Block 8 9432 [] 4874109933614433722 193 194 :=
  singleCase 8 4874109933614433722 193 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 193) [5, 7, 0, 8, 3] [8, 3, 0, 4, 7, 2, 6, 5, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_194 : Block 8 9432 [] 4874109933614433722 194 195 :=
  singleCase 8 4874109933614433722 194 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 194) [4, 7, 0, 8, 6] [8, 5, 0, 6, 7, 1, 4, 3, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_195 : Block 8 9432 [] 4874109933614433722 195 196 :=
  singleCase 8 4874109933614433722 195 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 195) [0, 1, 2, 5, 6] [8, 0, 2, 7, 5, 1, 6, 4, 3] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_196 : Block 8 9432 [] 4874109933614433722 196 197 :=
  singleCase 8 4874109933614433722 196 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 196) [0, 1, 3, 8, 5] [2, 3, 0, 4, 1, 8, 5, 6, 7] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_197 : Block 8 9432 [] 4874109933614433722 197 198 :=
  singleCase 8 4874109933614433722 197 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 197) [0, 4, 1, 2, 7] [7, 8, 0, 3, 1, 2, 4, 5, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_198 : Block 8 9432 [] 4874109933614433722 198 199 :=
  singleCase 8 4874109933614433722 198 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 198) [0, 1, 3, 8, 5] [2, 3, 0, 4, 1, 8, 5, 6, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_199 : Block 8 9432 [] 4874109933614433722 199 200 :=
  singleCase 8 4874109933614433722 199 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 199) [0, 2, 6, 1, 4] [8, 4, 0, 5, 1, 3, 6, 7, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_200 : Block 8 9432 [] 4874109933614433722 200 201 :=
  singleCase 8 4874109933614433722 200 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 200) [4, 1, 2, 6, 5] [3, 2, 5, 0, 6, 4, 7, 8, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_201 : Block 8 9432 [] 4874109933614433722 201 202 :=
  singleCase 8 4874109933614433722 201 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 201) [0, 2, 4, 5, 6] [3, 4, 0, 6, 8, 2, 1, 5, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_202 : Block 8 9432 [] 4874109933614433722 202 203 :=
  singleCase 8 4874109933614433722 202 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 202) [2, 0, 4, 6] [3, 4, 0, 5, 2, 8, 7, 6, 1] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_203 : Block 8 9432 [] 4874109933614433722 203 204 :=
  singleCase 8 4874109933614433722 203 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 203) [2, 0, 1, 3, 5, 6] [0, 5, 6, 7, 8, 1, 3, 2, 4] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_204 : Block 8 9432 [] 4874109933614433722 204 205 :=
  singleCase 8 4874109933614433722 204 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 204) [8, 2] [2, 8, 1, 0, 7, 6, 5, 4, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_205 : Block 8 9432 [] 4874109933614433722 205 206 :=
  singleCase 8 4874109933614433722 205 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 205) [0, 2, 4, 5, 6] [3, 4, 0, 6, 8, 2, 1, 5, 7] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_206 : Block 8 9432 [] 4874109933614433722 206 207 :=
  singleCase 8 4874109933614433722 206 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 206) [2, 0, 4, 6] [3, 4, 0, 5, 2, 8, 7, 6, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_207 : Block 8 9432 [] 4874109933614433722 207 208 :=
  singleCase 8 4874109933614433722 207 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 207) [0, 8, 4, 5, 6, 3] [2, 8, 0, 1, 4, 3, 6, 5, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_208 : Block 8 9432 [] 4874109933614433722 208 209 :=
  singleCase 8 4874109933614433722 208 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 208) [1, 3, 6, 8] [2, 4, 6, 0, 8, 5, 1, 7, 3] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_209 : Block 8 9432 [] 4874109933614433722 209 210 :=
  singleCase 8 4874109933614433722 209 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 209) [0, 1, 2, 6, 7] [6, 2, 0, 5, 4, 8, 1, 3, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_210 : Block 8 9432 [] 4874109933614433722 210 211 :=
  singleCase 8 4874109933614433722 210 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 210) [1, 3, 6, 8] [3, 4, 6, 0, 7, 1, 5, 8, 2] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_211 : Block 8 9432 [] 4874109933614433722 211 212 :=
  singleCase 8 4874109933614433722 211 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 211) [0, 3, 4, 3, 8, 0] [8, 1, 0, 7, 6, 5, 3, 4, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_212 : Block 8 9432 [] 4874109933614433722 212 213 :=
  singleCase 8 4874109933614433722 212 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 212) [0, 3, 4, 5, 6, 8] [2, 7, 0, 1, 5, 6, 3, 4, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_213 : Block 8 9432 [] 4874109933614433722 213 214 :=
  singleCase 8 4874109933614433722 213 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 213) [2, 8, 0, 3, 5, 7] [6, 5, 0, 4, 2, 7, 8, 3, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_214 : Block 8 9432 [] 4874109933614433722 214 215 :=
  singleCase 8 4874109933614433722 214 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 214) [0, 2, 5, 6, 7, 4] [8, 3, 0, 1, 5, 4, 7, 6, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_215 : Block 8 9432 [] 4874109933614433722 215 216 :=
  singleCase 8 4874109933614433722 215 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 215) [3, 2, 8] [8, 3, 1, 0, 2, 7, 6, 5, 4] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_216 : Block 8 9432 [] 4874109933614433722 216 217 :=
  singleCase 8 4874109933614433722 216 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 216) [1, 5, 0, 7, 3] [4, 7, 3, 0, 1, 6, 8, 5, 2] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_217 : Block 8 9432 [] 4874109933614433722 217 218 :=
  singleCase 8 4874109933614433722 217 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 217) [0, 1, 4, 8, 2, 6, 7] [6, 4, 1, 0, 2, 5, 3, 7, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_218 : Block 8 9432 [] 4874109933614433722 218 219 :=
  singleCase 8 4874109933614433722 218 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 218) [3, 5, 6, 8] [4, 3, 7, 0, 6, 5, 1, 8, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_219 : Block 8 9432 [] 4874109933614433722 219 220 :=
  singleCase 8 4874109933614433722 219 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 219) [3, 7, 6, 2] [1, 6, 2, 0, 3, 8, 4, 5, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_220 : Block 8 9432 [] 4874109933614433722 220 221 :=
  singleCase 8 4874109933614433722 220 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 220) [2, 1, 3, 8, 6] [7, 5, 8, 0, 3, 2, 4, 6, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_221 : Block 8 9432 [] 4874109933614433722 221 222 :=
  singleCase 8 4874109933614433722 221 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 221) [0, 3, 5, 6] [7, 2, 0, 3, 6, 5, 1, 8, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_222 : Block 8 9432 [] 4874109933614433722 222 223 :=
  singleCase 8 4874109933614433722 222 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 222) [0, 3, 5, 2, 6, 8] [4, 7, 0, 5, 1, 8, 3, 2, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_223 : Block 8 9432 [] 4874109933614433722 223 224 :=
  singleCase 8 4874109933614433722 223 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 223) [0, 1, 7, 3, 6, 8] [1, 8, 6, 0, 3, 5, 2, 7, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_224 : Block 8 9432 [] 4874109933614433722 224 225 :=
  singleCase 8 4874109933614433722 224 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 224) [0, 6, 0] [7, 1, 0, 5, 4, 3, 2, 8, 6] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_225 : Block 8 9432 [] 4874109933614433722 225 226 :=
  singleCase 8 4874109933614433722 225 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 225) [1, 4, 2, 7, 6, 8] [2, 8, 4, 0, 5, 1, 3, 7, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_226 : Block 8 9432 [] 4874109933614433722 226 227 :=
  singleCase 8 4874109933614433722 226 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 226) [1, 5, 2, 3, 8] [2, 7, 5, 0, 4, 1, 6, 8, 3] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_227 : Block 8 9432 [] 4874109933614433722 227 228 :=
  singleCase 8 4874109933614433722 227 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 227) [0, 7, 3, 8, 0] [8, 1, 0, 4, 5, 6, 2, 7, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_228 : Block 8 9432 [] 4874109933614433722 228 229 :=
  singleCase 8 4874109933614433722 228 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 228) [0, 2, 1, 3, 4] [7, 0, 6, 4, 1, 3, 5, 2, 8] (unpack9 635825295953204024633858) (by decide +kernel)) Nv9_635825295953204024633858) (by decide))
theorem Nb9_2_229 : Block 8 9432 [] 4874109933614433722 229 230 :=
  singleCase 8 4874109933614433722 229 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 229) [5, 8, 0, 3] [7, 4, 0, 3, 8, 1, 5, 6, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_230 : Block 8 9432 [] 4874109933614433722 230 231 :=
  singleCase 8 4874109933614433722 230 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 230) [4, 8, 0, 6] [7, 6, 0, 5, 8, 2, 3, 4, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_231 : Block 8 9432 [] 4874109933614433722 231 232 :=
  singleCase 8 4874109933614433722 231 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 231) [0, 2, 6, 5, 4, 7] [8, 2, 0, 1, 6, 7, 4, 5, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_232 : Block 8 9432 [] 4874109933614433722 232 233 :=
  singleCase 8 4874109933614433722 232 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 232) [1, 4, 3, 5, 6] [4, 7, 1, 0, 2, 5, 8, 6, 3] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_233 : Block 8 9432 [] 4874109933614433722 233 234 :=
  singleCase 8 4874109933614433722 233 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 233) [3, 5, 1, 7, 8, 4] [7, 8, 4, 0, 1, 2, 6, 3, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_234 : Block 8 9432 [] 4874109933614433722 234 235 :=
  singleCase 8 4874109933614433722 234 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 234) [1, 3, 4, 0] [0, 2, 6, 4, 7, 1, 5, 8, 3] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_235 : Block 8 9432 [] 4874109933614433722 235 236 :=
  singleCase 8 4874109933614433722 235 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 235) [0, 5, 6, 2, 3, 1] [6, 5, 0, 7, 8, 1, 3, 2, 4] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_236 : Block 8 9432 [] 4874109933614433722 236 237 :=
  singleCase 8 4874109933614433722 236 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 236) [0, 6, 5, 8, 0] [7, 1, 0, 8, 3, 4, 6, 5, 2] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_237 : Block 8 9432 [] 4874109933614433722 237 238 :=
  singleCase 8 4874109933614433722 237 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 237) [1, 7, 3, 8, 6] [2, 5, 3, 0, 7, 4, 1, 8, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_238 : Block 8 9432 [] 4874109933614433722 238 239 :=
  singleCase 8 4874109933614433722 238 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 238) [0, 2, 1, 8, 3, 7] [3, 2, 0, 4, 5, 7, 1, 6, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_239 : Block 8 9432 [] 4874109933614433722 239 240 :=
  singleCase 8 4874109933614433722 239 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 239) [1, 3, 6, 4] [5, 8, 6, 0, 1, 7, 3, 4, 2] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_240 : Block 8 9432 [] 4874109933614433722 240 241 :=
  singleCase 8 4874109933614433722 240 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 240) [0, 1, 5, 6, 7, 3] [1, 2, 0, 5, 6, 3, 7, 4, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_241 : Block 8 9432 [] 4874109933614433722 241 242 :=
  singleCase 8 4874109933614433722 241 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 241) [7, 0, 1, 2, 6] [0, 2, 6, 5, 4, 8, 1, 3, 7] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_242 : Block 8 9432 [] 4874109933614433722 242 243 :=
  singleCase 8 4874109933614433722 242 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 242) [4, 1, 7, 6, 5] [8, 7, 5, 0, 1, 2, 3, 6, 4] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_243 : Block 8 9432 [] 4874109933614433722 243 244 :=
  singleCase 8 4874109933614433722 243 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 243) [1, 5, 6, 4, 3, 8] [8, 5, 2, 0, 1, 7, 4, 3, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_244 : Block 8 9432 [] 4874109933614433722 244 245 :=
  singleCase 8 4874109933614433722 244 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 244) [2, 3, 0, 7, 4, 6] [0, 4, 7, 8, 2, 5, 3, 1, 6] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_2_245 : Block 8 9432 [] 4874109933614433722 245 246 :=
  singleCase 8 4874109933614433722 245 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 245) [3, 0, 8, 5, 6] [7, 2, 0, 8, 5, 6, 4, 3, 1] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_246 : Block 8 9432 [] 4874109933614433722 246 247 :=
  singleCase 8 4874109933614433722 246 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 246) [0, 2, 3, 4, 6, 7] [2, 8, 0, 4, 7, 6, 1, 3, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_247 : Block 8 9432 [] 4874109933614433722 247 248 :=
  singleCase 8 4874109933614433722 247 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 247) [0, 1, 2, 7, 4, 3] [6, 2, 4, 0, 3, 8, 5, 7, 1] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_248 : Block 8 9432 [] 4874109933614433722 248 249 :=
  singleCase 8 4874109933614433722 248 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 248) [4, 0, 8, 2, 6] [1, 5, 0, 6, 2, 8, 3, 4, 7] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_249 : Block 8 9432 [] 4874109933614433722 249 250 :=
  singleCase 8 4874109933614433722 249 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 249) [4, 0, 8, 2, 6] [1, 5, 0, 6, 2, 8, 3, 4, 7] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_250 : Block 8 9432 [] 4874109933614433722 250 251 :=
  singleCase 8 4874109933614433722 250 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 250) [8, 0, 2, 4] [1, 3, 0, 4, 6, 7, 2, 8, 5] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_2_251 : Block 8 9432 [] 4874109933614433722 251 252 :=
  singleCase 8 4874109933614433722 251 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 251) [8, 0, 2, 4] [1, 3, 0, 4, 6, 7, 2, 8, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_2_252 : Block 8 9432 [] 4874109933614433722 252 253 :=
  singleCase 8 4874109933614433722 252 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 252) [6, 0, 3, 2] [3, 1, 6, 0, 2, 7, 5, 4, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_253 : Block 8 9432 [] 4874109933614433722 253 254 :=
  singleCase 8 4874109933614433722 253 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 253) [5, 4] [8, 2, 3, 0, 7, 6, 4, 5, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_2_254 : Block 8 9432 [] 4874109933614433722 254 255 :=
  singleCase 8 4874109933614433722 254 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 254) [0, 5, 1, 2, 3, 8, 7] [3, 5, 1, 0, 2, 4, 6, 8, 7] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_2_255 : Block 8 9432 [] 4874109933614433722 255 256 :=
  singleCase 8 4874109933614433722 255 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4874109933614433722) 255) [1, 3, 6, 4] [5, 8, 6, 0, 1, 7, 3, 4, 2] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nrow9_2 : Block 8 9432 [] 4874109933614433722 0 256 :=
  (merge (merge (merge (merge (merge (merge (merge (merge Nb9_2_0 Nb9_2_1) (merge Nb9_2_2 Nb9_2_3)) (merge (merge Nb9_2_4 Nb9_2_5) (merge Nb9_2_6 Nb9_2_7))) (merge (merge (merge Nb9_2_8 Nb9_2_9) (merge Nb9_2_10 Nb9_2_11)) (merge (merge Nb9_2_12 Nb9_2_13) (merge Nb9_2_14 Nb9_2_15)))) (merge (merge (merge (merge Nb9_2_16 Nb9_2_17) (merge Nb9_2_18 Nb9_2_19)) (merge (merge Nb9_2_20 Nb9_2_21) (merge Nb9_2_22 Nb9_2_23))) (merge (merge (merge Nb9_2_24 Nb9_2_25) (merge Nb9_2_26 Nb9_2_27)) (merge (merge Nb9_2_28 Nb9_2_29) (merge Nb9_2_30 Nb9_2_31))))) (merge (merge (merge (merge (merge Nb9_2_32 Nb9_2_33) (merge Nb9_2_34 Nb9_2_35)) (merge (merge Nb9_2_36 Nb9_2_37) (merge Nb9_2_38 Nb9_2_39))) (merge (merge (merge Nb9_2_40 Nb9_2_41) (merge Nb9_2_42 Nb9_2_43)) (merge (merge Nb9_2_44 Nb9_2_45) (merge Nb9_2_46 Nb9_2_47)))) (merge (merge (merge (merge Nb9_2_48 Nb9_2_49) (merge Nb9_2_50 Nb9_2_51)) (merge (merge Nb9_2_52 Nb9_2_53) (merge Nb9_2_54 Nb9_2_55))) (merge (merge (merge Nb9_2_56 Nb9_2_57) (merge Nb9_2_58 Nb9_2_59)) (merge (merge Nb9_2_60 Nb9_2_61) (merge Nb9_2_62 Nb9_2_63)))))) (merge (merge (merge (merge (merge (merge Nb9_2_64 Nb9_2_65) (merge Nb9_2_66 Nb9_2_67)) (merge (merge Nb9_2_68 Nb9_2_69) (merge Nb9_2_70 Nb9_2_71))) (merge (merge (merge Nb9_2_72 Nb9_2_73) (merge Nb9_2_74 Nb9_2_75)) (merge (merge Nb9_2_76 Nb9_2_77) (merge Nb9_2_78 Nb9_2_79)))) (merge (merge (merge (merge Nb9_2_80 Nb9_2_81) (merge Nb9_2_82 Nb9_2_83)) (merge (merge Nb9_2_84 Nb9_2_85) (merge Nb9_2_86 Nb9_2_87))) (merge (merge (merge Nb9_2_88 Nb9_2_89) (merge Nb9_2_90 Nb9_2_91)) (merge (merge Nb9_2_92 Nb9_2_93) (merge Nb9_2_94 Nb9_2_95))))) (merge (merge (merge (merge (merge Nb9_2_96 Nb9_2_97) (merge Nb9_2_98 Nb9_2_99)) (merge (merge Nb9_2_100 Nb9_2_101) (merge Nb9_2_102 Nb9_2_103))) (merge (merge (merge Nb9_2_104 Nb9_2_105) (merge Nb9_2_106 Nb9_2_107)) (merge (merge Nb9_2_108 Nb9_2_109) (merge Nb9_2_110 Nb9_2_111)))) (merge (merge (merge (merge Nb9_2_112 Nb9_2_113) (merge Nb9_2_114 Nb9_2_115)) (merge (merge Nb9_2_116 Nb9_2_117) (merge Nb9_2_118 Nb9_2_119))) (merge (merge (merge Nb9_2_120 Nb9_2_121) (merge Nb9_2_122 Nb9_2_123)) (merge (merge Nb9_2_124 Nb9_2_125) (merge Nb9_2_126 Nb9_2_127))))))) (merge (merge (merge (merge (merge (merge (merge Nb9_2_128 Nb9_2_129) (merge Nb9_2_130 Nb9_2_131)) (merge (merge Nb9_2_132 Nb9_2_133) (merge Nb9_2_134 Nb9_2_135))) (merge (merge (merge Nb9_2_136 Nb9_2_137) (merge Nb9_2_138 Nb9_2_139)) (merge (merge Nb9_2_140 Nb9_2_141) (merge Nb9_2_142 Nb9_2_143)))) (merge (merge (merge (merge Nb9_2_144 Nb9_2_145) (merge Nb9_2_146 Nb9_2_147)) (merge (merge Nb9_2_148 Nb9_2_149) (merge Nb9_2_150 Nb9_2_151))) (merge (merge (merge Nb9_2_152 Nb9_2_153) (merge Nb9_2_154 Nb9_2_155)) (merge (merge Nb9_2_156 Nb9_2_157) (merge Nb9_2_158 Nb9_2_159))))) (merge (merge (merge (merge (merge Nb9_2_160 Nb9_2_161) (merge Nb9_2_162 Nb9_2_163)) (merge (merge Nb9_2_164 Nb9_2_165) (merge Nb9_2_166 Nb9_2_167))) (merge (merge (merge Nb9_2_168 Nb9_2_169) (merge Nb9_2_170 Nb9_2_171)) (merge (merge Nb9_2_172 Nb9_2_173) (merge Nb9_2_174 Nb9_2_175)))) (merge (merge (merge (merge Nb9_2_176 Nb9_2_177) (merge Nb9_2_178 Nb9_2_179)) (merge (merge Nb9_2_180 Nb9_2_181) (merge Nb9_2_182 Nb9_2_183))) (merge (merge (merge Nb9_2_184 Nb9_2_185) (merge Nb9_2_186 Nb9_2_187)) (merge (merge Nb9_2_188 Nb9_2_189) (merge Nb9_2_190 Nb9_2_191)))))) (merge (merge (merge (merge (merge (merge Nb9_2_192 Nb9_2_193) (merge Nb9_2_194 Nb9_2_195)) (merge (merge Nb9_2_196 Nb9_2_197) (merge Nb9_2_198 Nb9_2_199))) (merge (merge (merge Nb9_2_200 Nb9_2_201) (merge Nb9_2_202 Nb9_2_203)) (merge (merge Nb9_2_204 Nb9_2_205) (merge Nb9_2_206 Nb9_2_207)))) (merge (merge (merge (merge Nb9_2_208 Nb9_2_209) (merge Nb9_2_210 Nb9_2_211)) (merge (merge Nb9_2_212 Nb9_2_213) (merge Nb9_2_214 Nb9_2_215))) (merge (merge (merge Nb9_2_216 Nb9_2_217) (merge Nb9_2_218 Nb9_2_219)) (merge (merge Nb9_2_220 Nb9_2_221) (merge Nb9_2_222 Nb9_2_223))))) (merge (merge (merge (merge (merge Nb9_2_224 Nb9_2_225) (merge Nb9_2_226 Nb9_2_227)) (merge (merge Nb9_2_228 Nb9_2_229) (merge Nb9_2_230 Nb9_2_231))) (merge (merge (merge Nb9_2_232 Nb9_2_233) (merge Nb9_2_234 Nb9_2_235)) (merge (merge Nb9_2_236 Nb9_2_237) (merge Nb9_2_238 Nb9_2_239)))) (merge (merge (merge (merge Nb9_2_240 Nb9_2_241) (merge Nb9_2_242 Nb9_2_243)) (merge (merge Nb9_2_244 Nb9_2_245) (merge Nb9_2_246 Nb9_2_247))) (merge (merge (merge Nb9_2_248 Nb9_2_249) (merge Nb9_2_250 Nb9_2_251)) (merge (merge Nb9_2_252 Nb9_2_253) (merge Nb9_2_254 Nb9_2_255))))))))
end NineCeiling
