module
public import NineCeiling.Eight.Values
public import NineCeiling.Eight.Values8_0
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 0 from order 7.
theorem Eb8_0_0 : Block 7 3256 [] 10222331776077090 0 1 :=
  singleCase 7 10222331776077090 0 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 0) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351470080) (by decide +kernel)) Ev8_5233833869351470080) (by decide))
theorem Eb8_0_1 : Block 7 3256 [] 10222331776077090 1 2 :=
  singleCase 7 10222331776077090 1 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 1) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_2 : Block 7 3256 [] 10222331776077090 2 3 :=
  singleCase 7 10222331776077090 2 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 2) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351535620) (by decide +kernel)) Ev8_5233833869351535620) (by decide))
theorem Eb8_0_3 : Block 7 3256 [] 10222331776077090 3 4 :=
  singleCase 7 10222331776077090 3 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 3) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_4 : Block 7 3256 [] 10222331776077090 4 5 :=
  singleCase 7 10222331776077090 4 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 4) [] [0, 7, 3, 2, 4, 5, 6, 1] (unpack 5233833869351535620) (by decide +kernel)) Ev8_5233833869351535620) (by decide))
theorem Eb8_0_5 : Block 7 3256 [] 10222331776077090 5 6 :=
  singleCase 7 10222331776077090 5 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 5) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_6 : Block 7 3256 [] 10222331776077090 6 7 :=
  singleCase 7 10222331776077090 6 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 6) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869368312844) (by decide +kernel)) Ev8_5233833869368312844) (by decide))
theorem Eb8_0_7 : Block 7 3256 [] 10222331776077090 7 8 :=
  singleCase 7 10222331776077090 7 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 7) [0, 1, 7] [7, 3, 1, 6, 0, 2, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_8 : Block 7 3256 [] 10222331776077090 8 9 :=
  singleCase 7 10222331776077090 8 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 8) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233833869351535620) (by decide +kernel)) Ev8_5233833869351535620) (by decide))
theorem Eb8_0_9 : Block 7 3256 [] 10222331776077090 9 10 :=
  singleCase 7 10222331776077090 9 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 9) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_10 : Block 7 3256 [] 10222331776077090 10 11 :=
  singleCase 7 10222331776077090 10 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 10) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233833869368312844) (by decide +kernel)) Ev8_5233833869368312844) (by decide))
theorem Eb8_0_11 : Block 7 3256 [] 10222331776077090 11 12 :=
  singleCase 7 10222331776077090 11 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 11) [0, 1, 5] [5, 4, 1, 6, 0, 2, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_12 : Block 7 3256 [] 10222331776077090 12 13 :=
  singleCase 7 10222331776077090 12 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 12) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869368312844) (by decide +kernel)) Ev8_5233833869368312844) (by decide))
theorem Eb8_0_13 : Block 7 3256 [] 10222331776077090 13 14 :=
  singleCase 7 10222331776077090 13 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 13) [0, 1, 0, 5, 7] [2, 0, 1, 3, 4, 5, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_14 : Block 7 3256 [] 10222331776077090 14 15 :=
  singleCase 7 10222331776077090 14 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 14) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833873663280156) (by decide +kernel)) Ev8_5233833873663280156) (by decide))
