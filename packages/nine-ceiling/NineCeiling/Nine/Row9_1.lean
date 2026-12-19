module
public import NineCeiling.Nine.Values
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 1 from order 8.
theorem Nb9_1_0 : Block 8 9432 [] 4802052335281603886 0 1 :=
  singleCase 8 4802052335281603886 0 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 0) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562917096258320384) (by decide +kernel)) Nv9_626380562917096258320384) (by decide))
theorem Nb9_1_1 : Block 8 9432 [] 4802052335281603886 1 2 :=
  singleCase 8 4802052335281603886 1 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 1) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562917096258320898) (by decide +kernel)) Nv9_626380562917096258320898) (by decide))
theorem Nb9_1_2 : Block 8 9432 [] 4802052335281603886 2 3 :=
  singleCase 8 4802052335281603886 2 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 2) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562917096258582532) (by decide +kernel)) Nv9_626380562917096258582532) (by decide))
theorem Nb9_1_3 : Block 8 9432 [] 4802052335281603886 3 4 :=
  singleCase 8 4802052335281603886 3 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 3) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_4 : Block 8 9432 [] 4802052335281603886 4 5 :=
  singleCase 8 4802052335281603886 4 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 4) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562917096258320898) (by decide +kernel)) Nv9_626380562917096258320898) (by decide))
theorem Nb9_1_5 : Block 8 9432 [] 4802052335281603886 5 6 :=
  singleCase 8 4802052335281603886 5 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 5) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562917096392538634) (by decide +kernel)) Nv9_626380562917096392538634) (by decide))
theorem Nb9_1_6 : Block 8 9432 [] 4802052335281603886 6 7 :=
  singleCase 8 4802052335281603886 6 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 6) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562917096392800268) (by decide +kernel)) Nv9_626380562917096392800268) (by decide))
theorem Nb9_1_7 : Block 8 9432 [] 4802052335281603886 7 8 :=
  singleCase 8 4802052335281603886 7 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 7) [1, 3, 5, 6, 2, 8, 0] [5, 8, 0, 1, 6, 4, 3, 7, 2] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_8 : Block 8 9432 [] 4802052335281603886 8 9 :=
  singleCase 8 4802052335281603886 8 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 8) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562917096258582532) (by decide +kernel)) Nv9_626380562917096258582532) (by decide))
theorem Nb9_1_9 : Block 8 9432 [] 4802052335281603886 9 10 :=
  singleCase 8 4802052335281603886 9 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 9) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562917096392800268) (by decide +kernel)) Nv9_626380562917096392800268) (by decide))
theorem Nb9_1_10 : Block 8 9432 [] 4802052335281603886 10 11 :=
  singleCase 8 4802052335281603886 10 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 10) [1, 4, 5, 2, 7] [2, 5, 8, 0, 1, 3, 7, 6, 4] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_11 : Block 8 9432 [] 4802052335281603886 11 12 :=
  singleCase 8 4802052335281603886 11 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 11) [1, 3, 6, 5] [0, 3, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_12 : Block 8 9432 [] 4802052335281603886 12 13 :=
  singleCase 8 4802052335281603886 12 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 12) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_13 : Block 8 9432 [] 4802052335281603886 13 14 :=
  singleCase 8 4802052335281603886 13 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 13) [3, 1, 8, 7, 4, 5, 0] [8, 5, 0, 3, 7, 2, 1, 6, 4] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_14 : Block 8 9432 [] 4802052335281603886 14 15 :=
  singleCase 8 4802052335281603886 14 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 14) [3, 1, 7, 8] [0, 1, 6, 3, 2, 7, 8, 4, 5] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_15 : Block 8 9432 [] 4802052335281603886 15 16 :=
  singleCase 8 4802052335281603886 15 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 15) [1, 4, 5, 7, 8, 3] [0, 3, 6, 1, 8, 7, 2, 5, 4] (unpack9 626380562917096392800268) (by decide +kernel)) Nv9_626380562917096392800268) (by decide))
theorem Nb9_1_16 : Block 8 9432 [] 4802052335281603886 16 17 :=
  singleCase 8 4802052335281603886 16 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 16) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562952280630409248) (by decide +kernel)) Nv9_626380562952280630409248) (by decide))
theorem Nb9_1_17 : Block 8 9432 [] 4802052335281603886 17 18 :=
  singleCase 8 4802052335281603886 17 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 17) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562952280630409762) (by decide +kernel)) Nv9_626380562952280630409762) (by decide))
theorem Nb9_1_18 : Block 8 9432 [] 4802052335281603886 18 19 :=
  singleCase 8 4802052335281603886 18 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 18) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_1_19 : Block 8 9432 [] 4802052335281603886 19 20 :=
  singleCase 8 4802052335281603886 19 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 19) [1, 4, 6] [6, 7, 4, 0, 3, 1, 5, 2, 8] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_20 : Block 8 9432 [] 4802052335281603886 20 21 :=
  singleCase 8 4802052335281603886 20 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 20) [1, 3, 0, 4, 6] [1, 4, 0, 6, 7, 8, 2, 5, 3] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_21 : Block 8 9432 [] 4802052335281603886 21 22 :=
  singleCase 8 4802052335281603886 21 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 21) [0, 2, 5, 0, 8, 2] [4, 3, 8, 1, 5, 0, 6, 7, 2] (unpack9 626380562952280630409248) (by decide +kernel)) Nv9_626380562952280630409248) (by decide))
theorem Nb9_1_22 : Block 8 9432 [] 4802052335281603886 22 23 :=
  singleCase 8 4802052335281603886 22 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 22) [1, 6, 2, 8, 5, 3] [1, 8, 5, 3, 4, 6, 0, 7, 2] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_23 : Block 8 9432 [] 4802052335281603886 23 24 :=
  singleCase 8 4802052335281603886 23 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 23) [0, 3, 5, 1, 4, 2, 7] [2, 5, 8, 4, 6, 3, 7, 1, 0] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_24 : Block 8 9432 [] 4802052335281603886 24 25 :=
  singleCase 8 4802052335281603886 24 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 24) [2, 5, 0, 7] [2, 0, 6, 1, 8, 7, 3, 4, 5] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_25 : Block 8 9432 [] 4802052335281603886 25 26 :=
  singleCase 8 4802052335281603886 25 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 25) [3, 1, 6, 5, 8] [3, 2, 4, 1, 5, 6, 0, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_26 : Block 8 9432 [] 4802052335281603886 26 27 :=
  singleCase 8 4802052335281603886 26 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 26) [5, 7, 8, 7] [3, 8, 6, 1, 4, 5, 0, 2, 7] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_27 : Block 8 9432 [] 4802052335281603886 27 28 :=
  singleCase 8 4802052335281603886 27 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 27) [3, 1, 0, 4, 5, 7, 8] [3, 2, 1, 5, 0, 4, 6, 8, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_28 : Block 8 9432 [] 4802052335281603886 28 29 :=
  singleCase 8 4802052335281603886 28 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 28) [3, 1, 5, 8] [1, 7, 4, 3, 6, 5, 0, 2, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_29 : Block 8 9432 [] 4802052335281603886 29 30 :=
  singleCase 8 4802052335281603886 29 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 29) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380562952349484104250) (by decide +kernel)) Nv9_626380562952349484104250) (by decide))
theorem Nb9_1_30 : Block 8 9432 [] 4802052335281603886 30 31 :=
  singleCase 8 4802052335281603886 30 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 30) [5, 7, 8, 7] [3, 8, 6, 1, 4, 5, 0, 2, 7] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_31 : Block 8 9432 [] 4802052335281603886 31 32 :=
  singleCase 8 4802052335281603886 31 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 31) [3, 2, 6, 8, 4] [4, 8, 5, 0, 3, 1, 6, 7, 2] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_32 : Block 8 9432 [] 4802052335281603886 32 33 :=
  singleCase 8 4802052335281603886 32 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 32) [3, 1, 7, 8] [0, 1, 6, 3, 2, 7, 8, 4, 5] (unpack9 626380562917096258582532) (by decide +kernel)) Nv9_626380562917096258582532) (by decide))
