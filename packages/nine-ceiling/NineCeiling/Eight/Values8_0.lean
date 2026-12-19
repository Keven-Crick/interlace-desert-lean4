module
public import NineCeiling.Eight.Values
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Ev8_5233833869351470080 : Value 8 (unpack 5233833869351470080) 2192 :=
  value_iso (x:=1096) (y:=1096) 7 (unpack 5233833869351470080) (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351470080)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351470080) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
theorem Ev8_5233833869351470338 : Value 8 (unpack 5233833869351470338) 2936 :=
  value_node (x:=1096) (y:=1096) (w:=744) 7 (unpack 5233833869351470338) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351470338)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351470338) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869351470338) 1) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10221232264449024) (by decide +kernel)) Ev7_10221232264449024)
theorem Ev8_5233833869351535620 : Value 8 (unpack 5233833869351535620) 2896 :=
  value_node (x:=1096) (y:=1096) (w:=704) 7 (unpack 5233833869351535620) 1 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351535620)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351535620) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869351535620) 2) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331742388256) (by decide +kernel)) Ev7_10222331742388256)
theorem Ev8_5233833869351535878 : Value 8 (unpack 5233833869351535878) 3088 :=
  value_node (x:=1096) (y:=984) (w:=1008) 7 (unpack 5233833869351535878) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351535878)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351535878) 0)) [1, 4] [0, 4, 5, 3, 1, 2, 6] (unpack 10221232264514564) (by decide +kernel)) Ev7_10221232264514564)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869351535878) 1) 0)) [2, 4, 6, 2] [0, 1, 3, 6, 2, 5, 4] (unpack 10221232264449282) (by decide +kernel)) Ev7_10221232264449282)
theorem Ev8_5233833869368247562 : Value 8 (unpack 5233833869368247562) 3092 :=
  value_node (x:=1096) (y:=1052) (w:=944) 7 (unpack 5233833869368247562) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869368247562)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869368247562) 0)) [2, 6, 1, 0] [4, 3, 5, 0, 1, 6, 2] (unpack 10221232264514822) (by decide +kernel)) Ev7_10221232264514822)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869368247562) 1) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10225630312990724) (by decide +kernel)) Ev7_10225630312990724)
theorem Ev8_5233833869368312844 : Value 8 (unpack 5233833869368312844) 3032 :=
  value_node (x:=1096) (y:=1056) (w:=880) 7 (unpack 5233833869368312844) 1 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869368312844)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869368312844) 0)) [0] [4, 0, 5, 1, 3, 2, 6] (unpack 10221236559481876) (by decide +kernel)) Ev7_10221236559481876)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869368312844) 2) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331674952740) (by decide +kernel)) Ev7_10222331674952740)
theorem Ev8_5233833873663280156 : Value 8 (unpack 5233833873663280156) 3024 :=
  value_node (x:=1096) (y:=864) (w:=1064) 7 (unpack 5233833873663280156) 1 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833873663280156)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833873663280156) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331674755362) (by decide +kernel)) Ev7_10222331674755362)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833873663280156) 2) 0)) [1] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331792919596) (by decide +kernel)) Ev7_10222331792919596)
theorem Ev8_5233834968863163686 : Value 8 (unpack 5233834968863163686) 3156 :=
  value_node (x:=1096) (y:=1008) (w:=1052) 7 (unpack 5233834968863163686) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233834968863163686)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233834968863163686) 0)) [0, 1] [3, 1, 2, 4, 0, 5, 6] (unpack 10221232264449282) (by decide +kernel)) Ev7_10221232264449282)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233834968863163686) 1) 0)) [0, 4, 0, 5] [5, 6, 1, 2, 3, 0, 4] (unpack 10221232264514822) (by decide +kernel)) Ev7_10221232264514822)
theorem Ev8_5233834968879875370 : Value 8 (unpack 5233834968879875370) 3160 :=
  value_node (x:=1096) (y:=1096) (w:=968) 7 (unpack 5233834968879875370) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233834968879875370)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233834968879875370) 0)) [1, 3, 1] [0, 3, 2, 1, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233834968879875370) 1) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10207930753816596) (by decide +kernel)) Ev7_10207930753816596)
theorem Ev8_5234115344328180800 : Value 8 (unpack 5234115344328180800) 2848 :=
  value_node (x:=1096) (y:=1096) (w:=656) 7 (unpack 5234115344328180800) 5 (by decide)
    (Maps.value (certify 7 (trim (unpack 5234115344328180800)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5234115344328180800) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5234115344328180800) 6) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 1125934640532738) (by decide +kernel)) Ev7_1125934640532738)
theorem Ev8_5305892562901026210 : Value 8 (unpack 5305892562901026210) 2936 :=
  value_node (x:=1096) (y:=1096) (w:=744) 7 (unpack 5305892562901026210) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5305892562901026210)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5305892562901026210) 0)) [5] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5305892562901026210) 1) 0)) [1, 2] [5, 3, 1, 6, 0, 4, 2] (unpack 10221232264449024) (by decide +kernel)) Ev7_10221232264449024)
theorem Ev8_5305892562917868974 : Value 8 (unpack 5305892562917868974) 3248 :=
  value_node (x:=1096) (y:=1096) (w:=1056) 7 (unpack 5305892562917868974) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5305892562917868974)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5305892562917868974) 0)) [3, 5] [0, 2, 1, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5305892562917868974) 1) 0)) [1, 5] [3, 6, 4, 0, 5, 1, 2] (unpack 10221236559481876) (by decide +kernel)) Ev7_10221236559481876)
theorem Ev8_5305892567212836286 : Value 8 (unpack 5305892567212836286) 3256 :=
  value_node (x:=1096) (y:=1064) (w:=1096) 7 (unpack 5305892567212836286) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5305892567212836286)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5305892567212836286) 0)) [0, 2] [3, 5, 2, 6, 1, 4, 0] (unpack 10222331792919596) (by decide +kernel)) Ev7_10222331792919596)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5305892567212836286) 1) 0)) [4, 5, 6, 4] [1, 0, 4, 6, 2, 5, 3] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
theorem Ev8_5306174037877736930 : Value 8 (unpack 5306174037877736930) 2984 :=
  value_node (x:=1096) (y:=792) (w:=1096) 7 (unpack 5306174037877736930) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5306174037877736930)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5306174037877736930) 0)) [0] [5, 1, 0, 4, 3, 2, 6] (unpack 10786389831089152) (by decide +kernel)) Ev7_10786389831089152)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5306174037877736930) 1) 0)) [5, 0] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) Ev7_10222331776077090)
end NineCeiling