theorem Eb8_0_15 : Block 7 3256 [] 10222331776077090 15 16 :=
  singleCase 7 10222331776077090 15 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 15) [0, 1, 3, 7] [2, 0, 1, 4, 7, 3, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_16 : Block 7 3256 [] 10222331776077090 16 17 :=
  singleCase 7 10222331776077090 16 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 16) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_17 : Block 7 3256 [] 10222331776077090 17 18 :=
  singleCase 7 10222331776077090 17 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 17) [0, 1, 0, 4, 7] [7, 6, 3, 4, 5, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_18 : Block 7 3256 [] 10222331776077090 18 19 :=
  singleCase 7 10222331776077090 18 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 18) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_19 : Block 7 3256 [] 10222331776077090 19 20 :=
  singleCase 7 10222331776077090 19 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 19) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_20 : Block 7 3256 [] 10222331776077090 20 21 :=
  singleCase 7 10222331776077090 20 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 20) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_21 : Block 7 3256 [] 10222331776077090 21 22 :=
  singleCase 7 10222331776077090 21 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 21) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_22 : Block 7 3256 [] 10222331776077090 22 23 :=
  singleCase 7 10222331776077090 22 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 22) [0, 1, 5, 0, 7] [4, 0, 5, 3, 2, 1, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_23 : Block 7 3256 [] 10222331776077090 23 24 :=
  singleCase 7 10222331776077090 23 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 23) [2, 1, 3, 7] [0, 5, 4, 7, 1, 2, 6, 3] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_24 : Block 7 3256 [] 10222331776077090 24 25 :=
  singleCase 7 10222331776077090 24 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 24) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_25 : Block 7 3256 [] 10222331776077090 25 26 :=
  singleCase 7 10222331776077090 25 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 25) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_26 : Block 7 3256 [] 10222331776077090 26 27 :=
  singleCase 7 10222331776077090 26 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 26) [0, 1, 5] [1, 2, 5, 6, 0, 4, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_27 : Block 7 3256 [] 10222331776077090 27 28 :=
  singleCase 7 10222331776077090 27 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 27) [1, 0, 3, 5, 7, 2] [3, 6, 7, 1, 2, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_28 : Block 7 3256 [] 10222331776077090 28 29 :=
  singleCase 7 10222331776077090 28 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 28) [0, 5, 7] [7, 3, 5, 6, 0, 4, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_29 : Block 7 3256 [] 10222331776077090 29 30 :=
  singleCase 7 10222331776077090 29 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 29) [3, 0, 1, 6] [7, 4, 3, 0, 6, 1, 5, 2] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_30 : Block 7 3256 [] 10222331776077090 30 31 :=
  singleCase 7 10222331776077090 30 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 30) [0, 5, 2, 1] [4, 0, 5, 3, 1, 2, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_31 : Block 7 3256 [] 10222331776077090 31 32 :=
  singleCase 7 10222331776077090 31 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 31) [0, 1, 4, 3, 7] [3, 6, 7, 5, 4, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_32 : Block 7 3256 [] 10222331776077090 32 33 :=
  singleCase 7 10222331776077090 32 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 32) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5234115344328180800) (by decide +kernel)) Ev8_5234115344328180800) (by decide))
theorem Eb8_0_33 : Block 7 3256 [] 10222331776077090 33 34 :=
  singleCase 7 10222331776077090 33 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 33) [0, 1] [1, 0, 2, 3, 4, 5, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_34 : Block 7 3256 [] 10222331776077090 34 35 :=
  singleCase 7 10222331776077090 34 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 34) [2, 0, 3, 7] [1, 2, 0, 4, 7, 3, 6, 5] (unpack 5233833869351535620) (by decide +kernel)) Ev8_5233833869351535620) (by decide))
theorem Eb8_0_35 : Block 7 3256 [] 10222331776077090 35 36 :=
  singleCase 7 10222331776077090 35 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 35) [0, 3, 5, 7, 3] [1, 0, 2, 4, 7, 3, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_36 : Block 7 3256 [] 10222331776077090 36 37 :=
  singleCase 7 10222331776077090 36 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 36) [2, 1, 3, 0] [7, 3, 0, 1, 4, 5, 6, 2] (unpack 5233833869351535620) (by decide +kernel)) Ev8_5233833869351535620) (by decide))
theorem Eb8_0_37 : Block 7 3256 [] 10222331776077090 37 38 :=
  singleCase 7 10222331776077090 37 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 37) [3, 7, 4, 5] [0, 1, 2, 7, 5, 4, 6, 3] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_38 : Block 7 3256 [] 10222331776077090 38 39 :=
  singleCase 7 10222331776077090 38 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 38) [2, 1, 4, 5] [0, 2, 1, 3, 5, 4, 6, 7] (unpack 5233833869368312844) (by decide +kernel)) Ev8_5233833869368312844) (by decide))