theorem Nb9_1_33 : Block 8 9432 [] 4802052335281603886 33 34 :=
  singleCase 8 4802052335281603886 33 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 33) [4, 5, 6, 7, 8, 0] [6, 2, 0, 1, 4, 5, 3, 8, 7] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_34 : Block 8 9432 [] 4802052335281603886 34 35 :=
  singleCase 8 4802052335281603886 34 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 34) [3, 2, 6, 8, 4] [6, 7, 5, 0, 1, 3, 4, 8, 2] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_35 : Block 8 9432 [] 4802052335281603886 35 36 :=
  singleCase 8 4802052335281603886 35 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 35) [0, 3, 2, 5, 8] [5, 2, 8, 6, 4, 3, 1, 0, 7] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_1_36 : Block 8 9432 [] 4802052335281603886 36 37 :=
  singleCase 8 4802052335281603886 36 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 36) [5, 6, 7, 8, 0] [6, 8, 0, 3, 5, 4, 1, 2, 7] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_37 : Block 8 9432 [] 4802052335281603886 37 38 :=
  singleCase 8 4802052335281603886 37 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 37) [1, 0, 4, 5, 8] [8, 4, 6, 2, 7, 3, 1, 0, 5] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_1_38 : Block 8 9432 [] 4802052335281603886 38 39 :=
  singleCase 8 4802052335281603886 38 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 38) [3, 0, 4, 1, 5, 8] [4, 7, 0, 1, 5, 6, 3, 2, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_39 : Block 8 9432 [] 4802052335281603886 39 40 :=
  singleCase 8 4802052335281603886 39 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 39) [1, 3, 6, 5] [0, 1, 4, 3, 7, 8, 2, 5, 6] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_40 : Block 8 9432 [] 4802052335281603886 40 41 :=
  singleCase 8 4802052335281603886 40 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 40) [0, 2, 4, 0, 8, 2] [5, 1, 0, 3, 8, 2, 7, 6, 4] (unpack9 626380562917096258582532) (by decide +kernel)) Nv9_626380562917096258582532) (by decide))
theorem Nb9_1_41 : Block 8 9432 [] 4802052335281603886 41 42 :=
  singleCase 8 4802052335281603886 41 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 41) [1, 2, 8, 4, 5, 1] [0, 1, 5, 3, 8, 2, 7, 6, 4] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_42 : Block 8 9432 [] 4802052335281603886 42 43 :=
  singleCase 8 4802052335281603886 42 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 42) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380580931563487541332) (by decide +kernel)) Nv9_626380580931563487541332) (by decide))
theorem Nb9_1_43 : Block 8 9432 [] 4802052335281603886 43 44 :=
  singleCase 8 4802052335281603886 43 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 43) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380580931563487541846) (by decide +kernel)) Nv9_626380580931563487541846) (by decide))
theorem Nb9_1_44 : Block 8 9432 [] 4802052335281603886 44 45 :=
  singleCase 8 4802052335281603886 44 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 44) [3, 1, 7, 8] [0, 3, 2, 1, 6, 5, 4, 8, 7] (unpack9 626380562917096392800268) (by decide +kernel)) Nv9_626380562917096392800268) (by decide))
theorem Nb9_1_45 : Block 8 9432 [] 4802052335281603886 45 46 :=
  singleCase 8 4802052335281603886 45 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 45) [0, 2, 1, 3, 5, 7, 8] [2, 4, 0, 1, 7, 8, 3, 6, 5] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_46 : Block 8 9432 [] 4802052335281603886 46 47 :=
  singleCase 8 4802052335281603886 46 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 46) [3, 0, 7, 8] [1, 0, 6, 3, 2, 7, 8, 4, 5] (unpack9 626380562917096258320898) (by decide +kernel)) Nv9_626380562917096258320898) (by decide))
theorem Nb9_1_47 : Block 8 9432 [] 4802052335281603886 47 48 :=
  singleCase 8 4802052335281603886 47 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 47) [0, 3, 6, 5] [1, 0, 4, 3, 7, 8, 2, 5, 6] (unpack9 626380562917096258320898) (by decide +kernel)) Nv9_626380562917096258320898) (by decide))
theorem Nb9_1_48 : Block 8 9432 [] 4802052335281603886 48 49 :=
  singleCase 8 4802052335281603886 48 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 48) [2, 5, 0, 7] [2, 5, 6, 1, 8, 7, 3, 4, 0] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_49 : Block 8 9432 [] 4802052335281603886 49 50 :=
  singleCase 8 4802052335281603886 49 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 49) [1, 3, 6, 5] [0, 3, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_1_50 : Block 8 9432 [] 4802052335281603886 50 51 :=
  singleCase 8 4802052335281603886 50 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 50) [3, 1, 5, 8] [1, 7, 4, 3, 6, 5, 0, 2, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_51 : Block 8 9432 [] 4802052335281603886 51 52 :=
  singleCase 8 4802052335281603886 51 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 51) [5, 0, 6, 4, 8] [0, 7, 4, 6, 3, 5, 1, 2, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_52 : Block 8 9432 [] 4802052335281603886 52 53 :=
  singleCase 8 4802052335281603886 52 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 52) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_53 : Block 8 9432 [] 4802052335281603886 53 54 :=
  singleCase 8 4802052335281603886 53 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 53) [4, 5, 0, 8, 2, 7] [8, 4, 6, 3, 2, 7, 1, 5, 0] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_54 : Block 8 9432 [] 4802052335281603886 54 55 :=
  singleCase 8 4802052335281603886 54 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 54) [6, 0, 8] [1, 6, 2, 0, 3, 4, 5, 7, 8] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_55 : Block 8 9432 [] 4802052335281603886 55 56 :=
  singleCase 8 4802052335281603886 55 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 55) [0, 3, 5, 1] [3, 7, 1, 6, 0, 5, 4, 2, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_56 : Block 8 9432 [] 4802052335281603886 56 57 :=
  singleCase 8 4802052335281603886 56 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 56) [0, 2, 4, 0, 8, 2] [0, 3, 8, 1, 5, 4, 6, 7, 2] (unpack9 626380562952349484104250) (by decide +kernel)) Nv9_626380562952349484104250) (by decide))
theorem Nb9_1_57 : Block 8 9432 [] 4802052335281603886 57 58 :=
  singleCase 8 4802052335281603886 57 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 57) [1, 6, 2, 8, 5, 3] [1, 8, 5, 3, 4, 6, 0, 7, 2] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_58 : Block 8 9432 [] 4802052335281603886 58 59 :=
  singleCase 8 4802052335281603886 58 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 58) [1, 3, 6, 5] [0, 3, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380562952280630409762) (by decide +kernel)) Nv9_626380562952280630409762) (by decide))
theorem Nb9_1_59 : Block 8 9432 [] 4802052335281603886 59 60 :=
  singleCase 8 4802052335281603886 59 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 59) [1, 5, 0, 6, 4, 8] [4, 7, 0, 6, 3, 5, 1, 2, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_60 : Block 8 9432 [] 4802052335281603886 60 61 :=
  singleCase 8 4802052335281603886 60 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 60) [2, 4, 5, 8, 1, 3] [3, 7, 5, 1, 6, 4, 0, 8, 2] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_61 : Block 8 9432 [] 4802052335281603886 61 62 :=
  singleCase 8 4802052335281603886 61 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 61) [4, 0, 5, 8, 2, 7] [8, 0, 6, 3, 2, 7, 1, 5, 4] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_62 : Block 8 9432 [] 4802052335281603886 62 63 :=
  singleCase 8 4802052335281603886 62 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 62) [6, 0, 2, 8, 4] [1, 5, 0, 4, 8, 2, 7, 6, 3] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_63 : Block 8 9432 [] 4802052335281603886 63 64 :=
  singleCase 8 4802052335281603886 63 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 63) [0, 3, 5, 2, 4, 1, 7] [2, 0, 8, 4, 6, 3, 7, 1, 5] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_64 : Block 8 9432 [] 4802052335281603886 64 65 :=
  singleCase 8 4802052335281603886 64 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 64) [1, 3, 6, 5] [0, 3, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380562917096258582532) (by decide +kernel)) Nv9_626380562917096258582532) (by decide))
theorem Nb9_1_65 : Block 8 9432 [] 4802052335281603886 65 66 :=
  singleCase 8 4802052335281603886 65 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 65) [8, 7, 6, 5, 0] [7, 5, 0, 1, 8, 2, 3, 4, 6] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_66 : Block 8 9432 [] 4802052335281603886 66 67 :=
  singleCase 8 4802052335281603886 66 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 66) [0, 2, 0, 4, 5, 4] [8, 3, 0, 1, 5, 4, 6, 7, 2] (unpack9 626380562917096258582532) (by decide +kernel)) Nv9_626380562917096258582532) (by decide))
theorem Nb9_1_67 : Block 8 9432 [] 4802052335281603886 67 68 :=
  singleCase 8 4802052335281603886 67 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 67) [1, 3, 6, 5] [0, 1, 4, 3, 7, 8, 2, 5, 6] (unpack9 626380562917096392800268) (by decide +kernel)) Nv9_626380562917096392800268) (by decide))
