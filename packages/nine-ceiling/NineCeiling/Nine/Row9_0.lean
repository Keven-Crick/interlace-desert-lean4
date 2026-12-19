module
public import NineCeiling.Nine.Values
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192

-- All neighbourhood masks for extensions of representative 0 from order 8.
theorem Nb9_0_0 : Block 8 9432 [] 4730558799315369346 0 1 :=
  singleCase 8 4730558799315369346 0 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 0) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176060725248) (by decide +kernel)) Nv9_616972759609176060725248) (by decide))
theorem Nb9_0_1 : Block 8 9432 [] 4730558799315369346 1 2 :=
  singleCase 8 4730558799315369346 1 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 1) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176060725762) (by decide +kernel)) Nv9_616972759609176060725762) (by decide))
theorem Nb9_0_2 : Block 8 9432 [] 4730558799315369346 2 3 :=
  singleCase 8 4730558799315369346 2 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 2) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176060987396) (by decide +kernel)) Nv9_616972759609176060987396) (by decide))
theorem Nb9_0_3 : Block 8 9432 [] 4730558799315369346 3 4 :=
  singleCase 8 4730558799315369346 3 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 3) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176060987910) (by decide +kernel)) Nv9_616972759609176060987910) (by decide))
theorem Nb9_0_4 : Block 8 9432 [] 4730558799315369346 4 5 :=
  singleCase 8 4730558799315369346 4 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 4) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_5 : Block 8 9432 [] 4730558799315369346 5 6 :=
  singleCase 8 4730558799315369346 5 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 5) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_6 : Block 8 9432 [] 4730558799315369346 6 7 :=
  singleCase 8 4730558799315369346 6 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 6) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_7 : Block 8 9432 [] 4730558799315369346 7 8 :=
  singleCase 8 4730558799315369346 7 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 7) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_8 : Block 8 9432 [] 4730558799315369346 8 9 :=
  singleCase 8 4730558799315369346 8 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 8) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609244780202000) (by decide +kernel)) Nv9_616972759609244780202000) (by decide))
theorem Nb9_0_9 : Block 8 9432 [] 4730558799315369346 9 10 :=
  singleCase 8 4730558799315369346 9 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 9) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_10 : Block 8 9432 [] 4730558799315369346 10 11 :=
  singleCase 8 4730558799315369346 10 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 10) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609244780464148) (by decide +kernel)) Nv9_616972759609244780464148) (by decide))
theorem Nb9_0_11 : Block 8 9432 [] 4730558799315369346 11 12 :=
  singleCase 8 4730558799315369346 11 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 11) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_12 : Block 8 9432 [] 4730558799315369346 12 13 :=
  singleCase 8 4730558799315369346 12 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 12) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_13 : Block 8 9432 [] 4730558799315369346 13 14 :=
  singleCase 8 4730558799315369346 13 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 13) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_14 : Block 8 9432 [] 4730558799315369346 14 15 :=
  singleCase 8 4730558799315369346 14 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 14) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_15 : Block 8 9432 [] 4730558799315369346 15 16 :=
  singleCase 8 4730558799315369346 15 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 15) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_16 : Block 8 9432 [] 4730558799315369346 16 17 :=
  singleCase 8 4730558799315369346 16 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 16) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609244780202000) (by decide +kernel)) Nv9_616972759609244780202000) (by decide))
theorem Nb9_0_17 : Block 8 9432 [] 4730558799315369346 17 18 :=
  singleCase 8 4730558799315369346 17 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 17) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_18 : Block 8 9432 [] 4730558799315369346 18 19 :=
  singleCase 8 4730558799315369346 18 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 18) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609244780464148) (by decide +kernel)) Nv9_616972759609244780464148) (by decide))
theorem Nb9_0_19 : Block 8 9432 [] 4730558799315369346 19 20 :=
  singleCase 8 4730558799315369346 19 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 19) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_20 : Block 8 9432 [] 4730558799315369346 20 21 :=
  singleCase 8 4730558799315369346 20 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 20) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_21 : Block 8 9432 [] 4730558799315369346 21 22 :=
  singleCase 8 4730558799315369346 21 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 21) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_22 : Block 8 9432 [] 4730558799315369346 22 23 :=
  singleCase 8 4730558799315369346 22 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 22) [0, 3, 0, 6] [4, 1, 2, 0, 3, 5, 6, 7, 8] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_23 : Block 8 9432 [] 4730558799315369346 23 24 :=
  singleCase 8 4730558799315369346 23 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 23) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_24 : Block 8 9432 [] 4730558799315369346 24 25 :=
  singleCase 8 4730558799315369346 24 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 24) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759644429152290864) (by decide +kernel)) Nv9_616972759644429152290864) (by decide))
theorem Nb9_0_25 : Block 8 9432 [] 4730558799315369346 25 26 :=
  singleCase 8 4730558799315369346 25 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 25) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_0_26 : Block 8 9432 [] 4730558799315369346 26 27 :=
  singleCase 8 4730558799315369346 26 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 26) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759644429152553012) (by decide +kernel)) Nv9_616972759644429152553012) (by decide))
theorem Nb9_0_27 : Block 8 9432 [] 4730558799315369346 27 28 :=
  singleCase 8 4730558799315369346 27 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 27) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_0_28 : Block 8 9432 [] 4730558799315369346 28 29 :=
  singleCase 8 4730558799315369346 28 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 28) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_29 : Block 8 9432 [] 4730558799315369346 29 30 :=
  singleCase 8 4730558799315369346 29 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 29) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_30 : Block 8 9432 [] 4730558799315369346 30 31 :=
  singleCase 8 4730558799315369346 30 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 30) [0, 3] [4, 8, 7, 0, 3, 5, 6, 2, 1] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_31 : Block 8 9432 [] 4730558799315369346 31 32 :=
  singleCase 8 4730558799315369346 31 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 31) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_32 : Block 8 9432 [] 4730558799315369346 32 33 :=
  singleCase 8 4730558799315369346 32 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 32) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_33 : Block 8 9432 [] 4730558799315369346 33 34 :=
  singleCase 8 4730558799315369346 33 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 33) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_34 : Block 8 9432 [] 4730558799315369346 34 35 :=
  singleCase 8 4730558799315369346 34 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 34) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_35 : Block 8 9432 [] 4730558799315369346 35 36 :=
  singleCase 8 4730558799315369346 35 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 35) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_36 : Block 8 9432 [] 4730558799315369346 36 37 :=
  singleCase 8 4730558799315369346 36 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 36) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972777623574704425032) (by decide +kernel)) Nv9_616972777623574704425032) (by decide))
theorem Nb9_0_37 : Block 8 9432 [] 4730558799315369346 37 38 :=
  singleCase 8 4730558799315369346 37 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 37) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972777623574704425546) (by decide +kernel)) Nv9_616972777623574704425546) (by decide))
theorem Nb9_0_38 : Block 8 9432 [] 4730558799315369346 38 39 :=
  singleCase 8 4730558799315369346 38 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 38) [4, 3, 0, 7] [7, 8, 0, 3, 6, 4, 5, 2, 1] (unpack9 616972759609176060987910) (by decide +kernel)) Nv9_616972759609176060987910) (by decide))