theorem Eb8_0_39 : Block 7 3256 [] 10222331776077090 39 40 :=
  singleCase 7 10222331776077090 39 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 39) [0, 1, 7] [5, 4, 2, 6, 0, 1, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_40 : Block 7 3256 [] 10222331776077090 40 41 :=
  singleCase 7 10222331776077090 40 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 40) [2, 1, 4, 0] [5, 4, 0, 1, 3, 7, 6, 2] (unpack 5233833869351535620) (by decide +kernel)) Ev8_5233833869351535620) (by decide))
theorem Eb8_0_41 : Block 7 3256 [] 10222331776077090 41 42 :=
  singleCase 7 10222331776077090 41 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 41) [3, 7, 4, 5] [0, 1, 2, 5, 7, 3, 6, 4] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_42 : Block 7 3256 [] 10222331776077090 42 43 :=
  singleCase 7 10222331776077090 42 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 42) [2, 1, 3, 7] [0, 2, 1, 4, 7, 3, 6, 5] (unpack 5233833869368312844) (by decide +kernel)) Ev8_5233833869368312844) (by decide))
theorem Eb8_0_43 : Block 7 3256 [] 10222331776077090 43 44 :=
  singleCase 7 10222331776077090 43 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 43) [0, 1, 5] [7, 3, 2, 6, 0, 1, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_44 : Block 7 3256 [] 10222331776077090 44 45 :=
  singleCase 7 10222331776077090 44 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 44) [2, 1, 3, 7] [0, 5, 4, 7, 1, 2, 6, 3] (unpack 5233833869368312844) (by decide +kernel)) Ev8_5233833869368312844) (by decide))
theorem Eb8_0_45 : Block 7 3256 [] 10222331776077090 45 46 :=
  singleCase 7 10222331776077090 45 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 45) [0, 1, 5, 7] [2, 0, 1, 3, 4, 5, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_46 : Block 7 3256 [] 10222331776077090 46 47 :=
  singleCase 7 10222331776077090 46 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 46) [1, 2, 1, 5, 7] [0, 2, 1, 3, 4, 5, 6, 7] (unpack 5233833873663280156) (by decide +kernel)) Ev8_5233833873663280156) (by decide))