theorem Nb9_1_68 : Block 8 9432 [] 4802052335281603886 68 69 :=
  singleCase 8 4802052335281603886 68 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 68) [2, 8, 7, 6, 5, 0] [7, 4, 0, 3, 2, 8, 1, 5, 6] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_69 : Block 8 9432 [] 4802052335281603886 69 70 :=
  singleCase 8 4802052335281603886 69 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 69) [1, 0, 4, 5, 8] [4, 8, 7, 5, 6, 3, 1, 0, 2] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_1_70 : Block 8 9432 [] 4802052335281603886 70 71 :=
  singleCase 8 4802052335281603886 70 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 70) [1, 2, 8, 4, 5, 1] [0, 3, 8, 1, 5, 4, 6, 7, 2] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_71 : Block 8 9432 [] 4802052335281603886 71 72 :=
  singleCase 8 4802052335281603886 71 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 71) [0, 1, 6, 4, 3, 5, 8] [4, 2, 0, 3, 6, 5, 1, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_72 : Block 8 9432 [] 4802052335281603886 72 73 :=
  singleCase 8 4802052335281603886 72 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 72) [1, 4, 5, 2, 7] [7, 6, 8, 0, 3, 1, 2, 5, 4] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_73 : Block 8 9432 [] 4802052335281603886 73 74 :=
  singleCase 8 4802052335281603886 73 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 73) [1, 0, 2, 3, 5, 8] [2, 6, 0, 3, 8, 7, 1, 4, 5] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_74 : Block 8 9432 [] 4802052335281603886 74 75 :=
  singleCase 8 4802052335281603886 74 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 74) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380580931563487541332) (by decide +kernel)) Nv9_626380580931563487541332) (by decide))
theorem Nb9_1_75 : Block 8 9432 [] 4802052335281603886 75 76 :=
  singleCase 8 4802052335281603886 75 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 75) [1, 0, 6, 5] [3, 0, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380562917096258320898) (by decide +kernel)) Nv9_626380562917096258320898) (by decide))
theorem Nb9_1_76 : Block 8 9432 [] 4802052335281603886 76 77 :=
  singleCase 8 4802052335281603886 76 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 76) [0, 1, 4, 5, 8] [8, 4, 5, 7, 2, 1, 3, 0, 6] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_1_77 : Block 8 9432 [] 4802052335281603886 77 78 :=
  singleCase 8 4802052335281603886 77 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 77) [3, 1, 7, 8] [0, 3, 2, 1, 6, 5, 4, 8, 7] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_78 : Block 8 9432 [] 4802052335281603886 78 79 :=
  singleCase 8 4802052335281603886 78 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 78) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380580931563487541846) (by decide +kernel)) Nv9_626380580931563487541846) (by decide))
theorem Nb9_1_79 : Block 8 9432 [] 4802052335281603886 79 80 :=
  singleCase 8 4802052335281603886 79 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 79) [0, 1, 7, 8] [3, 0, 2, 1, 6, 5, 4, 8, 7] (unpack9 626380562917096258320898) (by decide +kernel)) Nv9_626380562917096258320898) (by decide))
theorem Nb9_1_80 : Block 8 9432 [] 4802052335281603886 80 81 :=
  singleCase 8 4802052335281603886 80 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 80) [0, 7, 5, 8, 2, 6] [7, 6, 2, 5, 4, 3, 8, 1, 0] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_81 : Block 8 9432 [] 4802052335281603886 81 82 :=
  singleCase 8 4802052335281603886 81 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 81) [3, 1, 7, 8] [0, 3, 2, 1, 6, 5, 4, 8, 7] (unpack9 626380562952349484104250) (by decide +kernel)) Nv9_626380562952349484104250) (by decide))
theorem Nb9_1_82 : Block 8 9432 [] 4802052335281603886 82 83 :=
  singleCase 8 4802052335281603886 82 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 82) [0, 1, 3, 4, 5, 6, 8] [0, 2, 4, 5, 1, 6, 3, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_83 : Block 8 9432 [] 4802052335281603886 83 84 :=
  singleCase 8 4802052335281603886 83 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 83) [0, 2, 4, 6, 8] [6, 7, 5, 0, 1, 4, 3, 8, 2] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_84 : Block 8 9432 [] 4802052335281603886 84 85 :=
  singleCase 8 4802052335281603886 84 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 84) [0, 3, 5, 7, 8, 1] [1, 8, 3, 4, 0, 5, 6, 2, 7] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_1_85 : Block 8 9432 [] 4802052335281603886 85 86 :=
  singleCase 8 4802052335281603886 85 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 85) [0, 2, 4, 7, 5, 6] [7, 6, 8, 4, 5, 1, 2, 3, 0] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_86 : Block 8 9432 [] 4802052335281603886 86 87 :=
  singleCase 8 4802052335281603886 86 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 86) [3, 1, 6, 5, 8] [3, 2, 4, 1, 5, 6, 0, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_87 : Block 8 9432 [] 4802052335281603886 87 88 :=
  singleCase 8 4802052335281603886 87 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 87) [0, 7, 8, 5, 0] [7, 3, 8, 5, 1, 2, 6, 0, 4] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_1_88 : Block 8 9432 [] 4802052335281603886 88 89 :=
  singleCase 8 4802052335281603886 88 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 88) [0, 2, 5, 6, 8, 2] [3, 8, 1, 4, 0, 6, 5, 7, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_89 : Block 8 9432 [] 4802052335281603886 89 90 :=
  singleCase 8 4802052335281603886 89 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 89) [0, 1, 2, 5, 3, 6, 7] [7, 0, 4, 1, 2, 8, 3, 5, 6] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_90 : Block 8 9432 [] 4802052335281603886 90 91 :=
  singleCase 8 4802052335281603886 90 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 90) [1, 5, 0, 4, 6, 8] [4, 2, 0, 5, 1, 6, 3, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_91 : Block 8 9432 [] 4802052335281603886 91 92 :=
  singleCase 8 4802052335281603886 91 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 91) [0, 3, 2, 4, 5, 6, 8] [5, 7, 0, 6, 1, 4, 3, 8, 2] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_92 : Block 8 9432 [] 4802052335281603886 92 93 :=
  singleCase 8 4802052335281603886 92 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 92) [2, 4, 8, 2] [3, 8, 1, 0, 4, 5, 6, 7, 2] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_1_93 : Block 8 9432 [] 4802052335281603886 93 94 :=
  singleCase 8 4802052335281603886 93 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 93) [6, 1, 3, 7, 8, 4] [4, 8, 6, 0, 1, 3, 5, 2, 7] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_94 : Block 8 9432 [] 4802052335281603886 94 95 :=
  singleCase 8 4802052335281603886 94 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 94) [0, 4, 0, 6] [3, 4, 0, 5, 2, 8, 7, 6, 1] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_95 : Block 8 9432 [] 4802052335281603886 95 96 :=
  singleCase 8 4802052335281603886 95 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 95) [3, 1, 7, 8] [0, 3, 2, 1, 6, 5, 4, 8, 7] (unpack9 626380562952280630409762) (by decide +kernel)) Nv9_626380562952280630409762) (by decide))
theorem Nb9_1_96 : Block 8 9432 [] 4802052335281603886 96 97 :=
  singleCase 8 4802052335281603886 96 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 96) [1, 3, 6, 5] [0, 3, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380580931563487541332) (by decide +kernel)) Nv9_626380580931563487541332) (by decide))
theorem Nb9_1_97 : Block 8 9432 [] 4802052335281603886 97 98 :=
  singleCase 8 4802052335281603886 97 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 97) [3, 1, 7, 8] [0, 1, 6, 3, 2, 7, 8, 4, 5] (unpack9 626380562917096392538634) (by decide +kernel)) Nv9_626380562917096392538634) (by decide))
theorem Nb9_1_98 : Block 8 9432 [] 4802052335281603886 98 99 :=
  singleCase 8 4802052335281603886 98 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 98) [1, 4, 6] [6, 7, 4, 0, 3, 1, 5, 2, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_99 : Block 8 9432 [] 4802052335281603886 99 100 :=
  singleCase 8 4802052335281603886 99 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 99) [1, 0, 4, 2, 8, 3, 5] [5, 7, 0, 3, 4, 6, 1, 8, 2] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_100 : Block 8 9432 [] 4802052335281603886 100 101 :=
  singleCase 8 4802052335281603886 100 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 100) [1, 3, 6, 5] [0, 1, 4, 3, 7, 8, 2, 5, 6] (unpack9 626380562917096392538634) (by decide +kernel)) Nv9_626380562917096392538634) (by decide))
theorem Nb9_1_101 : Block 8 9432 [] 4802052335281603886 101 102 :=
  singleCase 8 4802052335281603886 101 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 101) [1, 3, 6, 5] [0, 1, 4, 3, 7, 8, 2, 5, 6] (unpack9 626380580931563487541846) (by decide +kernel)) Nv9_626380580931563487541846) (by decide))