theorem Nb9_0_39 : Block 8 9432 [] 4730558799315369346 39 40 :=
  singleCase 8 4730558799315369346 39 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 39) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nb9_0_40 : Block 8 9432 [] 4730558799315369346 40 41 :=
  singleCase 8 4730558799315369346 40 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 40) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_41 : Block 8 9432 [] 4730558799315369346 41 42 :=
  singleCase 8 4730558799315369346 41 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 41) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_42 : Block 8 9432 [] 4730558799315369346 42 43 :=
  singleCase 8 4730558799315369346 42 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 42) [0, 3, 6, 0] [5, 1, 2, 0, 6, 4, 3, 7, 8] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_43 : Block 8 9432 [] 4730558799315369346 43 44 :=
  singleCase 8 4730558799315369346 43 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 43) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_44 : Block 8 9432 [] 4730558799315369346 44 45 :=
  singleCase 8 4730558799315369346 44 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 44) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_45 : Block 8 9432 [] 4730558799315369346 45 46 :=
  singleCase 8 4730558799315369346 45 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 45) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_46 : Block 8 9432 [] 4730558799315369346 46 47 :=
  singleCase 8 4730558799315369346 46 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 46) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_47 : Block 8 9432 [] 4730558799315369346 47 48 :=
  singleCase 8 4730558799315369346 47 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 47) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_48 : Block 8 9432 [] 4730558799315369346 48 49 :=
  singleCase 8 4730558799315369346 48 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 48) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_49 : Block 8 9432 [] 4730558799315369346 49 50 :=
  singleCase 8 4730558799315369346 49 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 49) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_50 : Block 8 9432 [] 4730558799315369346 50 51 :=
  singleCase 8 4730558799315369346 50 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 50) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_51 : Block 8 9432 [] 4730558799315369346 51 52 :=
  singleCase 8 4730558799315369346 51 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 51) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_52 : Block 8 9432 [] 4730558799315369346 52 53 :=
  singleCase 8 4730558799315369346 52 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 52) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_53 : Block 8 9432 [] 4730558799315369346 53 54 :=
  singleCase 8 4730558799315369346 53 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 53) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_54 : Block 8 9432 [] 4730558799315369346 54 55 :=
  singleCase 8 4730558799315369346 54 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 54) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_55 : Block 8 9432 [] 4730558799315369346 55 56 :=
  singleCase 8 4730558799315369346 55 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 55) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_56 : Block 8 9432 [] 4730558799315369346 56 57 :=
  singleCase 8 4730558799315369346 56 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 56) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_57 : Block 8 9432 [] 4730558799315369346 57 58 :=
  singleCase 8 4730558799315369346 57 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 57) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_58 : Block 8 9432 [] 4730558799315369346 58 59 :=
  singleCase 8 4730558799315369346 58 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 58) [0, 6] [5, 8, 7, 0, 6, 4, 3, 2, 1] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_59 : Block 8 9432 [] 4730558799315369346 59 60 :=
  singleCase 8 4730558799315369346 59 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 59) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_60 : Block 8 9432 [] 4730558799315369346 60 61 :=
  singleCase 8 4730558799315369346 60 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 60) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972777623574704425032) (by decide +kernel)) Nv9_616972777623574704425032) (by decide))
theorem Nb9_0_61 : Block 8 9432 [] 4730558799315369346 61 62 :=
  singleCase 8 4730558799315369346 61 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 61) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_0_62 : Block 8 9432 [] 4730558799315369346 62 63 :=
  singleCase 8 4730558799315369346 62 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 62) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972777623574704425032) (by decide +kernel)) Nv9_616972777623574704425032) (by decide))
theorem Nb9_0_63 : Block 8 9432 [] 4730558799315369346 63 64 :=
  singleCase 8 4730558799315369346 63 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 63) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_0_64 : Block 8 9432 [] 4730558799315369346 64 65 :=
  singleCase 8 4730558799315369346 64 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 64) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609176060987396) (by decide +kernel)) Nv9_616972759609176060987396) (by decide))
theorem Nb9_0_65 : Block 8 9432 [] 4730558799315369346 65 66 :=
  singleCase 8 4730558799315369346 65 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 65) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616981982981212915501698) (by decide +kernel)) Nv9_616981982981212915501698) (by decide))
theorem Nb9_0_66 : Block 8 9432 [] 4730558799315369346 66 67 :=
  singleCase 8 4730558799315369346 66 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 66) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616981982981212915763332) (by decide +kernel)) Nv9_616981982981212915763332) (by decide))
theorem Nb9_0_67 : Block 8 9432 [] 4730558799315369346 67 68 :=
  singleCase 8 4730558799315369346 67 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 67) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616981982981212915763846) (by decide +kernel)) Nv9_616981982981212915763846) (by decide))
theorem Nb9_0_68 : Block 8 9432 [] 4730558799315369346 68 69 :=
  singleCase 8 4730558799315369346 68 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 68) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_69 : Block 8 9432 [] 4730558799315369346 69 70 :=
  singleCase 8 4730558799315369346 69 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 69) [3, 5, 6, 5] [0, 1, 2, 3, 4, 6, 5, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_70 : Block 8 9432 [] 4730558799315369346 70 71 :=
  singleCase 8 4730558799315369346 70 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 70) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_71 : Block 8 9432 [] 4730558799315369346 71 72 :=
  singleCase 8 4730558799315369346 71 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 71) [3, 5, 6, 5] [0, 1, 2, 3, 4, 6, 5, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_72 : Block 8 9432 [] 4730558799315369346 72 73 :=
  singleCase 8 4730558799315369346 72 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 72) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609244780464148) (by decide +kernel)) Nv9_616972759609244780464148) (by decide))
theorem Nb9_0_73 : Block 8 9432 [] 4730558799315369346 73 74 :=
  singleCase 8 4730558799315369346 73 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 73) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_74 : Block 8 9432 [] 4730558799315369346 74 75 :=
  singleCase 8 4730558799315369346 74 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 74) [4, 0] [3, 8, 7, 4, 0, 5, 6, 2, 1] (unpack9 616972759609244780202000) (by decide +kernel)) Nv9_616972759609244780202000) (by decide))
theorem Nb9_0_75 : Block 8 9432 [] 4730558799315369346 75 76 :=
  singleCase 8 4730558799315369346 75 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 75) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_76 : Block 8 9432 [] 4730558799315369346 76 77 :=
  singleCase 8 4730558799315369346 76 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 76) [3, 5, 6, 5] [0, 1, 2, 3, 4, 6, 5, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_77 : Block 8 9432 [] 4730558799315369346 77 78 :=
  singleCase 8 4730558799315369346 77 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 77) [3, 5, 6, 5] [0, 1, 2, 3, 4, 6, 5, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_78 : Block 8 9432 [] 4730558799315369346 78 79 :=
  singleCase 8 4730558799315369346 78 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 78) [0, 6] [3, 8, 7, 0, 4, 5, 6, 2, 1] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_79 : Block 8 9432 [] 4730558799315369346 79 80 :=
  singleCase 8 4730558799315369346 79 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 79) [0, 3, 5, 8] [3, 1, 4, 0, 2, 5, 6, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_80 : Block 8 9432 [] 4730558799315369346 80 81 :=
  singleCase 8 4730558799315369346 80 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 80) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609244780464148) (by decide +kernel)) Nv9_616972759609244780464148) (by decide))