theorem Eb8_0_47 : Block 7 3256 [] 10222331776077090 47 48 :=
  singleCase 7 10222331776077090 47 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 47) [3, 0, 1, 7] [2, 0, 1, 4, 7, 3, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_48 : Block 7 3256 [] 10222331776077090 48 49 :=
  singleCase 7 10222331776077090 48 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 48) [0, 5] [5, 0, 4, 3, 2, 1, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_49 : Block 7 3256 [] 10222331776077090 49 50 :=
  singleCase 7 10222331776077090 49 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 49) [1, 0, 2, 4, 7] [0, 1, 5, 3, 2, 4, 6, 7] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_50 : Block 7 3256 [] 10222331776077090 50 51 :=
  singleCase 7 10222331776077090 50 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 50) [2, 1, 3, 7] [0, 5, 4, 1, 7, 3, 6, 2] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_51 : Block 7 3256 [] 10222331776077090 51 52 :=
  singleCase 7 10222331776077090 51 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 51) [5, 0, 1] [5, 4, 1, 6, 0, 2, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_52 : Block 7 3256 [] 10222331776077090 52 53 :=
  singleCase 7 10222331776077090 52 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 52) [2, 1, 3, 7] [0, 5, 4, 7, 1, 2, 6, 3] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_53 : Block 7 3256 [] 10222331776077090 53 54 :=
  singleCase 7 10222331776077090 53 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 53) [0, 1, 5, 4] [7, 6, 3, 5, 4, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_54 : Block 7 3256 [] 10222331776077090 54 55 :=
  singleCase 7 10222331776077090 54 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 54) [0, 1, 5, 7] [4, 0, 5, 3, 2, 1, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_55 : Block 7 3256 [] 10222331776077090 55 56 :=
  singleCase 7 10222331776077090 55 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 55) [0, 1, 7] [5, 4, 2, 6, 0, 1, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_56 : Block 7 3256 [] 10222331776077090 56 57 :=
  singleCase 7 10222331776077090 56 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 56) [0, 1, 2, 1, 7] [5, 0, 4, 3, 1, 2, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_57 : Block 7 3256 [] 10222331776077090 57 58 :=
  singleCase 7 10222331776077090 57 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 57) [1, 0, 5] [1, 2, 5, 6, 0, 4, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_58 : Block 7 3256 [] 10222331776077090 58 59 :=
  singleCase 7 10222331776077090 58 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 58) [0, 1, 5] [7, 3, 4, 6, 0, 5, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_59 : Block 7 3256 [] 10222331776077090 59 60 :=
  singleCase 7 10222331776077090 59 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 59) [2, 1, 3, 7] [0, 2, 1, 7, 4, 5, 6, 3] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_60 : Block 7 3256 [] 10222331776077090 60 61 :=
  singleCase 7 10222331776077090 60 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 60) [0, 5, 7] [1, 2, 4, 6, 0, 5, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_61 : Block 7 3256 [] 10222331776077090 61 62 :=
  singleCase 7 10222331776077090 61 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 61) [0, 5, 7] [1, 2, 4, 6, 0, 5, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_62 : Block 7 3256 [] 10222331776077090 62 63 :=
  singleCase 7 10222331776077090 62 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 62) [2, 0, 5, 1] [4, 0, 5, 3, 1, 2, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_63 : Block 7 3256 [] 10222331776077090 63 64 :=
  singleCase 7 10222331776077090 63 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 63) [0, 2, 3, 4, 7] [0, 2, 5, 7, 1, 4, 6, 3] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_64 : Block 7 3256 [] 10222331776077090 64 65 :=
  singleCase 7 10222331776077090 64 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 64) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_65 : Block 7 3256 [] 10222331776077090 65 66 :=
  singleCase 7 10222331776077090 65 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 65) [0, 1, 0, 3, 5] [5, 6, 4, 3, 7, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_66 : Block 7 3256 [] 10222331776077090 66 67 :=
  singleCase 7 10222331776077090 66 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 66) [] [0, 7, 3, 2, 4, 5, 6, 1] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_67 : Block 7 3256 [] 10222331776077090 67 68 :=
  singleCase 7 10222331776077090 67 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 67) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_68 : Block 7 3256 [] 10222331776077090 68 69 :=
  singleCase 7 10222331776077090 68 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 68) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_69 : Block 7 3256 [] 10222331776077090 69 70 :=
  singleCase 7 10222331776077090 69 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 69) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_70 : Block 7 3256 [] 10222331776077090 70 71 :=
  singleCase 7 10222331776077090 70 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 70) [0, 1, 7] [1, 2, 7, 6, 0, 3, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_71 : Block 7 3256 [] 10222331776077090 71 72 :=
  singleCase 7 10222331776077090 71 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 71) [1, 0, 4, 5, 2, 7] [4, 6, 5, 1, 2, 3, 0, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_72 : Block 7 3256 [] 10222331776077090 72 73 :=
  singleCase 7 10222331776077090 72 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 72) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_73 : Block 7 3256 [] 10222331776077090 73 74 :=
  singleCase 7 10222331776077090 73 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 73) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_74 : Block 7 3256 [] 10222331776077090 74 75 :=
  singleCase 7 10222331776077090 74 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 74) [0, 1, 5, 7, 0] [3, 0, 7, 4, 2, 1, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_75 : Block 7 3256 [] 10222331776077090 75 76 :=
  singleCase 7 10222331776077090 75 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 75) [2, 1, 4, 5] [0, 7, 3, 5, 1, 2, 6, 4] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_76 : Block 7 3256 [] 10222331776077090 76 77 :=
  singleCase 7 10222331776077090 76 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 76) [0, 5, 7] [5, 4, 7, 6, 0, 3, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_77 : Block 7 3256 [] 10222331776077090 77 78 :=
  singleCase 7 10222331776077090 77 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 77) [3, 7, 4, 5] [0, 1, 2, 5, 7, 3, 6, 4] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_78 : Block 7 3256 [] 10222331776077090 78 79 :=
  singleCase 7 10222331776077090 78 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 78) [0, 7, 2, 1] [3, 0, 7, 4, 1, 2, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_79 : Block 7 3256 [] 10222331776077090 79 80 :=
  singleCase 7 10222331776077090 79 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 79) [0, 1, 3, 4, 5] [4, 6, 5, 7, 3, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_80 : Block 7 3256 [] 10222331776077090 80 81 :=
  singleCase 7 10222331776077090 80 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 80) [0, 1, 3, 5, 0] [1, 6, 2, 7, 3, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_81 : Block 7 3256 [] 10222331776077090 81 82 :=
  singleCase 7 10222331776077090 81 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 81) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5305892562901026210) (by decide +kernel)) Ev8_5305892562901026210) (by decide))