theorem Nb9_1_102 : Block 8 9432 [] 4802052335281603886 102 103 :=
  singleCase 8 4802052335281603886 102 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 102) [0, 4, 5, 1, 8] [4, 8, 2, 6, 5, 1, 3, 0, 7] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_1_103 : Block 8 9432 [] 4802052335281603886 103 104 :=
  singleCase 8 4802052335281603886 103 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 103) [3, 0, 6, 5, 1, 8] [6, 4, 5, 1, 7, 8, 2, 3, 0] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_104 : Block 8 9432 [] 4802052335281603886 104 105 :=
  singleCase 8 4802052335281603886 104 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 104) [3, 2, 7] [7, 6, 2, 0, 1, 3, 8, 4, 5] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_105 : Block 8 9432 [] 4802052335281603886 105 106 :=
  singleCase 8 4802052335281603886 105 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 105) [0, 2, 5, 8, 1] [2, 6, 0, 7, 8, 1, 3, 4, 5] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_1_106 : Block 8 9432 [] 4802052335281603886 106 107 :=
  singleCase 8 4802052335281603886 106 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 106) [1, 4, 6] [5, 2, 4, 0, 1, 3, 6, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_107 : Block 8 9432 [] 4802052335281603886 107 108 :=
  singleCase 8 4802052335281603886 107 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 107) [1, 4, 5, 7, 8, 3] [0, 3, 6, 1, 8, 7, 2, 5, 4] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_108 : Block 8 9432 [] 4802052335281603886 108 109 :=
  singleCase 8 4802052335281603886 108 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 108) [2, 1, 8, 3, 4, 5, 0] [8, 6, 0, 1, 2, 7, 3, 5, 4] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_1_109 : Block 8 9432 [] 4802052335281603886 109 110 :=
  singleCase 8 4802052335281603886 109 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 109) [1, 0, 5, 7, 8, 3] [7, 2, 8, 3, 6, 5, 4, 1, 0] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_110 : Block 8 9432 [] 4802052335281603886 110 111 :=
  singleCase 8 4802052335281603886 110 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 110) [3, 2, 6, 5, 1, 8] [0, 1, 7, 3, 5, 6, 4, 8, 2] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_111 : Block 8 9432 [] 4802052335281603886 111 112 :=
  singleCase 8 4802052335281603886 111 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 111) [1, 3, 6, 5] [0, 3, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380562917096392800268) (by decide +kernel)) Nv9_626380562917096392800268) (by decide))
theorem Nb9_1_112 : Block 8 9432 [] 4802052335281603886 112 113 :=
  singleCase 8 4802052335281603886 112 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 112) [0, 6, 7, 5, 8, 2] [7, 0, 2, 5, 4, 3, 8, 1, 6] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_113 : Block 8 9432 [] 4802052335281603886 113 114 :=
  singleCase 8 4802052335281603886 113 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 113) [0, 5, 1, 3] [6, 3, 7, 1, 4, 0, 5, 2, 8] (unpack9 626380562952280630409248) (by decide +kernel)) Nv9_626380562952280630409248) (by decide))
theorem Nb9_1_114 : Block 8 9432 [] 4802052335281603886 114 115 :=
  singleCase 8 4802052335281603886 114 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 114) [0, 2, 1, 5, 3, 4, 8] [1, 7, 3, 6, 0, 4, 5, 8, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_115 : Block 8 9432 [] 4802052335281603886 115 116 :=
  singleCase 8 4802052335281603886 115 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 115) [2, 0, 4, 6, 8] [0, 7, 5, 6, 1, 4, 3, 8, 2] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_116 : Block 8 9432 [] 4802052335281603886 116 117 :=
  singleCase 8 4802052335281603886 116 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 116) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_1_117 : Block 8 9432 [] 4802052335281603886 117 118 :=
  singleCase 8 4802052335281603886 117 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 117) [0, 2, 4, 6, 7, 5] [7, 0, 8, 4, 5, 1, 2, 3, 6] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_118 : Block 8 9432 [] 4802052335281603886 118 119 :=
  singleCase 8 4802052335281603886 118 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 118) [1, 3, 6, 5] [0, 3, 7, 1, 4, 6, 5, 2, 8] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_119 : Block 8 9432 [] 4802052335281603886 119 120 :=
  singleCase 8 4802052335281603886 119 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 119) [2, 4, 5, 8, 1, 3] [3, 7, 5, 1, 6, 4, 0, 8, 2] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_120 : Block 8 9432 [] 4802052335281603886 120 121 :=
  singleCase 8 4802052335281603886 120 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 120) [6, 1, 3, 7, 8, 4] [5, 2, 6, 0, 3, 1, 4, 8, 7] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_121 : Block 8 9432 [] 4802052335281603886 121 122 :=
  singleCase 8 4802052335281603886 121 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 121) [0, 1, 2, 5, 3, 6, 7] [7, 6, 4, 1, 2, 8, 3, 5, 0] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_122 : Block 8 9432 [] 4802052335281603886 122 123 :=
  singleCase 8 4802052335281603886 122 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 122) [1, 4, 6] [5, 2, 4, 0, 1, 3, 6, 7, 8] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_123 : Block 8 9432 [] 4802052335281603886 123 124 :=
  singleCase 8 4802052335281603886 123 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 123) [1, 5, 7, 8, 3, 0] [1, 8, 3, 4, 0, 5, 6, 2, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_124 : Block 8 9432 [] 4802052335281603886 124 125 :=
  singleCase 8 4802052335281603886 124 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 124) [5, 4] [1, 2, 3, 6, 4, 5, 0, 7, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_1_125 : Block 8 9432 [] 4802052335281603886 125 126 :=
  singleCase 8 4802052335281603886 125 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 125) [0, 5, 6] [1, 2, 3, 5, 0, 6, 4, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_126 : Block 8 9432 [] 4802052335281603886 126 127 :=
  singleCase 8 4802052335281603886 126 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 126) [4, 5, 7, 8, 7] [1, 2, 6, 3, 5, 4, 0, 8, 7] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_127 : Block 8 9432 [] 4802052335281603886 127 128 :=
  singleCase 8 4802052335281603886 127 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 127) [4, 5, 7, 8, 7] [1, 2, 6, 3, 5, 4, 0, 8, 7] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_128 : Block 8 9432 [] 4802052335281603886 128 129 :=
  singleCase 8 4802052335281603886 128 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 128) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562952280630409248) (by decide +kernel)) Nv9_626380562952280630409248) (by decide))
theorem Nb9_1_129 : Block 8 9432 [] 4802052335281603886 129 130 :=
  singleCase 8 4802052335281603886 129 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 129) [3, 1, 0, 2, 7] [3, 2, 0, 7, 6, 5, 4, 8, 1] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_130 : Block 8 9432 [] 4802052335281603886 130 131 :=
  singleCase 8 4802052335281603886 130 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 130) [4, 6, 8, 0] [4, 0, 7, 3, 5, 6, 1, 2, 8] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_131 : Block 8 9432 [] 4802052335281603886 131 132 :=
  singleCase 8 4802052335281603886 131 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 131) [1, 3, 5, 8] [3, 6, 2, 1, 7, 8, 0, 4, 5] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_132 : Block 8 9432 [] 4802052335281603886 132 133 :=
  singleCase 8 4802052335281603886 132 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 132) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562952280630409762) (by decide +kernel)) Nv9_626380562952280630409762) (by decide))
theorem Nb9_1_133 : Block 8 9432 [] 4802052335281603886 133 134 :=
  singleCase 8 4802052335281603886 133 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 133) [0, 4, 5, 4, 8, 0] [2, 1, 5, 3, 8, 0, 7, 6, 4] (unpack9 626380562952280630409248) (by decide +kernel)) Nv9_626380562952280630409248) (by decide))
theorem Nb9_1_134 : Block 8 9432 [] 4802052335281603886 134 135 :=
  singleCase 8 4802052335281603886 134 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 134) [1, 3, 5, 7, 8] [1, 4, 2, 3, 8, 7, 0, 6, 5] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_135 : Block 8 9432 [] 4802052335281603886 135 136 :=
  singleCase 8 4802052335281603886 135 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 135) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562952349484104250) (by decide +kernel)) Nv9_626380562952349484104250) (by decide))