theorem Nb9_0_81 : Block 8 9432 [] 4730558799315369346 81 82 :=
  singleCase 8 4730558799315369346 81 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 81) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_82 : Block 8 9432 [] 4730558799315369346 82 83 :=
  singleCase 8 4730558799315369346 82 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 82) [5, 0] [6, 8, 7, 5, 0, 4, 3, 2, 1] (unpack9 616972759609244780202000) (by decide +kernel)) Nv9_616972759609244780202000) (by decide))
theorem Nb9_0_83 : Block 8 9432 [] 4730558799315369346 83 84 :=
  singleCase 8 4730558799315369346 83 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 83) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_84 : Block 8 9432 [] 4730558799315369346 84 85 :=
  singleCase 8 4730558799315369346 84 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 84) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_85 : Block 8 9432 [] 4730558799315369346 85 86 :=
  singleCase 8 4730558799315369346 85 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 85) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_86 : Block 8 9432 [] 4730558799315369346 86 87 :=
  singleCase 8 4730558799315369346 86 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 86) [3, 4, 5, 6, 3] [0, 8, 7, 4, 3, 6, 5, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_87 : Block 8 9432 [] 4730558799315369346 87 88 :=
  singleCase 8 4730558799315369346 87 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 87) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_88 : Block 8 9432 [] 4730558799315369346 88 89 :=
  singleCase 8 4730558799315369346 88 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 88) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759644429152553012) (by decide +kernel)) Nv9_616972759644429152553012) (by decide))
theorem Nb9_0_89 : Block 8 9432 [] 4730558799315369346 89 90 :=
  singleCase 8 4730558799315369346 89 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 89) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_0_90 : Block 8 9432 [] 4730558799315369346 90 91 :=
  singleCase 8 4730558799315369346 90 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 90) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759644429152290864) (by decide +kernel)) Nv9_616972759644429152290864) (by decide))
theorem Nb9_0_91 : Block 8 9432 [] 4730558799315369346 91 92 :=
  singleCase 8 4730558799315369346 91 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 91) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_0_92 : Block 8 9432 [] 4730558799315369346 92 93 :=
  singleCase 8 4730558799315369346 92 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 92) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_93 : Block 8 9432 [] 4730558799315369346 93 94 :=
  singleCase 8 4730558799315369346 93 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 93) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_94 : Block 8 9432 [] 4730558799315369346 94 95 :=
  singleCase 8 4730558799315369346 94 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 94) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_95 : Block 8 9432 [] 4730558799315369346 95 96 :=
  singleCase 8 4730558799315369346 95 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 95) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_96 : Block 8 9432 [] 4730558799315369346 96 97 :=
  singleCase 8 4730558799315369346 96 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 96) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_97 : Block 8 9432 [] 4730558799315369346 97 98 :=
  singleCase 8 4730558799315369346 97 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 97) [3, 4, 3, 6] [0, 1, 2, 6, 5, 3, 4, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_98 : Block 8 9432 [] 4730558799315369346 98 99 :=
  singleCase 8 4730558799315369346 98 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 98) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_99 : Block 8 9432 [] 4730558799315369346 99 100 :=
  singleCase 8 4730558799315369346 99 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 99) [3, 4, 3, 6] [0, 1, 2, 6, 5, 3, 4, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_100 : Block 8 9432 [] 4730558799315369346 100 101 :=
  singleCase 8 4730558799315369346 100 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 100) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972777623574704425032) (by decide +kernel)) Nv9_616972777623574704425032) (by decide))
theorem Nb9_0_101 : Block 8 9432 [] 4730558799315369346 101 102 :=
  singleCase 8 4730558799315369346 101 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 101) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972777623574704425546) (by decide +kernel)) Nv9_616972777623574704425546) (by decide))
theorem Nb9_0_102 : Block 8 9432 [] 4730558799315369346 102 103 :=
  singleCase 8 4730558799315369346 102 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 102) [3, 6, 0, 7] [7, 8, 0, 4, 6, 3, 5, 2, 1] (unpack9 616972759609176060987910) (by decide +kernel)) Nv9_616972759609176060987910) (by decide))
theorem Nb9_0_103 : Block 8 9432 [] 4730558799315369346 103 104 :=
  singleCase 8 4730558799315369346 103 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 103) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nb9_0_104 : Block 8 9432 [] 4730558799315369346 104 105 :=
  singleCase 8 4730558799315369346 104 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 104) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_105 : Block 8 9432 [] 4730558799315369346 105 106 :=
  singleCase 8 4730558799315369346 105 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 105) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_106 : Block 8 9432 [] 4730558799315369346 106 107 :=
  singleCase 8 4730558799315369346 106 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 106) [3, 4, 5, 6, 3] [0, 8, 7, 5, 6, 3, 4, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_107 : Block 8 9432 [] 4730558799315369346 107 108 :=
  singleCase 8 4730558799315369346 107 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 107) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_108 : Block 8 9432 [] 4730558799315369346 108 109 :=
  singleCase 8 4730558799315369346 108 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 108) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_109 : Block 8 9432 [] 4730558799315369346 109 110 :=
  singleCase 8 4730558799315369346 109 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 109) [3, 5, 6, 5] [0, 1, 2, 3, 4, 6, 5, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_110 : Block 8 9432 [] 4730558799315369346 110 111 :=
  singleCase 8 4730558799315369346 110 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 110) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_111 : Block 8 9432 [] 4730558799315369346 111 112 :=
  singleCase 8 4730558799315369346 111 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 111) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_112 : Block 8 9432 [] 4730558799315369346 112 113 :=
  singleCase 8 4730558799315369346 112 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 112) [3, 4, 3, 6] [0, 1, 2, 6, 5, 3, 4, 7, 8] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_113 : Block 8 9432 [] 4730558799315369346 113 114 :=
  singleCase 8 4730558799315369346 113 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 113) [3, 4, 3, 6] [0, 1, 2, 6, 5, 3, 4, 7, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_114 : Block 8 9432 [] 4730558799315369346 114 115 :=
  singleCase 8 4730558799315369346 114 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 114) [0, 3] [6, 8, 7, 0, 5, 4, 3, 2, 1] (unpack9 616972759609176194942984) (by decide +kernel)) Nv9_616972759609176194942984) (by decide))
theorem Nb9_0_115 : Block 8 9432 [] 4730558799315369346 115 116 :=
  singleCase 8 4730558799315369346 115 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 115) [0, 4, 6, 8] [6, 1, 5, 0, 2, 4, 3, 7, 8] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_116 : Block 8 9432 [] 4730558799315369346 116 117 :=
  singleCase 8 4730558799315369346 116 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 116) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_117 : Block 8 9432 [] 4730558799315369346 117 118 :=
  singleCase 8 4730558799315369346 117 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 117) [3, 4, 3, 6] [0, 1, 2, 6, 5, 3, 4, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_118 : Block 8 9432 [] 4730558799315369346 118 119 :=
  singleCase 8 4730558799315369346 118 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 118) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 616972777623643423901784) (by decide +kernel)) Nv9_616972777623643423901784) (by decide))