theorem Eb8_0_82 : Block 7 3256 [] 10222331776077090 82 83 :=
  singleCase 7 10222331776077090 82 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 82) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_83 : Block 7 3256 [] 10222331776077090 83 84 :=
  singleCase 7 10222331776077090 83 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 83) [3, 5, 6, 5] [1, 4, 3, 2, 7, 5, 6, 0] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_84 : Block 7 3256 [] 10222331776077090 84 85 :=
  singleCase 7 10222331776077090 84 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 84) [] [0, 7, 3, 2, 4, 5, 6, 1] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_85 : Block 7 3256 [] 10222331776077090 85 86 :=
  singleCase 7 10222331776077090 85 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 85) [1, 4, 6, 1] [7, 1, 5, 3, 4, 2, 6, 0] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_86 : Block 7 3256 [] 10222331776077090 86 87 :=
  singleCase 7 10222331776077090 86 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 86) [2, 0, 5, 6] [1, 3, 2, 0, 6, 5, 7, 4] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_87 : Block 7 3256 [] 10222331776077090 87 88 :=
  singleCase 7 10222331776077090 87 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 87) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5305892562917868974) (by decide +kernel)) Ev8_5305892562917868974) (by decide))
theorem Eb8_0_88 : Block 7 3256 [] 10222331776077090 88 89 :=
  singleCase 7 10222331776077090 88 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 88) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_89 : Block 7 3256 [] 10222331776077090 89 90 :=
  singleCase 7 10222331776077090 89 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 89) [1, 3, 6, 1] [5, 1, 7, 4, 3, 2, 6, 0] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_90 : Block 7 3256 [] 10222331776077090 90 91 :=
  singleCase 7 10222331776077090 90 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 90) [2, 0, 7, 6] [1, 4, 2, 0, 6, 7, 5, 3] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_91 : Block 7 3256 [] 10222331776077090 91 92 :=
  singleCase 7 10222331776077090 91 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 91) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5305892562917868974) (by decide +kernel)) Ev8_5305892562917868974) (by decide))
theorem Eb8_0_92 : Block 7 3256 [] 10222331776077090 92 93 :=
  singleCase 7 10222331776077090 92 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 92) [2, 1, 5, 0, 4, 7] [2, 6, 1, 5, 4, 3, 0, 7] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_93 : Block 7 3256 [] 10222331776077090 93 94 :=
  singleCase 7 10222331776077090 93 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 93) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5305892562917868974) (by decide +kernel)) Ev8_5305892562917868974) (by decide))
theorem Eb8_0_94 : Block 7 3256 [] 10222331776077090 94 95 :=
  singleCase 7 10222331776077090 94 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 94) [0, 2, 1, 5, 3] [2, 6, 1, 3, 7, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_95 : Block 7 3256 [] 10222331776077090 95 96 :=
  singleCase 7 10222331776077090 95 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 95) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5305892567212836286) (by decide +kernel)) Ev8_5305892567212836286) (by decide))