theorem Nb9_1_136 : Block 8 9432 [] 4802052335281603886 136 137 :=
  singleCase 8 4802052335281603886 136 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 136) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_1_137 : Block 8 9432 [] 4802052335281603886 137 138 :=
  singleCase 8 4802052335281603886 137 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 137) [3, 7, 4, 5, 8, 1] [3, 5, 8, 1, 2, 7, 0, 6, 4] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_138 : Block 8 9432 [] 4802052335281603886 138 139 :=
  singleCase 8 4802052335281603886 138 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 138) [5, 6, 5, 8] [1, 5, 7, 3, 2, 8, 0, 4, 6] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_139 : Block 8 9432 [] 4802052335281603886 139 140 :=
  singleCase 8 4802052335281603886 139 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 139) [5, 6, 5, 8] [1, 5, 7, 3, 2, 8, 0, 4, 6] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_140 : Block 8 9432 [] 4802052335281603886 140 141 :=
  singleCase 8 4802052335281603886 140 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 140) [3, 2, 7] [7, 6, 2, 0, 1, 3, 8, 4, 5] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_141 : Block 8 9432 [] 4802052335281603886 141 142 :=
  singleCase 8 4802052335281603886 141 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 141) [0, 1, 6, 2, 3, 8, 4] [4, 8, 5, 2, 7, 1, 6, 3, 0] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_142 : Block 8 9432 [] 4802052335281603886 142 143 :=
  singleCase 8 4802052335281603886 142 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 142) [1, 3, 0, 2, 8, 6, 5] [1, 4, 3, 8, 0, 2, 7, 5, 6] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_143 : Block 8 9432 [] 4802052335281603886 143 144 :=
  singleCase 8 4802052335281603886 143 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 143) [1, 4, 5, 2, 7] [2, 5, 8, 0, 1, 3, 7, 6, 4] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_144 : Block 8 9432 [] 4802052335281603886 144 145 :=
  singleCase 8 4802052335281603886 144 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 144) [1, 3, 4, 2, 5, 0] [2, 0, 1, 4, 6, 3, 7, 8, 5] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_1_145 : Block 8 9432 [] 4802052335281603886 145 146 :=
  singleCase 8 4802052335281603886 145 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 145) [1, 0, 2, 3, 4, 5] [2, 1, 0, 3, 4, 7, 6, 8, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_1_146 : Block 8 9432 [] 4802052335281603886 146 147 :=
  singleCase 8 4802052335281603886 146 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 146) [0, 1, 6, 3, 4, 8] [8, 0, 7, 5, 1, 6, 3, 4, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_147 : Block 8 9432 [] 4802052335281603886 147 148 :=
  singleCase 8 4802052335281603886 147 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 147) [0, 1, 6, 7, 4] [7, 6, 3, 4, 1, 5, 2, 0, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_148 : Block 8 9432 [] 4802052335281603886 148 149 :=
  singleCase 8 4802052335281603886 148 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 148) [3, 0, 4, 1, 2, 8] [4, 3, 0, 1, 2, 6, 7, 5, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_1_149 : Block 8 9432 [] 4802052335281603886 149 150 :=
  singleCase 8 4802052335281603886 149 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 149) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 631102929435150409841450) (by decide +kernel)) Nv9_631102929435150409841450) (by decide))
theorem Nb9_1_150 : Block 8 9432 [] 4802052335281603886 150 151 :=
  singleCase 8 4802052335281603886 150 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 150) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_151 : Block 8 9432 [] 4802052335281603886 151 152 :=
  singleCase 8 4802052335281603886 151 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 151) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_1_152 : Block 8 9432 [] 4802052335281603886 152 153 :=
  singleCase 8 4802052335281603886 152 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 152) [0, 3, 5, 7, 1, 2] [5, 0, 6, 8, 3, 7, 1, 2, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_153 : Block 8 9432 [] 4802052335281603886 153 154 :=
  singleCase 8 4802052335281603886 153 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 153) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_154 : Block 8 9432 [] 4802052335281603886 154 155 :=
  singleCase 8 4802052335281603886 154 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 154) [1, 2, 0, 4, 8, 6, 3] [8, 4, 3, 5, 1, 6, 7, 0, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_155 : Block 8 9432 [] 4802052335281603886 155 156 :=
  singleCase 8 4802052335281603886 155 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 155) [0, 1, 8, 7] [3, 4, 2, 0, 6, 8, 7, 1, 5] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_156 : Block 8 9432 [] 4802052335281603886 156 157 :=
  singleCase 8 4802052335281603886 156 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 156) [0, 3, 7, 6, 2] [6, 7, 1, 2, 3, 8, 4, 0, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_157 : Block 8 9432 [] 4802052335281603886 157 158 :=
  singleCase 8 4802052335281603886 157 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 157) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_1_158 : Block 8 9432 [] 4802052335281603886 158 159 :=
  singleCase 8 4802052335281603886 158 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 158) [0, 3, 5, 6] [1, 2, 4, 0, 7, 5, 6, 3, 8] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_159 : Block 8 9432 [] 4802052335281603886 159 160 :=
  singleCase 8 4802052335281603886 159 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 159) [0, 6, 5, 3, 8, 4] [4, 8, 2, 1, 6, 3, 5, 7, 0] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_1_160 : Block 8 9432 [] 4802052335281603886 160 161 :=
  singleCase 8 4802052335281603886 160 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 160) [0, 5, 4, 6, 7, 8] [6, 7, 4, 8, 2, 1, 5, 3, 0] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_161 : Block 8 9432 [] 4802052335281603886 161 162 :=
  singleCase 8 4802052335281603886 161 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 161) [0, 1, 8, 6, 5, 3] [3, 5, 1, 2, 0, 8, 7, 4, 6] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_1_162 : Block 8 9432 [] 4802052335281603886 162 163 :=
  singleCase 8 4802052335281603886 162 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 162) [0, 1, 2, 5, 7, 8] [2, 4, 0, 1, 3, 8, 7, 6, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_163 : Block 8 9432 [] 4802052335281603886 163 164 :=
  singleCase 8 4802052335281603886 163 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 163) [2, 4, 5, 4] [1, 5, 3, 0, 2, 8, 7, 6, 4] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_1_164 : Block 8 9432 [] 4802052335281603886 164 165 :=
  singleCase 8 4802052335281603886 164 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 164) [1, 3, 6, 5] [0, 1, 4, 3, 7, 8, 2, 5, 6] (unpack9 626380562952349484104250) (by decide +kernel)) Nv9_626380562952349484104250) (by decide))
theorem Nb9_1_165 : Block 8 9432 [] 4802052335281603886 165 166 :=
  singleCase 8 4802052335281603886 165 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 165) [0, 2, 4, 6, 7, 8] [6, 7, 5, 2, 8, 3, 4, 1, 0] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_166 : Block 8 9432 [] 4802052335281603886 166 167 :=
  singleCase 8 4802052335281603886 166 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 166) [0, 1, 4, 6, 7, 3, 8] [6, 0, 2, 3, 4, 5, 1, 8, 7] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_167 : Block 8 9432 [] 4802052335281603886 167 168 :=
  singleCase 8 4802052335281603886 167 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 167) [6, 1, 2, 5, 7, 3] [2, 5, 7, 0, 3, 1, 8, 4, 6] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_168 : Block 8 9432 [] 4802052335281603886 168 169 :=
  singleCase 8 4802052335281603886 168 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 168) [0, 3, 1, 2, 5, 7, 8] [0, 4, 2, 8, 3, 7, 1, 6, 5] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_169 : Block 8 9432 [] 4802052335281603886 169 170 :=
  singleCase 8 4802052335281603886 169 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 169) [1, 3, 5, 7, 8] [1, 4, 2, 3, 8, 7, 0, 6, 5] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_170 : Block 8 9432 [] 4802052335281603886 170 171 :=
  singleCase 8 4802052335281603886 170 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 170) [2, 0, 3, 5, 7, 8] [2, 4, 0, 8, 3, 7, 1, 6, 5] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_171 : Block 8 9432 [] 4802052335281603886 171 172 :=
  singleCase 8 4802052335281603886 171 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 171) [0, 2, 0, 7] [1, 2, 0, 8, 4, 5, 6, 7, 3] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_172 : Block 8 9432 [] 4802052335281603886 172 173 :=
  singleCase 8 4802052335281603886 172 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 172) [0, 2, 4, 5, 7] [7, 6, 8, 0, 3, 2, 1, 5, 4] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_173 : Block 8 9432 [] 4802052335281603886 173 174 :=
  singleCase 8 4802052335281603886 173 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 173) [0, 6, 5, 8, 0] [6, 1, 5, 8, 3, 4, 7, 0, 2] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_1_174 : Block 8 9432 [] 4802052335281603886 174 175 :=
  singleCase 8 4802052335281603886 174 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 174) [0, 1, 2, 4, 8, 7, 5] [8, 6, 0, 7, 3, 2, 1, 5, 4] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_175 : Block 8 9432 [] 4802052335281603886 175 176 :=
  singleCase 8 4802052335281603886 175 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 175) [1, 3, 6, 5] [0, 1, 4, 3, 7, 8, 2, 5, 6] (unpack9 626380562952280630409762) (by decide +kernel)) Nv9_626380562952280630409762) (by decide))