theorem Nb9_0_119 : Block 8 9432 [] 4730558799315369346 119 120 :=
  singleCase 8 4730558799315369346 119 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 119) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_120 : Block 8 9432 [] 4730558799315369346 120 121 :=
  singleCase 8 4730558799315369346 120 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 120) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609244914419736) (by decide +kernel)) Nv9_616972759609244914419736) (by decide))
theorem Nb9_0_121 : Block 8 9432 [] 4730558799315369346 121 122 :=
  singleCase 8 4730558799315369346 121 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 121) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_122 : Block 8 9432 [] 4730558799315369346 122 123 :=
  singleCase 8 4730558799315369346 122 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 122) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609176195205132) (by decide +kernel)) Nv9_616972759609176195205132) (by decide))
theorem Nb9_0_123 : Block 8 9432 [] 4730558799315369346 123 124 :=
  singleCase 8 4730558799315369346 123 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 123) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_124 : Block 8 9432 [] 4730558799315369346 124 125 :=
  singleCase 8 4730558799315369346 124 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 124) [2, 3, 0, 6, 4] [2, 1, 0, 3, 6, 4, 5, 7, 8] (unpack9 616972759609176060987910) (by decide +kernel)) Nv9_616972759609176060987910) (by decide))
theorem Nb9_0_125 : Block 8 9432 [] 4730558799315369346 125 126 :=
  singleCase 8 4730558799315369346 125 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 125) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 616982001030864650767098) (by decide +kernel)) Nv9_616982001030864650767098) (by decide))
theorem Nb9_0_126 : Block 8 9432 [] 4730558799315369346 126 127 :=
  singleCase 8 4730558799315369346 126 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 126) [0, 2] [2, 1, 0, 4, 6, 3, 5, 7, 8] (unpack9 616972759609176060987910) (by decide +kernel)) Nv9_616972759609176060987910) (by decide))
theorem Nb9_0_127 : Block 8 9432 [] 4730558799315369346 127 128 :=
  singleCase 8 4730558799315369346 127 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 127) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 616982001030864650767098) (by decide +kernel)) Nv9_616982001030864650767098) (by decide))
theorem Nb9_0_128 : Block 8 9432 [] 4730558799315369346 128 129 :=
  singleCase 8 4730558799315369346 128 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 128) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609176060725762) (by decide +kernel)) Nv9_616972759609176060725762) (by decide))
theorem Nb9_0_129 : Block 8 9432 [] 4730558799315369346 129 130 :=
  singleCase 8 4730558799315369346 129 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 129) [0, 1] [1, 0, 2, 3, 4, 5, 6, 7, 8] (unpack9 616972759609176060987910) (by decide +kernel)) Nv9_616972759609176060987910) (by decide))
theorem Nb9_0_130 : Block 8 9432 [] 4730558799315369346 130 131 :=
  singleCase 8 4730558799315369346 130 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 130) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616981982981212915501698) (by decide +kernel)) Nv9_616981982981212915501698) (by decide))
theorem Nb9_0_131 : Block 8 9432 [] 4730558799315369346 131 132 :=
  singleCase 8 4730558799315369346 131 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 131) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 621695126092045706201862) (by decide +kernel)) Nv9_621695126092045706201862) (by decide))
theorem Nb9_0_132 : Block 8 9432 [] 4730558799315369346 132 133 :=
  singleCase 8 4730558799315369346 132 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 132) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_133 : Block 8 9432 [] 4730558799315369346 133 134 :=
  singleCase 8 4730558799315369346 133 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 133) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_134 : Block 8 9432 [] 4730558799315369346 134 135 :=
  singleCase 8 4730558799315369346 134 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 134) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_135 : Block 8 9432 [] 4730558799315369346 135 136 :=
  singleCase 8 4730558799315369346 135 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 135) [1] [8, 1, 2, 7, 6, 5, 4, 3, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_136 : Block 8 9432 [] 4730558799315369346 136 137 :=
  singleCase 8 4730558799315369346 136 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 136) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_137 : Block 8 9432 [] 4730558799315369346 137 138 :=
  singleCase 8 4730558799315369346 137 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 137) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_0_138 : Block 8 9432 [] 4730558799315369346 138 139 :=
  singleCase 8 4730558799315369346 138 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 138) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_139 : Block 8 9432 [] 4730558799315369346 139 140 :=
  singleCase 8 4730558799315369346 139 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 139) [1] [8, 1, 2, 3, 7, 6, 5, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_140 : Block 8 9432 [] 4730558799315369346 140 141 :=
  singleCase 8 4730558799315369346 140 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 140) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_141 : Block 8 9432 [] 4730558799315369346 141 142 :=
  singleCase 8 4730558799315369346 141 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 141) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_142 : Block 8 9432 [] 4730558799315369346 142 143 :=
  singleCase 8 4730558799315369346 142 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 142) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_143 : Block 8 9432 [] 4730558799315369346 143 144 :=
  singleCase 8 4730558799315369346 143 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 143) [3, 6, 8] [1, 8, 7, 2, 6, 5, 4, 3, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_144 : Block 8 9432 [] 4730558799315369346 144 145 :=
  singleCase 8 4730558799315369346 144 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 144) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_145 : Block 8 9432 [] 4730558799315369346 145 146 :=
  singleCase 8 4730558799315369346 145 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 145) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_0_146 : Block 8 9432 [] 4730558799315369346 146 147 :=
  singleCase 8 4730558799315369346 146 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 146) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_147 : Block 8 9432 [] 4730558799315369346 147 148 :=
  singleCase 8 4730558799315369346 147 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 147) [1] [8, 1, 2, 6, 7, 3, 4, 5, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_148 : Block 8 9432 [] 4730558799315369346 148 149 :=
  singleCase 8 4730558799315369346 148 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 148) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_149 : Block 8 9432 [] 4730558799315369346 149 150 :=
  singleCase 8 4730558799315369346 149 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 149) [1, 3, 4, 3, 6] [8, 1, 2, 7, 6, 5, 3, 4, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_150 : Block 8 9432 [] 4730558799315369346 150 151 :=
  singleCase 8 4730558799315369346 150 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 150) [1, 5, 0, 3] [1, 8, 3, 2, 6, 5, 7, 0, 4] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_151 : Block 8 9432 [] 4730558799315369346 151 152 :=
  singleCase 8 4730558799315369346 151 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 151) [6, 5, 4] [1, 0, 4, 2, 5, 3, 6, 7, 8] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_152 : Block 8 9432 [] 4730558799315369346 152 153 :=
  singleCase 8 4730558799315369346 152 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 152) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_0_153 : Block 8 9432 [] 4730558799315369346 153 154 :=
  singleCase 8 4730558799315369346 153 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 153) [2, 4, 5, 1, 7] [8, 2, 1, 3, 5, 4, 6, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_0_154 : Block 8 9432 [] 4730558799315369346 154 155 :=
  singleCase 8 4730558799315369346 154 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 154) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_0_155 : Block 8 9432 [] 4730558799315369346 155 156 :=
  singleCase 8 4730558799315369346 155 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 155) [7, 2, 4, 5, 1] [8, 2, 1, 6, 4, 5, 3, 7, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_0_156 : Block 8 9432 [] 4730558799315369346 156 157 :=
  singleCase 8 4730558799315369346 156 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 156) [3, 4, 5, 6, 3] [0, 8, 7, 4, 3, 6, 5, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_157 : Block 8 9432 [] 4730558799315369346 157 158 :=
  singleCase 8 4730558799315369346 157 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 157) [1, 4, 3, 5, 6] [8, 1, 2, 7, 5, 6, 3, 4, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_158 : Block 8 9432 [] 4730558799315369346 158 159 :=
  singleCase 8 4730558799315369346 158 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 158) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_159 : Block 8 9432 [] 4730558799315369346 159 160 :=
  singleCase 8 4730558799315369346 159 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 159) [4, 3] [1, 8, 7, 2, 6, 5, 3, 4, 0] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_160 : Block 8 9432 [] 4730558799315369346 160 161 :=
  singleCase 8 4730558799315369346 160 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 160) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_161 : Block 8 9432 [] 4730558799315369346 161 162 :=
  singleCase 8 4730558799315369346 161 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 161) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_162 : Block 8 9432 [] 4730558799315369346 162 163 :=
  singleCase 8 4730558799315369346 162 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 162) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_163 : Block 8 9432 [] 4730558799315369346 163 164 :=
  singleCase 8 4730558799315369346 163 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 163) [1] [8, 1, 2, 7, 3, 4, 5, 6, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_164 : Block 8 9432 [] 4730558799315369346 164 165 :=
  singleCase 8 4730558799315369346 164 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 164) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_0_165 : Block 8 9432 [] 4730558799315369346 165 166 :=
  singleCase 8 4730558799315369346 165 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 165) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_0_166 : Block 8 9432 [] 4730558799315369346 166 167 :=
  singleCase 8 4730558799315369346 166 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 166) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616982001030864650767098) (by decide +kernel)) Nv9_616982001030864650767098) (by decide))