theorem Eb8_0_96 : Block 7 3256 [] 10222331776077090 96 97 :=
  singleCase 7 10222331776077090 96 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 96) [0, 7] [7, 0, 3, 4, 2, 1, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_97 : Block 7 3256 [] 10222331776077090 97 98 :=
  singleCase 7 10222331776077090 97 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 97) [1, 0, 2, 3, 5] [0, 1, 7, 4, 2, 3, 6, 5] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_98 : Block 7 3256 [] 10222331776077090 98 99 :=
  singleCase 7 10222331776077090 98 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 98) [2, 1, 4, 5] [0, 7, 3, 1, 5, 4, 6, 2] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_99 : Block 7 3256 [] 10222331776077090 99 100 :=
  singleCase 7 10222331776077090 99 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 99) [7, 0, 1] [7, 3, 1, 6, 0, 2, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_100 : Block 7 3256 [] 10222331776077090 100 101 :=
  singleCase 7 10222331776077090 100 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 100) [0, 1, 2, 1, 5] [7, 0, 3, 4, 1, 2, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) Ev8_5233833869351470338) (by decide))
theorem Eb8_0_101 : Block 7 3256 [] 10222331776077090 101 102 :=
  singleCase 7 10222331776077090 101 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 101) [1, 0, 7] [1, 2, 7, 6, 0, 3, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_102 : Block 7 3256 [] 10222331776077090 102 103 :=
  singleCase 7 10222331776077090 102 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 102) [0, 1, 7] [5, 4, 3, 6, 0, 7, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_103 : Block 7 3256 [] 10222331776077090 103 104 :=
  singleCase 7 10222331776077090 103 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 103) [2, 1, 4, 5] [0, 2, 1, 5, 3, 7, 6, 4] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_104 : Block 7 3256 [] 10222331776077090 104 105 :=
  singleCase 7 10222331776077090 104 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 104) [2, 1, 4, 5] [0, 7, 3, 5, 1, 2, 6, 4] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_105 : Block 7 3256 [] 10222331776077090 105 106 :=
  singleCase 7 10222331776077090 105 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 105) [0, 1, 7, 3] [5, 6, 4, 7, 3, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_106 : Block 7 3256 [] 10222331776077090 106 107 :=
  singleCase 7 10222331776077090 106 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 106) [0, 1, 5, 7] [3, 0, 7, 4, 2, 1, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_107 : Block 7 3256 [] 10222331776077090 107 108 :=
  singleCase 7 10222331776077090 107 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 107) [0, 1, 5] [7, 3, 2, 6, 0, 1, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_108 : Block 7 3256 [] 10222331776077090 108 109 :=
  singleCase 7 10222331776077090 108 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 108) [0, 5, 7] [1, 2, 3, 6, 0, 7, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) Ev8_5233833869368247562) (by decide))
theorem Eb8_0_109 : Block 7 3256 [] 10222331776077090 109 110 :=
  singleCase 7 10222331776077090 109 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 109) [0, 5, 7] [1, 2, 3, 6, 0, 7, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_110 : Block 7 3256 [] 10222331776077090 110 111 :=
  singleCase 7 10222331776077090 110 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 110) [2, 0, 7, 1] [3, 0, 7, 4, 1, 2, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_111 : Block 7 3256 [] 10222331776077090 111 112 :=
  singleCase 7 10222331776077090 111 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 111) [0, 2, 3, 4, 5] [0, 2, 7, 5, 1, 3, 6, 4] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_112 : Block 7 3256 [] 10222331776077090 112 113 :=
  singleCase 7 10222331776077090 112 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 112) [1, 3, 4, 7, 0] [0, 4, 3, 2, 5, 7, 6, 1] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_113 : Block 7 3256 [] 10222331776077090 113 114 :=
  singleCase 7 10222331776077090 113 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 113) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5306174037877736930) (by decide +kernel)) Ev8_5306174037877736930) (by decide))