theorem Nb9_1_176 : Block 8 9432 [] 4802052335281603886 176 177 :=
  singleCase 8 4802052335281603886 176 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 176) [0, 1, 2, 5, 7] [4, 5, 8, 2, 1, 3, 7, 6, 0] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_177 : Block 8 9432 [] 4802052335281603886 177 178 :=
  singleCase 8 4802052335281603886 177 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 177) [0, 5, 4, 6, 7] [6, 7, 3, 8, 2, 1, 5, 4, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_178 : Block 8 9432 [] 4802052335281603886 178 179 :=
  singleCase 8 4802052335281603886 178 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 178) [1, 3, 6, 5] [0, 1, 4, 3, 7, 8, 2, 5, 6] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_179 : Block 8 9432 [] 4802052335281603886 179 180 :=
  singleCase 8 4802052335281603886 179 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 179) [5, 0, 1, 6, 4, 8] [7, 0, 2, 4, 1, 5, 3, 6, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_180 : Block 8 9432 [] 4802052335281603886 180 181 :=
  singleCase 8 4802052335281603886 180 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 180) [0, 8, 2, 6, 7] [6, 7, 1, 2, 8, 3, 4, 5, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_181 : Block 8 9432 [] 4802052335281603886 181 182 :=
  singleCase 8 4802052335281603886 181 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 181) [0, 8, 3, 5] [7, 5, 6, 4, 2, 0, 8, 3, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_1_182 : Block 8 9432 [] 4802052335281603886 182 183 :=
  singleCase 8 4802052335281603886 182 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 182) [0, 3, 4, 8, 6] [3, 4, 8, 5, 7, 0, 2, 6, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_183 : Block 8 9432 [] 4802052335281603886 183 184 :=
  singleCase 8 4802052335281603886 183 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 183) [0, 3, 5, 2] [2, 0, 4, 7, 3, 8, 1, 6, 5] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_1_184 : Block 8 9432 [] 4802052335281603886 184 185 :=
  singleCase 8 4802052335281603886 184 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 184) [0, 3, 5, 7, 1, 2] [4, 0, 6, 2, 1, 7, 3, 8, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_185 : Block 8 9432 [] 4802052335281603886 185 186 :=
  singleCase 8 4802052335281603886 185 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 185) [0, 1, 7, 6, 4, 8] [8, 4, 1, 6, 3, 5, 2, 0, 7] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_186 : Block 8 9432 [] 4802052335281603886 186 187 :=
  singleCase 8 4802052335281603886 186 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 186) [0, 5, 6, 7, 4] [7, 3, 0, 1, 4, 2, 5, 8, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_1_187 : Block 8 9432 [] 4802052335281603886 187 188 :=
  singleCase 8 4802052335281603886 187 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 187) [2, 0, 7, 3, 5, 6] [3, 2, 6, 1, 0, 8, 4, 7, 5] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_1_188 : Block 8 9432 [] 4802052335281603886 188 189 :=
  singleCase 8 4802052335281603886 188 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 188) [1, 5] [2, 3, 1, 6, 7, 8, 0, 5, 4] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_189 : Block 8 9432 [] 4802052335281603886 189 190 :=
  singleCase 8 4802052335281603886 189 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 189) [0, 8, 4, 5, 1] [2, 4, 5, 6, 8, 0, 7, 3, 1] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_1_190 : Block 8 9432 [] 4802052335281603886 190 191 :=
  singleCase 8 4802052335281603886 190 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 190) [1, 6, 0, 2, 7, 4] [3, 6, 8, 0, 1, 5, 2, 4, 7] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_191 : Block 8 9432 [] 4802052335281603886 191 192 :=
  singleCase 8 4802052335281603886 191 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 191) [2, 0, 7, 6, 3] [1, 6, 2, 7, 4, 8, 3, 0, 5] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_192 : Block 8 9432 [] 4802052335281603886 192 193 :=
  singleCase 8 4802052335281603886 192 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 192) [4, 6, 8, 0] [4, 8, 7, 3, 5, 6, 1, 2, 0] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_193 : Block 8 9432 [] 4802052335281603886 193 194 :=
  singleCase 8 4802052335281603886 193 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 193) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_194 : Block 8 9432 [] 4802052335281603886 194 195 :=
  singleCase 8 4802052335281603886 194 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 194) [0, 2, 0, 4, 5, 4] [0, 1, 5, 3, 8, 2, 7, 6, 4] (unpack9 626380562952349484104250) (by decide +kernel)) Nv9_626380562952349484104250) (by decide))
theorem Nb9_1_195 : Block 8 9432 [] 4802052335281603886 195 196 :=
  singleCase 8 4802052335281603886 195 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 195) [2, 4, 5, 8, 3, 1] [1, 6, 8, 3, 7, 2, 0, 5, 4] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_196 : Block 8 9432 [] 4802052335281603886 196 197 :=
  singleCase 8 4802052335281603886 196 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 196) [3, 1, 7, 8] [0, 1, 6, 3, 2, 7, 8, 4, 5] (unpack9 626380562952280630671396) (by decide +kernel)) Nv9_626380562952280630671396) (by decide))
theorem Nb9_1_197 : Block 8 9432 [] 4802052335281603886 197 198 :=
  singleCase 8 4802052335281603886 197 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 197) [2, 5, 4, 6, 8, 0] [5, 2, 7, 1, 4, 6, 3, 8, 0] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_198 : Block 8 9432 [] 4802052335281603886 198 199 :=
  singleCase 8 4802052335281603886 198 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 198) [3, 7, 4, 5, 8, 1] [3, 5, 8, 1, 2, 7, 0, 6, 4] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_199 : Block 8 9432 [] 4802052335281603886 199 200 :=
  singleCase 8 4802052335281603886 199 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 199) [2, 0, 5, 4, 6, 8] [5, 0, 7, 1, 4, 6, 3, 8, 2] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_200 : Block 8 9432 [] 4802052335281603886 200 201 :=
  singleCase 8 4802052335281603886 200 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 200) [1, 3, 5, 8] [3, 6, 2, 1, 7, 8, 0, 4, 5] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_201 : Block 8 9432 [] 4802052335281603886 201 202 :=
  singleCase 8 4802052335281603886 201 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 201) [5, 7, 0] [3, 7, 4, 0, 1, 2, 8, 6, 5] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_202 : Block 8 9432 [] 4802052335281603886 202 203 :=
  singleCase 8 4802052335281603886 202 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 202) [3, 1, 7, 8] [0, 1, 6, 3, 2, 7, 8, 4, 5] (unpack9 626380562952280630409762) (by decide +kernel)) Nv9_626380562952280630409762) (by decide))
theorem Nb9_1_203 : Block 8 9432 [] 4802052335281603886 203 204 :=
  singleCase 8 4802052335281603886 203 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 203) [7, 0, 4, 5, 2] [3, 8, 0, 2, 5, 4, 6, 7, 1] (unpack9 626380562917096258583046) (by decide +kernel)) Nv9_626380562917096258583046) (by decide))
theorem Nb9_1_204 : Block 8 9432 [] 4802052335281603886 204 205 :=
  singleCase 8 4802052335281603886 204 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 204) [5, 8, 0, 7, 2] [0, 6, 2, 7, 1, 8, 3, 4, 5] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_205 : Block 8 9432 [] 4802052335281603886 205 206 :=
  singleCase 8 4802052335281603886 205 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 205) [0, 1, 8, 3] [1, 6, 3, 7, 0, 8, 2, 4, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_206 : Block 8 9432 [] 4802052335281603886 206 207 :=
  singleCase 8 4802052335281603886 206 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 206) [3, 5, 8, 0, 7, 2] [2, 6, 0, 7, 1, 8, 3, 4, 5] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_207 : Block 8 9432 [] 4802052335281603886 207 208 :=
  singleCase 8 4802052335281603886 207 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 207) [0, 1, 8, 4, 2, 3, 6] [4, 0, 5, 2, 7, 1, 6, 3, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_208 : Block 8 9432 [] 4802052335281603886 208 209 :=
  singleCase 8 4802052335281603886 208 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 208) [0, 1, 4, 6, 3] [3, 1, 5, 4, 2, 8, 0, 7, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_209 : Block 8 9432 [] 4802052335281603886 209 210 :=
  singleCase 8 4802052335281603886 209 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 209) [0, 5, 4, 7, 6] [7, 6, 3, 4, 5, 1, 2, 8, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_210 : Block 8 9432 [] 4802052335281603886 210 211 :=
  singleCase 8 4802052335281603886 210 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 210) [0, 1, 6, 3, 4, 8] [2, 0, 7, 4, 3, 6, 1, 5, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_211 : Block 8 9432 [] 4802052335281603886 211 212 :=
  singleCase 8 4802052335281603886 211 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 211) [3, 8] [4, 1, 3, 7, 6, 5, 0, 8, 2] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_212 : Block 8 9432 [] 4802052335281603886 212 213 :=
  singleCase 8 4802052335281603886 212 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 212) [0, 7, 6, 8, 2] [7, 6, 1, 5, 4, 3, 8, 2, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_213 : Block 8 9432 [] 4802052335281603886 213 214 :=
  singleCase 8 4802052335281603886 213 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 213) [0, 5, 1, 8] [6, 8, 7, 2, 4, 0, 5, 1, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_1_214 : Block 8 9432 [] 4802052335281603886 214 215 :=
  singleCase 8 4802052335281603886 214 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 214) [0, 3, 5, 2, 6, 7] [5, 2, 3, 7, 1, 8, 4, 0, 6] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_215 : Block 8 9432 [] 4802052335281603886 215 216 :=
  singleCase 8 4802052335281603886 215 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 215) [0, 5, 2, 8, 3] [4, 2, 8, 7, 5, 0, 6, 1, 3] (unpack9 631102929435150410103598) (by decide +kernel)) Nv9_631102929435150410103598) (by decide))