theorem Nb9_0_167 : Block 8 9432 [] 4730558799315369346 167 168 :=
  singleCase 8 4730558799315369346 167 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 167) [3, 5, 7, 3] [8, 1, 2, 4, 5, 6, 3, 7, 0] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nb9_0_168 : Block 8 9432 [] 4730558799315369346 168 169 :=
  singleCase 8 4730558799315369346 168 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 168) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_169 : Block 8 9432 [] 4730558799315369346 169 170 :=
  singleCase 8 4730558799315369346 169 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 169) [1, 3, 5, 6, 5] [8, 1, 2, 7, 3, 4, 6, 5, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_170 : Block 8 9432 [] 4730558799315369346 170 171 :=
  singleCase 8 4730558799315369346 170 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 170) [1, 4, 0, 6] [1, 8, 6, 2, 3, 4, 7, 0, 5] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_171 : Block 8 9432 [] 4730558799315369346 171 172 :=
  singleCase 8 4730558799315369346 171 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 171) [3, 4, 5] [1, 0, 5, 2, 4, 6, 3, 7, 8] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_172 : Block 8 9432 [] 4730558799315369346 172 173 :=
  singleCase 8 4730558799315369346 172 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 172) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_173 : Block 8 9432 [] 4730558799315369346 173 174 :=
  singleCase 8 4730558799315369346 173 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 173) [] [0, 1, 2, 3, 4, 5, 6, 7, 8] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_174 : Block 8 9432 [] 4730558799315369346 174 175 :=
  singleCase 8 4730558799315369346 174 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 174) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_175 : Block 8 9432 [] 4730558799315369346 175 176 :=
  singleCase 8 4730558799315369346 175 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 175) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_176 : Block 8 9432 [] 4730558799315369346 176 177 :=
  singleCase 8 4730558799315369346 176 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 176) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_177 : Block 8 9432 [] 4730558799315369346 177 178 :=
  singleCase 8 4730558799315369346 177 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 177) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_178 : Block 8 9432 [] 4730558799315369346 178 179 :=
  singleCase 8 4730558799315369346 178 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 178) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_179 : Block 8 9432 [] 4730558799315369346 179 180 :=
  singleCase 8 4730558799315369346 179 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 179) [3, 6, 8] [1, 8, 7, 2, 3, 4, 5, 6, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_180 : Block 8 9432 [] 4730558799315369346 180 181 :=
  singleCase 8 4730558799315369346 180 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 180) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_181 : Block 8 9432 [] 4730558799315369346 181 182 :=
  singleCase 8 4730558799315369346 181 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 181) [] [0, 1, 2, 6, 5, 4, 3, 7, 8] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_182 : Block 8 9432 [] 4730558799315369346 182 183 :=
  singleCase 8 4730558799315369346 182 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 182) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_183 : Block 8 9432 [] 4730558799315369346 183 184 :=
  singleCase 8 4730558799315369346 183 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 183) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_184 : Block 8 9432 [] 4730558799315369346 184 185 :=
  singleCase 8 4730558799315369346 184 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 184) [3, 4, 5, 6, 3] [0, 8, 7, 5, 6, 3, 4, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_185 : Block 8 9432 [] 4730558799315369346 185 186 :=
  singleCase 8 4730558799315369346 185 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 185) [1, 4, 3, 5, 6] [8, 1, 2, 7, 4, 3, 6, 5, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_186 : Block 8 9432 [] 4730558799315369346 186 187 :=
  singleCase 8 4730558799315369346 186 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 186) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_187 : Block 8 9432 [] 4730558799315369346 187 188 :=
  singleCase 8 4730558799315369346 187 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 187) [5, 6] [1, 8, 7, 2, 3, 4, 6, 5, 0] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_188 : Block 8 9432 [] 4730558799315369346 188 189 :=
  singleCase 8 4730558799315369346 188 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 188) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972777623574704425546) (by decide +kernel)) Nv9_616972777623574704425546) (by decide))
theorem Nb9_0_189 : Block 8 9432 [] 4730558799315369346 189 190 :=
  singleCase 8 4730558799315369346 189 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 189) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_0_190 : Block 8 9432 [] 4730558799315369346 190 191 :=
  singleCase 8 4730558799315369346 190 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 190) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972777623574704425546) (by decide +kernel)) Nv9_616972777623574704425546) (by decide))
theorem Nb9_0_191 : Block 8 9432 [] 4730558799315369346 191 192 :=
  singleCase 8 4730558799315369346 191 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 191) [2, 3] [3, 5, 7, 1, 8, 0, 2, 4, 6] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_0_192 : Block 8 9432 [] 4730558799315369346 192 193 :=
  singleCase 8 4730558799315369346 192 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 192) [0, 1] [1, 8, 2, 3, 4, 5, 6, 7, 0] (unpack9 616972759609176060987910) (by decide +kernel)) Nv9_616972759609176060987910) (by decide))
theorem Nb9_0_193 : Block 8 9432 [] 4730558799315369346 193 194 :=
  singleCase 8 4730558799315369346 193 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 193) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 621695126092045706201862) (by decide +kernel)) Nv9_621695126092045706201862) (by decide))
theorem Nb9_0_194 : Block 8 9432 [] 4730558799315369346 194 195 :=
  singleCase 8 4730558799315369346 194 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 194) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616981982981212915763846) (by decide +kernel)) Nv9_616981982981212915763846) (by decide))
theorem Nb9_0_195 : Block 8 9432 [] 4730558799315369346 195 196 :=
  singleCase 8 4730558799315369346 195 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 195) [1] [8, 1, 2, 3, 4, 5, 6, 7, 0] (unpack9 616981982981212915763846) (by decide +kernel)) Nv9_616981982981212915763846) (by decide))