theorem Eb8_0_114 : Block 7 3256 [] 10222331776077090 114 115 :=
  singleCase 7 10222331776077090 114 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 114) [0, 5, 7, 3] [1, 6, 2, 3, 7, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) Ev8_5233833869351535878) (by decide))
theorem Eb8_0_115 : Block 7 3256 [] 10222331776077090 115 116 :=
  singleCase 7 10222331776077090 115 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 115) [0, 3, 5, 1] [1, 4, 3, 2, 7, 5, 0, 6] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_116 : Block 7 3256 [] 10222331776077090 116 117 :=
  singleCase 7 10222331776077090 116 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 116) [5, 0, 7] [5, 4, 7, 6, 0, 3, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_117 : Block 7 3256 [] 10222331776077090 117 118 :=
  singleCase 7 10222331776077090 117 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 117) [0, 1, 4, 7] [7, 1, 5, 3, 4, 2, 0, 6] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_118 : Block 7 3256 [] 10222331776077090 118 119 :=
  singleCase 7 10222331776077090 118 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 118) [0, 1, 7] [5, 4, 3, 6, 0, 7, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_119 : Block 7 3256 [] 10222331776077090 119 120 :=
  singleCase 7 10222331776077090 119 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 119) [2, 1, 5] [6, 2, 1, 3, 4, 5, 0, 7] (unpack 5305892562917868974) (by decide +kernel)) Ev8_5305892562917868974) (by decide))
theorem Eb8_0_120 : Block 7 3256 [] 10222331776077090 120 121 :=
  singleCase 7 10222331776077090 120 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 120) [7, 0, 5] [7, 3, 5, 6, 0, 4, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_121 : Block 7 3256 [] 10222331776077090 121 122 :=
  singleCase 7 10222331776077090 121 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 121) [0, 1, 3, 5] [5, 1, 7, 4, 3, 2, 0, 6] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_122 : Block 7 3256 [] 10222331776077090 122 123 :=
  singleCase 7 10222331776077090 122 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 122) [0, 1, 5] [7, 3, 4, 6, 0, 5, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) Ev8_5233834968863163686) (by decide))
theorem Eb8_0_123 : Block 7 3256 [] 10222331776077090 123 124 :=
  singleCase 7 10222331776077090 123 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 123) [2, 1, 7] [6, 2, 1, 4, 3, 7, 0, 5] (unpack 5305892562917868974) (by decide +kernel)) Ev8_5305892562917868974) (by decide))
theorem Eb8_0_124 : Block 7 3256 [] 10222331776077090 124 125 :=
  singleCase 7 10222331776077090 124 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 124) [2, 1, 3, 7] [0, 3, 7, 1, 4, 5, 6, 2] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_125 : Block 7 3256 [] 10222331776077090 125 126 :=
  singleCase 7 10222331776077090 125 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 125) [1, 3, 2] [3, 0, 1, 2, 7, 4, 5, 6] (unpack 5305892562917868974) (by decide +kernel)) Ev8_5305892562917868974) (by decide))
theorem Eb8_0_126 : Block 7 3256 [] 10222331776077090 126 127 :=
  singleCase 7 10222331776077090 126 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 126) [0, 2, 1, 3, 4] [0, 3, 5, 1, 7, 4, 6, 2] (unpack 5233834968879875370) (by decide +kernel)) Ev8_5233834968879875370) (by decide))
theorem Eb8_0_127 : Block 7 3256 [] 10222331776077090 127 128 :=
  singleCase 7 10222331776077090 127 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 127) [1, 5, 7] [6, 1, 2, 3, 4, 5, 0, 7] (unpack 5305892567212836286) (by decide +kernel)) Ev8_5305892567212836286) (by decide))