theorem Nb9_1_216 : Block 8 9432 [] 4802052335281603886 216 217 :=
  singleCase 8 4802052335281603886 216 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 216) [3, 1, 7, 8] [0, 3, 2, 1, 6, 5, 4, 8, 7] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_217 : Block 8 9432 [] 4802052335281603886 217 218 :=
  singleCase 8 4802052335281603886 217 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 217) [0, 1, 2, 5, 7] [3, 2, 5, 7, 4, 0, 6, 8, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_218 : Block 8 9432 [] 4802052335281603886 218 219 :=
  singleCase 8 4802052335281603886 218 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 218) [0, 7, 6, 2, 3] [1, 7, 5, 3, 0, 8, 4, 2, 6] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_1_219 : Block 8 9432 [] 4802052335281603886 219 220 :=
  singleCase 8 4802052335281603886 219 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 219) [3, 7, 0, 4, 6, 2] [1, 7, 5, 0, 3, 8, 4, 2, 6] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_220 : Block 8 9432 [] 4802052335281603886 220 221 :=
  singleCase 8 4802052335281603886 220 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 220) [7, 0, 3, 2, 5, 8] [6, 0, 4, 2, 3, 8, 1, 7, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_221 : Block 8 9432 [] 4802052335281603886 221 222 :=
  singleCase 8 4802052335281603886 221 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 221) [0, 1, 8, 4] [4, 0, 2, 6, 1, 5, 3, 7, 8] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_1_222 : Block 8 9432 [] 4802052335281603886 222 223 :=
  singleCase 8 4802052335281603886 222 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 222) [4, 0, 6, 1, 7, 8] [1, 4, 7, 3, 0, 5, 2, 6, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_1_223 : Block 8 9432 [] 4802052335281603886 223 224 :=
  singleCase 8 4802052335281603886 223 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 223) [4, 0, 6, 7, 1] [3, 7, 4, 6, 2, 5, 1, 0, 8] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_224 : Block 8 9432 [] 4802052335281603886 224 225 :=
  singleCase 8 4802052335281603886 224 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 224) [0, 5, 4, 6, 7, 8] [6, 0, 4, 8, 2, 1, 5, 3, 7] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_225 : Block 8 9432 [] 4802052335281603886 225 226 :=
  singleCase 8 4802052335281603886 225 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 225) [] [0, 3, 4, 1, 2, 8, 7, 6, 5] (unpack9 626389804338716128884968) (by decide +kernel)) Nv9_626389804338716128884968) (by decide))
theorem Nb9_1_226 : Block 8 9432 [] 4802052335281603886 226 227 :=
  singleCase 8 4802052335281603886 226 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 226) [6, 1, 2, 5, 7, 3] [8, 4, 7, 0, 1, 3, 2, 5, 6] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_227 : Block 8 9432 [] 4802052335281603886 227 228 :=
  singleCase 8 4802052335281603886 227 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 227) [8, 2] [3, 4, 1, 7, 2, 8, 0, 6, 5] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_1_228 : Block 8 9432 [] 4802052335281603886 228 229 :=
  singleCase 8 4802052335281603886 228 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 228) [0, 8, 3, 1] [7, 1, 6, 3, 2, 0, 8, 4, 5] (unpack9 626380562952280630409248) (by decide +kernel)) Nv9_626380562952280630409248) (by decide))
theorem Nb9_1_229 : Block 8 9432 [] 4802052335281603886 229 230 :=
  singleCase 8 4802052335281603886 229 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 229) [0, 2, 4, 6, 7, 8] [6, 0, 5, 2, 8, 3, 4, 1, 7] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_230 : Block 8 9432 [] 4802052335281603886 230 231 :=
  singleCase 8 4802052335281603886 230 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 230) [0, 1, 4, 7, 8, 3, 6] [6, 7, 2, 3, 4, 5, 1, 8, 0] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_1_231 : Block 8 9432 [] 4802052335281603886 231 232 :=
  singleCase 8 4802052335281603886 231 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 231) [0, 7, 8] [3, 4, 1, 8, 0, 7, 2, 6, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_232 : Block 8 9432 [] 4802052335281603886 232 233 :=
  singleCase 8 4802052335281603886 232 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 232) [0, 1, 2, 6, 5, 7, 8] [7, 4, 0, 3, 1, 8, 2, 5, 6] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_233 : Block 8 9432 [] 4802052335281603886 233 234 :=
  singleCase 8 4802052335281603886 233 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 233) [3, 1, 7, 8] [0, 1, 6, 3, 2, 7, 8, 4, 5] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_234 : Block 8 9432 [] 4802052335281603886 234 235 :=
  singleCase 8 4802052335281603886 234 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 234) [3, 2, 7] [8, 4, 2, 0, 3, 1, 7, 6, 5] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_1_235 : Block 8 9432 [] 4802052335281603886 235 236 :=
  singleCase 8 4802052335281603886 235 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 235) [2, 5, 6, 5, 8] [3, 4, 7, 1, 8, 2, 0, 5, 6] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_1_236 : Block 8 9432 [] 4802052335281603886 236 237 :=
  singleCase 8 4802052335281603886 236 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 236) [2, 4, 0, 7, 5] [0, 6, 8, 7, 3, 2, 1, 5, 4] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_1_237 : Block 8 9432 [] 4802052335281603886 237 238 :=
  singleCase 8 4802052335281603886 237 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 237) [2, 4, 5, 8, 3, 1] [1, 6, 8, 3, 7, 2, 0, 5, 4] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_238 : Block 8 9432 [] 4802052335281603886 238 239 :=
  singleCase 8 4802052335281603886 238 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 238) [2, 0, 5, 7, 1, 3] [2, 6, 0, 3, 1, 7, 8, 4, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_239 : Block 8 9432 [] 4802052335281603886 239 240 :=
  singleCase 8 4802052335281603886 239 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 239) [2, 5, 6, 5, 8] [3, 4, 7, 1, 8, 2, 0, 5, 6] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_1_240 : Block 8 9432 [] 4802052335281603886 240 241 :=
  singleCase 8 4802052335281603886 240 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 240) [0, 2, 1, 3, 4, 5, 6, 7] [3, 2, 6, 0, 1, 8, 4, 7, 5] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_241 : Block 8 9432 [] 4802052335281603886 241 242 :=
  singleCase 8 4802052335281603886 241 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 241) [0, 1, 7, 2, 5] [4, 0, 5, 7, 3, 2, 1, 8, 6] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_1_242 : Block 8 9432 [] 4802052335281603886 242 243 :=
  singleCase 8 4802052335281603886 242 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 242) [1, 5, 6, 3, 8] [7, 4, 1, 5, 0, 8, 2, 3, 6] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_243 : Block 8 9432 [] 4802052335281603886 243 244 :=
  singleCase 8 4802052335281603886 243 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 243) [6, 0, 1, 4] [5, 3, 6, 2, 0, 8, 7, 4, 1] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_244 : Block 8 9432 [] 4802052335281603886 244 245 :=
  singleCase 8 4802052335281603886 244 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 244) [0, 3, 6, 4, 8] [2, 0, 8, 6, 1, 4, 3, 5, 7] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_1_245 : Block 8 9432 [] 4802052335281603886 245 246 :=
  singleCase 8 4802052335281603886 245 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 245) [0, 6, 7, 5, 4] [5, 8, 6, 3, 2, 1, 4, 7, 0] (unpack9 626380580966679274109032) (by decide +kernel)) Nv9_626380580966679274109032) (by decide))
theorem Nb9_1_246 : Block 8 9432 [] 4802052335281603886 246 247 :=
  singleCase 8 4802052335281603886 246 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 246) [4, 3, 0, 8, 6] [7, 0, 8, 5, 3, 4, 1, 6, 2] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_247 : Block 8 9432 [] 4802052335281603886 247 248 :=
  singleCase 8 4802052335281603886 247 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 247) [0, 1, 4, 6, 7] [3, 5, 2, 8, 6, 0, 7, 4, 1] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_1_248 : Block 8 9432 [] 4802052335281603886 248 249 :=
  singleCase 8 4802052335281603886 248 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 248) [1, 5, 7, 3, 8] [6, 2, 3, 8, 0, 5, 4, 1, 7] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_249 : Block 8 9432 [] 4802052335281603886 249 250 :=
  singleCase 8 4802052335281603886 249 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 249) [2, 1, 0, 5, 7] [6, 0, 5, 8, 1, 2, 3, 7, 4] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_250 : Block 8 9432 [] 4802052335281603886 250 251 :=
  singleCase 8 4802052335281603886 250 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 250) [1, 2, 0, 4, 8, 7, 3] [4, 8, 3, 2, 1, 7, 6, 0, 5] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_1_251 : Block 8 9432 [] 4802052335281603886 251 252 :=
  singleCase 8 4802052335281603886 251 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 251) [3, 7, 8] [6, 3, 1, 8, 4, 5, 0, 7, 2] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_252 : Block 8 9432 [] 4802052335281603886 252 253 :=
  singleCase 8 4802052335281603886 252 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 252) [7, 0, 3, 2] [3, 1, 7, 2, 6, 5, 0, 4, 8] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_1_253 : Block 8 9432 [] 4802052335281603886 253 254 :=
  singleCase 8 4802052335281603886 253 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 253) [0, 3, 2, 6, 7] [1, 8, 4, 5, 7, 0, 6, 2, 3] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_1_254 : Block 8 9432 [] 4802052335281603886 254 255 :=
  singleCase 8 4802052335281603886 254 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 254) [1, 6, 5] [7, 1, 3, 5, 2, 8, 0, 6, 4] (unpack9 631102929435150410103084) (by decide +kernel)) Nv9_631102929435150410103084) (by decide))