theorem Nb9_0_196 : Block 8 9432 [] 4730558799315369346 196 197 :=
  singleCase 8 4730558799315369346 196 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 196) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_197 : Block 8 9432 [] 4730558799315369346 197 198 :=
  singleCase 8 4730558799315369346 197 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 197) [5, 6, 8] [1, 8, 7, 2, 5, 6, 4, 3, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_198 : Block 8 9432 [] 4730558799315369346 198 199 :=
  singleCase 8 4730558799315369346 198 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 198) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_199 : Block 8 9432 [] 4730558799315369346 199 200 :=
  singleCase 8 4730558799315369346 199 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 199) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_200 : Block 8 9432 [] 4730558799315369346 200 201 :=
  singleCase 8 4730558799315369346 200 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 200) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_201 : Block 8 9432 [] 4730558799315369346 201 202 :=
  singleCase 8 4730558799315369346 201 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 201) [3, 6, 8] [1, 8, 7, 3, 2, 6, 5, 4, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_202 : Block 8 9432 [] 4730558799315369346 202 203 :=
  singleCase 8 4730558799315369346 202 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 202) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_203 : Block 8 9432 [] 4730558799315369346 203 204 :=
  singleCase 8 4730558799315369346 203 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 203) [4, 3] [1, 8, 7, 4, 2, 6, 5, 3, 0] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_0_204 : Block 8 9432 [] 4730558799315369346 204 205 :=
  singleCase 8 4730558799315369346 204 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 204) [5, 6] [0, 8, 7, 3, 4, 6, 5, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_205 : Block 8 9432 [] 4730558799315369346 205 206 :=
  singleCase 8 4730558799315369346 205 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 205) [1, 3, 5, 6, 5] [8, 1, 2, 7, 5, 6, 4, 3, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_206 : Block 8 9432 [] 4730558799315369346 206 207 :=
  singleCase 8 4730558799315369346 206 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 206) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_207 : Block 8 9432 [] 4730558799315369346 207 208 :=
  singleCase 8 4730558799315369346 207 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 207) [3, 6] [1, 8, 7, 2, 6, 5, 4, 3, 0] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_208 : Block 8 9432 [] 4730558799315369346 208 209 :=
  singleCase 8 4730558799315369346 208 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 208) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_209 : Block 8 9432 [] 4730558799315369346 209 210 :=
  singleCase 8 4730558799315369346 209 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 209) [3, 6, 8] [1, 8, 7, 6, 2, 3, 4, 5, 0] (unpack9 616972759609244780464662) (by decide +kernel)) Nv9_616972759609244780464662) (by decide))
theorem Nb9_0_210 : Block 8 9432 [] 4730558799315369346 210 211 :=
  singleCase 8 4730558799315369346 210 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 210) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609244780202514) (by decide +kernel)) Nv9_616972759609244780202514) (by decide))
theorem Nb9_0_211 : Block 8 9432 [] 4730558799315369346 211 212 :=
  singleCase 8 4730558799315369346 211 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 211) [5, 6] [1, 8, 7, 5, 2, 3, 4, 6, 0] (unpack9 621695126092114425416466) (by decide +kernel)) Nv9_621695126092114425416466) (by decide))
theorem Nb9_0_212 : Block 8 9432 [] 4730558799315369346 212 213 :=
  singleCase 8 4730558799315369346 212 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 212) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_213 : Block 8 9432 [] 4730558799315369346 213 214 :=
  singleCase 8 4730558799315369346 213 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 213) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_214 : Block 8 9432 [] 4730558799315369346 214 215 :=
  singleCase 8 4730558799315369346 214 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 214) [0, 3, 5, 8, 1] [4, 1, 3, 0, 7, 5, 6, 2, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_215 : Block 8 9432 [] 4730558799315369346 215 216 :=
  singleCase 8 4730558799315369346 215 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 215) [0, 1, 2, 4, 5, 3] [2, 0, 5, 1, 7, 3, 6, 4, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_216 : Block 8 9432 [] 4730558799315369346 216 217 :=
  singleCase 8 4730558799315369346 216 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 216) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_0_217 : Block 8 9432 [] 4730558799315369346 217 218 :=
  singleCase 8 4730558799315369346 217 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 217) [2, 4, 5, 7, 8] [1, 7, 8, 5, 3, 6, 4, 2, 0] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_0_218 : Block 8 9432 [] 4730558799315369346 218 219 :=
  singleCase 8 4730558799315369346 218 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 218) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759644429152291378) (by decide +kernel)) Nv9_616972759644429152291378) (by decide))
theorem Nb9_0_219 : Block 8 9432 [] 4730558799315369346 219 220 :=
  singleCase 8 4730558799315369346 219 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 219) [3, 2, 1, 7, 4, 5] [8, 2, 1, 3, 6, 4, 5, 7, 0] (unpack9 616972759644429152553526) (by decide +kernel)) Nv9_616972759644429152553526) (by decide))
theorem Nb9_0_220 : Block 8 9432 [] 4730558799315369346 220 221 :=
  singleCase 8 4730558799315369346 220 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 220) [3, 4, 5, 6, 3] [0, 8, 7, 4, 3, 6, 5, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_221 : Block 8 9432 [] 4730558799315369346 221 222 :=
  singleCase 8 4730558799315369346 221 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 221) [3, 4, 3, 6] [0, 1, 2, 4, 3, 5, 6, 7, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_222 : Block 8 9432 [] 4730558799315369346 222 223 :=
  singleCase 8 4730558799315369346 222 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 222) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_223 : Block 8 9432 [] 4730558799315369346 223 224 :=
  singleCase 8 4730558799315369346 223 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 223) [4, 3, 8] [1, 8, 7, 2, 6, 5, 3, 4, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_224 : Block 8 9432 [] 4730558799315369346 224 225 :=
  singleCase 8 4730558799315369346 224 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 224) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_225 : Block 8 9432 [] 4730558799315369346 225 226 :=
  singleCase 8 4730558799315369346 225 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 225) [4, 3, 8] [1, 8, 7, 2, 4, 3, 5, 6, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_226 : Block 8 9432 [] 4730558799315369346 226 227 :=
  singleCase 8 4730558799315369346 226 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 226) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_227 : Block 8 9432 [] 4730558799315369346 227 228 :=
  singleCase 8 4730558799315369346 227 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 227) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_228 : Block 8 9432 [] 4730558799315369346 228 229 :=
  singleCase 8 4730558799315369346 228 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 228) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972777658827795991162) (by decide +kernel)) Nv9_616972777658827795991162) (by decide))
theorem Nb9_0_229 : Block 8 9432 [] 4730558799315369346 229 230 :=
  singleCase 8 4730558799315369346 229 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 229) [7, 3, 6] [3, 5, 2, 7, 0, 1, 8, 4, 6] (unpack9 621695144106444349639498) (by decide +kernel)) Nv9_621695144106444349639498) (by decide))
theorem Nb9_0_230 : Block 8 9432 [] 4730558799315369346 230 231 :=
  singleCase 8 4730558799315369346 230 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 230) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616982001030864650767098) (by decide +kernel)) Nv9_616982001030864650767098) (by decide))