theorem Erow8_0 : Block 7 3256 [] 10222331776077090 0 128 :=
  (merge (merge (merge (merge (merge (merge (merge Eb8_0_0 Eb8_0_1) (merge Eb8_0_2 Eb8_0_3)) (merge (merge Eb8_0_4 Eb8_0_5) (merge Eb8_0_6 Eb8_0_7))) (merge (merge (merge Eb8_0_8 Eb8_0_9) (merge Eb8_0_10 Eb8_0_11)) (merge (merge Eb8_0_12 Eb8_0_13) (merge Eb8_0_14 Eb8_0_15)))) (merge (merge (merge (merge Eb8_0_16 Eb8_0_17) (merge Eb8_0_18 Eb8_0_19)) (merge (merge Eb8_0_20 Eb8_0_21) (merge Eb8_0_22 Eb8_0_23))) (merge (merge (merge Eb8_0_24 Eb8_0_25) (merge Eb8_0_26 Eb8_0_27)) (merge (merge Eb8_0_28 Eb8_0_29) (merge Eb8_0_30 Eb8_0_31))))) (merge (merge (merge (merge (merge Eb8_0_32 Eb8_0_33) (merge Eb8_0_34 Eb8_0_35)) (merge (merge Eb8_0_36 Eb8_0_37) (merge Eb8_0_38 Eb8_0_39))) (merge (merge (merge Eb8_0_40 Eb8_0_41) (merge Eb8_0_42 Eb8_0_43)) (merge (merge Eb8_0_44 Eb8_0_45) (merge Eb8_0_46 Eb8_0_47)))) (merge (merge (merge (merge Eb8_0_48 Eb8_0_49) (merge Eb8_0_50 Eb8_0_51)) (merge (merge Eb8_0_52 Eb8_0_53) (merge Eb8_0_54 Eb8_0_55))) (merge (merge (merge Eb8_0_56 Eb8_0_57) (merge Eb8_0_58 Eb8_0_59)) (merge (merge Eb8_0_60 Eb8_0_61) (merge Eb8_0_62 Eb8_0_63)))))) (merge (merge (merge (merge (merge (merge Eb8_0_64 Eb8_0_65) (merge Eb8_0_66 Eb8_0_67)) (merge (merge Eb8_0_68 Eb8_0_69) (merge Eb8_0_70 Eb8_0_71))) (merge (merge (merge Eb8_0_72 Eb8_0_73) (merge Eb8_0_74 Eb8_0_75)) (merge (merge Eb8_0_76 Eb8_0_77) (merge Eb8_0_78 Eb8_0_79)))) (merge (merge (merge (merge Eb8_0_80 Eb8_0_81) (merge Eb8_0_82 Eb8_0_83)) (merge (merge Eb8_0_84 Eb8_0_85) (merge Eb8_0_86 Eb8_0_87))) (merge (merge (merge Eb8_0_88 Eb8_0_89) (merge Eb8_0_90 Eb8_0_91)) (merge (merge Eb8_0_92 Eb8_0_93) (merge Eb8_0_94 Eb8_0_95))))) (merge (merge (merge (merge (merge Eb8_0_96 Eb8_0_97) (merge Eb8_0_98 Eb8_0_99)) (merge (merge Eb8_0_100 Eb8_0_101) (merge Eb8_0_102 Eb8_0_103))) (merge (merge (merge Eb8_0_104 Eb8_0_105) (merge Eb8_0_106 Eb8_0_107)) (merge (merge Eb8_0_108 Eb8_0_109) (merge Eb8_0_110 Eb8_0_111)))) (merge (merge (merge (merge Eb8_0_112 Eb8_0_113) (merge Eb8_0_114 Eb8_0_115)) (merge (merge Eb8_0_116 Eb8_0_117) (merge Eb8_0_118 Eb8_0_119))) (merge (merge (merge Eb8_0_120 Eb8_0_121) (merge Eb8_0_122 Eb8_0_123)) (merge (merge Eb8_0_124 Eb8_0_125) (merge Eb8_0_126 Eb8_0_127)))))))
end NineCeiling