theorem Nb9_1_255 : Block 8 9432 [] 4802052335281603886 255 256 :=
  singleCase 8 4802052335281603886 255 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4802052335281603886) 255) [0, 2, 4, 7, 8, 3, 1] [3, 7, 6, 5, 8, 0, 4, 2, 1] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nrow9_1 : Block 8 9432 [] 4802052335281603886 0 256 :=
  (merge (merge (merge (merge (merge (merge (merge (merge Nb9_1_0 Nb9_1_1) (merge Nb9_1_2 Nb9_1_3)) (merge (merge Nb9_1_4 Nb9_1_5) (merge Nb9_1_6 Nb9_1_7))) (merge (merge (merge Nb9_1_8 Nb9_1_9) (merge Nb9_1_10 Nb9_1_11)) (merge (merge Nb9_1_12 Nb9_1_13) (merge Nb9_1_14 Nb9_1_15)))) (merge (merge (merge (merge Nb9_1_16 Nb9_1_17) (merge Nb9_1_18 Nb9_1_19)) (merge (merge Nb9_1_20 Nb9_1_21) (merge Nb9_1_22 Nb9_1_23))) (merge (merge (merge Nb9_1_24 Nb9_1_25) (merge Nb9_1_26 Nb9_1_27)) (merge (merge Nb9_1_28 Nb9_1_29) (merge Nb9_1_30 Nb9_1_31))))) (merge (merge (merge (merge (merge Nb9_1_32 Nb9_1_33) (merge Nb9_1_34 Nb9_1_35)) (merge (merge Nb9_1_36 Nb9_1_37) (merge Nb9_1_38 Nb9_1_39))) (merge (merge (merge Nb9_1_40 Nb9_1_41) (merge Nb9_1_42 Nb9_1_43)) (merge (merge Nb9_1_44 Nb9_1_45) (merge Nb9_1_46 Nb9_1_47)))) (merge (merge (merge (merge Nb9_1_48 Nb9_1_49) (merge Nb9_1_50 Nb9_1_51)) (merge (merge Nb9_1_52 Nb9_1_53) (merge Nb9_1_54 Nb9_1_55))) (merge (merge (merge Nb9_1_56 Nb9_1_57) (merge Nb9_1_58 Nb9_1_59)) (merge (merge Nb9_1_60 Nb9_1_61) (merge Nb9_1_62 Nb9_1_63)))))) (merge (merge (merge (merge (merge (merge Nb9_1_64 Nb9_1_65) (merge Nb9_1_66 Nb9_1_67)) (merge (merge Nb9_1_68 Nb9_1_69) (merge Nb9_1_70 Nb9_1_71))) (merge (merge (merge Nb9_1_72 Nb9_1_73) (merge Nb9_1_74 Nb9_1_75)) (merge (merge Nb9_1_76 Nb9_1_77) (merge Nb9_1_78 Nb9_1_79)))) (merge (merge (merge (merge Nb9_1_80 Nb9_1_81) (merge Nb9_1_82 Nb9_1_83)) (merge (merge Nb9_1_84 Nb9_1_85) (merge Nb9_1_86 Nb9_1_87))) (merge (merge (merge Nb9_1_88 Nb9_1_89) (merge Nb9_1_90 Nb9_1_91)) (merge (merge Nb9_1_92 Nb9_1_93) (merge Nb9_1_94 Nb9_1_95))))) (merge (merge (merge (merge (merge Nb9_1_96 Nb9_1_97) (merge Nb9_1_98 Nb9_1_99)) (merge (merge Nb9_1_100 Nb9_1_101) (merge Nb9_1_102 Nb9_1_103))) (merge (merge (merge Nb9_1_104 Nb9_1_105) (merge Nb9_1_106 Nb9_1_107)) (merge (merge Nb9_1_108 Nb9_1_109) (merge Nb9_1_110 Nb9_1_111)))) (merge (merge (merge (merge Nb9_1_112 Nb9_1_113) (merge Nb9_1_114 Nb9_1_115)) (merge (merge Nb9_1_116 Nb9_1_117) (merge Nb9_1_118 Nb9_1_119))) (merge (merge (merge Nb9_1_120 Nb9_1_121) (merge Nb9_1_122 Nb9_1_123)) (merge (merge Nb9_1_124 Nb9_1_125) (merge Nb9_1_126 Nb9_1_127))))))) (merge (merge (merge (merge (merge (merge (merge Nb9_1_128 Nb9_1_129) (merge Nb9_1_130 Nb9_1_131)) (merge (merge Nb9_1_132 Nb9_1_133) (merge Nb9_1_134 Nb9_1_135))) (merge (merge (merge Nb9_1_136 Nb9_1_137) (merge Nb9_1_138 Nb9_1_139)) (merge (merge Nb9_1_140 Nb9_1_141) (merge Nb9_1_142 Nb9_1_143)))) (merge (merge (merge (merge Nb9_1_144 Nb9_1_145) (merge Nb9_1_146 Nb9_1_147)) (merge (merge Nb9_1_148 Nb9_1_149) (merge Nb9_1_150 Nb9_1_151))) (merge (merge (merge Nb9_1_152 Nb9_1_153) (merge Nb9_1_154 Nb9_1_155)) (merge (merge Nb9_1_156 Nb9_1_157) (merge Nb9_1_158 Nb9_1_159))))) (merge (merge (merge (merge (merge Nb9_1_160 Nb9_1_161) (merge Nb9_1_162 Nb9_1_163)) (merge (merge Nb9_1_164 Nb9_1_165) (merge Nb9_1_166 Nb9_1_167))) (merge (merge (merge Nb9_1_168 Nb9_1_169) (merge Nb9_1_170 Nb9_1_171)) (merge (merge Nb9_1_172 Nb9_1_173) (merge Nb9_1_174 Nb9_1_175)))) (merge (merge (merge (merge Nb9_1_176 Nb9_1_177) (merge Nb9_1_178 Nb9_1_179)) (merge (merge Nb9_1_180 Nb9_1_181) (merge Nb9_1_182 Nb9_1_183))) (merge (merge (merge Nb9_1_184 Nb9_1_185) (merge Nb9_1_186 Nb9_1_187)) (merge (merge Nb9_1_188 Nb9_1_189) (merge Nb9_1_190 Nb9_1_191)))))) (merge (merge (merge (merge (merge (merge Nb9_1_192 Nb9_1_193) (merge Nb9_1_194 Nb9_1_195)) (merge (merge Nb9_1_196 Nb9_1_197) (merge Nb9_1_198 Nb9_1_199))) (merge (merge (merge Nb9_1_200 Nb9_1_201) (merge Nb9_1_202 Nb9_1_203)) (merge (merge Nb9_1_204 Nb9_1_205) (merge Nb9_1_206 Nb9_1_207)))) (merge (merge (merge (merge Nb9_1_208 Nb9_1_209) (merge Nb9_1_210 Nb9_1_211)) (merge (merge Nb9_1_212 Nb9_1_213) (merge Nb9_1_214 Nb9_1_215))) (merge (merge (merge Nb9_1_216 Nb9_1_217) (merge Nb9_1_218 Nb9_1_219)) (merge (merge Nb9_1_220 Nb9_1_221) (merge Nb9_1_222 Nb9_1_223))))) (merge (merge (merge (merge (merge Nb9_1_224 Nb9_1_225) (merge Nb9_1_226 Nb9_1_227)) (merge (merge Nb9_1_228 Nb9_1_229) (merge Nb9_1_230 Nb9_1_231))) (merge (merge (merge Nb9_1_232 Nb9_1_233) (merge Nb9_1_234 Nb9_1_235)) (merge (merge Nb9_1_236 Nb9_1_237) (merge Nb9_1_238 Nb9_1_239)))) (merge (merge (merge (merge Nb9_1_240 Nb9_1_241) (merge Nb9_1_242 Nb9_1_243)) (merge (merge Nb9_1_244 Nb9_1_245) (merge Nb9_1_246 Nb9_1_247))) (merge (merge (merge Nb9_1_248 Nb9_1_249) (merge Nb9_1_250 Nb9_1_251)) (merge (merge Nb9_1_252 Nb9_1_253) (merge Nb9_1_254 Nb9_1_255))))))))
end NineCeiling