theorem Nb9_0_231 : Block 8 9432 [] 4730558799315369346 231 232 :=
  singleCase 8 4730558799315369346 231 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 231) [0, 3, 5, 8] [8, 1, 2, 4, 5, 6, 3, 0, 7] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nb9_0_232 : Block 8 9432 [] 4730558799315369346 232 233 :=
  singleCase 8 4730558799315369346 232 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 232) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_233 : Block 8 9432 [] 4730558799315369346 233 234 :=
  singleCase 8 4730558799315369346 233 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 233) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_234 : Block 8 9432 [] 4730558799315369346 234 235 :=
  singleCase 8 4730558799315369346 234 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 234) [0, 6, 4, 8, 1] [5, 1, 6, 0, 7, 4, 3, 2, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_235 : Block 8 9432 [] 4730558799315369346 235 236 :=
  singleCase 8 4730558799315369346 235 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 235) [0, 1, 2, 5, 4, 6] [2, 0, 4, 1, 7, 6, 3, 5, 8] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_236 : Block 8 9432 [] 4730558799315369346 236 237 :=
  singleCase 8 4730558799315369346 236 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 236) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_237 : Block 8 9432 [] 4730558799315369346 237 238 :=
  singleCase 8 4730558799315369346 237 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 237) [2, 6] [6, 4, 7, 2, 0, 8, 1, 5, 3] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_238 : Block 8 9432 [] 4730558799315369346 238 239 :=
  singleCase 8 4730558799315369346 238 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 238) [2, 3, 5, 7, 8] [1, 7, 8, 6, 5, 3, 2, 4, 0] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_239 : Block 8 9432 [] 4730558799315369346 239 240 :=
  singleCase 8 4730558799315369346 239 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 239) [4, 3, 5, 6] [0, 1, 2, 4, 3, 6, 5, 7, 8] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_240 : Block 8 9432 [] 4730558799315369346 240 241 :=
  singleCase 8 4730558799315369346 240 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 240) [4, 3] [0, 8, 7, 6, 5, 3, 4, 2, 1] (unpack9 616972759609244914682398) (by decide +kernel)) Nv9_616972759609244914682398) (by decide))
theorem Nb9_0_241 : Block 8 9432 [] 4730558799315369346 241 242 :=
  singleCase 8 4730558799315369346 241 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 241) [1, 3, 4, 3, 6] [8, 1, 2, 7, 4, 3, 5, 6, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_242 : Block 8 9432 [] 4730558799315369346 242 243 :=
  singleCase 8 4730558799315369346 242 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 242) [3, 6] [0, 8, 7, 6, 5, 4, 3, 2, 1] (unpack9 616972759609176194943498) (by decide +kernel)) Nv9_616972759609176194943498) (by decide))
theorem Nb9_0_243 : Block 8 9432 [] 4730558799315369346 243 244 :=
  singleCase 8 4730558799315369346 243 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 243) [3, 6] [1, 8, 7, 2, 3, 4, 5, 6, 0] (unpack9 621695126092045840157450) (by decide +kernel)) Nv9_621695126092045840157450) (by decide))
theorem Nb9_0_244 : Block 8 9432 [] 4730558799315369346 244 245 :=
  singleCase 8 4730558799315369346 244 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 244) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_245 : Block 8 9432 [] 4730558799315369346 245 246 :=
  singleCase 8 4730558799315369346 245 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 245) [2, 3] [3, 5, 7, 2, 0, 8, 1, 4, 6] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_246 : Block 8 9432 [] 4730558799315369346 246 247 :=
  singleCase 8 4730558799315369346 246 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 246) [2, 6, 4, 7, 8] [1, 7, 8, 3, 4, 6, 2, 5, 0] (unpack9 616972777623643423902298) (by decide +kernel)) Nv9_616972777623643423902298) (by decide))
theorem Nb9_0_247 : Block 8 9432 [] 4730558799315369346 247 248 :=
  singleCase 8 4730558799315369346 247 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 247) [4, 3, 5, 6] [0, 1, 2, 5, 6, 3, 4, 7, 8] (unpack9 621695144106513069116250) (by decide +kernel)) Nv9_621695144106513069116250) (by decide))
theorem Nb9_0_248 : Block 8 9432 [] 4730558799315369346 248 249 :=
  singleCase 8 4730558799315369346 248 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 248) [3, 4, 5, 6, 3] [0, 8, 7, 5, 6, 3, 4, 2, 1] (unpack9 616972759609244914420250) (by decide +kernel)) Nv9_616972759609244914420250) (by decide))
theorem Nb9_0_249 : Block 8 9432 [] 4730558799315369346 249 250 :=
  singleCase 8 4730558799315369346 249 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 249) [3, 5, 6, 5] [0, 1, 2, 5, 6, 4, 3, 7, 8] (unpack9 621695126092114559634202) (by decide +kernel)) Nv9_621695126092114559634202) (by decide))
theorem Nb9_0_250 : Block 8 9432 [] 4730558799315369346 250 251 :=
  singleCase 8 4730558799315369346 250 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 250) [5, 6] [0, 8, 7, 5, 6, 4, 3, 2, 1] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_251 : Block 8 9432 [] 4730558799315369346 251 252 :=
  singleCase 8 4730558799315369346 251 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 251) [5, 6, 8] [1, 8, 7, 2, 3, 4, 6, 5, 0] (unpack9 616972759609176195205646) (by decide +kernel)) Nv9_616972759609176195205646) (by decide))
theorem Nb9_0_252 : Block 8 9432 [] 4730558799315369346 252 253 :=
  singleCase 8 4730558799315369346 252 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 252) [3, 6] [0, 8, 7, 3, 4, 5, 6, 2, 1] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nb9_0_253 : Block 8 9432 [] 4730558799315369346 253 254 :=
  singleCase 8 4730558799315369346 253 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 253) [1, 0, 3, 5] [1, 8, 7, 3, 5, 6, 4, 0, 2] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nb9_0_254 : Block 8 9432 [] 4730558799315369346 254 255 :=
  singleCase 8 4730558799315369346 254 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 254) [4, 3] [0, 8, 7, 4, 3, 5, 6, 2, 1] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nb9_0_255 : Block 8 9432 [] 4730558799315369346 255 256 :=
  singleCase 8 4730558799315369346 255 (low 9432 [] (Maps.value (certify 9 (extend (unpack 4730558799315369346) 255) [2, 3, 5] [1, 8, 7, 3, 5, 6, 4, 2, 0] (unpack9 616972777623574704687694) (by decide +kernel)) Nv9_616972777623574704687694) (by decide))
theorem Nrow9_0 : Block 8 9432 [] 4730558799315369346 0 256 :=
  (merge (merge (merge (merge (merge (merge (merge (merge Nb9_0_0 Nb9_0_1) (merge Nb9_0_2 Nb9_0_3)) (merge (merge Nb9_0_4 Nb9_0_5) (merge Nb9_0_6 Nb9_0_7))) (merge (merge (merge Nb9_0_8 Nb9_0_9) (merge Nb9_0_10 Nb9_0_11)) (merge (merge Nb9_0_12 Nb9_0_13) (merge Nb9_0_14 Nb9_0_15)))) (merge (merge (merge (merge Nb9_0_16 Nb9_0_17) (merge Nb9_0_18 Nb9_0_19)) (merge (merge Nb9_0_20 Nb9_0_21) (merge Nb9_0_22 Nb9_0_23))) (merge (merge (merge Nb9_0_24 Nb9_0_25) (merge Nb9_0_26 Nb9_0_27)) (merge (merge Nb9_0_28 Nb9_0_29) (merge Nb9_0_30 Nb9_0_31))))) (merge (merge (merge (merge (merge Nb9_0_32 Nb9_0_33) (merge Nb9_0_34 Nb9_0_35)) (merge (merge Nb9_0_36 Nb9_0_37) (merge Nb9_0_38 Nb9_0_39))) (merge (merge (merge Nb9_0_40 Nb9_0_41) (merge Nb9_0_42 Nb9_0_43)) (merge (merge Nb9_0_44 Nb9_0_45) (merge Nb9_0_46 Nb9_0_47)))) (merge (merge (merge (merge Nb9_0_48 Nb9_0_49) (merge Nb9_0_50 Nb9_0_51)) (merge (merge Nb9_0_52 Nb9_0_53) (merge Nb9_0_54 Nb9_0_55))) (merge (merge (merge Nb9_0_56 Nb9_0_57) (merge Nb9_0_58 Nb9_0_59)) (merge (merge Nb9_0_60 Nb9_0_61) (merge Nb9_0_62 Nb9_0_63)))))) (merge (merge (merge (merge (merge (merge Nb9_0_64 Nb9_0_65) (merge Nb9_0_66 Nb9_0_67)) (merge (merge Nb9_0_68 Nb9_0_69) (merge Nb9_0_70 Nb9_0_71))) (merge (merge (merge Nb9_0_72 Nb9_0_73) (merge Nb9_0_74 Nb9_0_75)) (merge (merge Nb9_0_76 Nb9_0_77) (merge Nb9_0_78 Nb9_0_79)))) (merge (merge (merge (merge Nb9_0_80 Nb9_0_81) (merge Nb9_0_82 Nb9_0_83)) (merge (merge Nb9_0_84 Nb9_0_85) (merge Nb9_0_86 Nb9_0_87))) (merge (merge (merge Nb9_0_88 Nb9_0_89) (merge Nb9_0_90 Nb9_0_91)) (merge (merge Nb9_0_92 Nb9_0_93) (merge Nb9_0_94 Nb9_0_95))))) (merge (merge (merge (merge (merge Nb9_0_96 Nb9_0_97) (merge Nb9_0_98 Nb9_0_99)) (merge (merge Nb9_0_100 Nb9_0_101) (merge Nb9_0_102 Nb9_0_103))) (merge (merge (merge Nb9_0_104 Nb9_0_105) (merge Nb9_0_106 Nb9_0_107)) (merge (merge Nb9_0_108 Nb9_0_109) (merge Nb9_0_110 Nb9_0_111)))) (merge (merge (merge (merge Nb9_0_112 Nb9_0_113) (merge Nb9_0_114 Nb9_0_115)) (merge (merge Nb9_0_116 Nb9_0_117) (merge Nb9_0_118 Nb9_0_119))) (merge (merge (merge Nb9_0_120 Nb9_0_121) (merge Nb9_0_122 Nb9_0_123)) (merge (merge Nb9_0_124 Nb9_0_125) (merge Nb9_0_126 Nb9_0_127))))))) (merge (merge (merge (merge (merge (merge (merge Nb9_0_128 Nb9_0_129) (merge Nb9_0_130 Nb9_0_131)) (merge (merge Nb9_0_132 Nb9_0_133) (merge Nb9_0_134 Nb9_0_135))) (merge (merge (merge Nb9_0_136 Nb9_0_137) (merge Nb9_0_138 Nb9_0_139)) (merge (merge Nb9_0_140 Nb9_0_141) (merge Nb9_0_142 Nb9_0_143)))) (merge (merge (merge (merge Nb9_0_144 Nb9_0_145) (merge Nb9_0_146 Nb9_0_147)) (merge (merge Nb9_0_148 Nb9_0_149) (merge Nb9_0_150 Nb9_0_151))) (merge (merge (merge Nb9_0_152 Nb9_0_153) (merge Nb9_0_154 Nb9_0_155)) (merge (merge Nb9_0_156 Nb9_0_157) (merge Nb9_0_158 Nb9_0_159))))) (merge (merge (merge (merge (merge Nb9_0_160 Nb9_0_161) (merge Nb9_0_162 Nb9_0_163)) (merge (merge Nb9_0_164 Nb9_0_165) (merge Nb9_0_166 Nb9_0_167))) (merge (merge (merge Nb9_0_168 Nb9_0_169) (merge Nb9_0_170 Nb9_0_171)) (merge (merge Nb9_0_172 Nb9_0_173) (merge Nb9_0_174 Nb9_0_175)))) (merge (merge (merge (merge Nb9_0_176 Nb9_0_177) (merge Nb9_0_178 Nb9_0_179)) (merge (merge Nb9_0_180 Nb9_0_181) (merge Nb9_0_182 Nb9_0_183))) (merge (merge (merge Nb9_0_184 Nb9_0_185) (merge Nb9_0_186 Nb9_0_187)) (merge (merge Nb9_0_188 Nb9_0_189) (merge Nb9_0_190 Nb9_0_191)))))) (merge (merge (merge (merge (merge (merge Nb9_0_192 Nb9_0_193) (merge Nb9_0_194 Nb9_0_195)) (merge (merge Nb9_0_196 Nb9_0_197) (merge Nb9_0_198 Nb9_0_199))) (merge (merge (merge Nb9_0_200 Nb9_0_201) (merge Nb9_0_202 Nb9_0_203)) (merge (merge Nb9_0_204 Nb9_0_205) (merge Nb9_0_206 Nb9_0_207)))) (merge (merge (merge (merge Nb9_0_208 Nb9_0_209) (merge Nb9_0_210 Nb9_0_211)) (merge (merge Nb9_0_212 Nb9_0_213) (merge Nb9_0_214 Nb9_0_215))) (merge (merge (merge Nb9_0_216 Nb9_0_217) (merge Nb9_0_218 Nb9_0_219)) (merge (merge Nb9_0_220 Nb9_0_221) (merge Nb9_0_222 Nb9_0_223))))) (merge (merge (merge (merge (merge Nb9_0_224 Nb9_0_225) (merge Nb9_0_226 Nb9_0_227)) (merge (merge Nb9_0_228 Nb9_0_229) (merge Nb9_0_230 Nb9_0_231))) (merge (merge (merge Nb9_0_232 Nb9_0_233) (merge Nb9_0_234 Nb9_0_235)) (merge (merge Nb9_0_236 Nb9_0_237) (merge Nb9_0_238 Nb9_0_239)))) (merge (merge (merge (merge Nb9_0_240 Nb9_0_241) (merge Nb9_0_242 Nb9_0_243)) (merge (merge Nb9_0_244 Nb9_0_245) (merge Nb9_0_246 Nb9_0_247))) (merge (merge (merge Nb9_0_248 Nb9_0_249) (merge Nb9_0_250 Nb9_0_251)) (merge (merge Nb9_0_252 Nb9_0_253) (merge Nb9_0_254 Nb9_0_255))))))))
end NineCeiling
