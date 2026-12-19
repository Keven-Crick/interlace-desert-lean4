module
public import StabilizerHalfLaw.Search
@[expose] public section
namespace StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
-- Each path and permutation is checked against its source and target.
-- The auxiliary values below use only shorter previously certified rows.
theorem v0_0 : Value 0 (unpack 0) 1 :=
  value_nil
theorem v1_0 : Value 1 (unpack 0) 2 :=
  value_iso (x:=1) (y:=1) 0 (unpack 0) (by decide)
    (Maps.value (certify 0 (trim (unpack 0)) [] [] (unpack 0) (by decide +kernel)) v0_0)
    (Maps.value (certify 0 (trim (toggle (unpack 0) 0)) [] [] (unpack 0) (by decide +kernel)) v0_0)
theorem v2_0 : Value 2 (unpack 0) 4 :=
  value_iso (x:=2) (y:=2) 1 (unpack 0) (by decide)
    (Maps.value (certify 1 (trim (unpack 0)) [] [0] (unpack 0) (by decide +kernel)) v1_0)
    (Maps.value (certify 1 (trim (toggle (unpack 0) 0)) [] [0] (unpack 0) (by decide +kernel)) v1_0)
theorem v2_258 : Value 2 (unpack 258) 6 :=
  value_node (x:=2) (y:=2) (w:=2) 1 (unpack 258) 0 (by decide)
    (Maps.value (certify 1 (trim (unpack 258)) [] [0] (unpack 0) (by decide +kernel)) v1_0)
    (Maps.value (certify 1 (trim (toggle (unpack 258) 0)) [] [0] (unpack 0) (by decide +kernel)) v1_0)
    (Maps.value (certify 1 (trim (toggle (toggle (unpack 258) 1) 0)) [] [0] (unpack 0) (by decide +kernel)) v1_0)
theorem v3_132096 : Value 3 (unpack 132096) 12 :=
  value_iso (x:=6) (y:=6) 2 (unpack 132096) (by decide)
    (Maps.value (certify 2 (trim (unpack 132096)) [] [0, 1] (unpack 258) (by decide +kernel)) v2_258)
    (Maps.value (certify 2 (trim (toggle (unpack 132096) 0)) [] [0, 1] (unpack 258) (by decide +kernel)) v2_258)
theorem v3_132354 : Value 3 (unpack 132354) 16 :=
  value_node (x:=6) (y:=6) (w:=4) 2 (unpack 132354) 0 (by decide)
    (Maps.value (certify 2 (trim (unpack 132354)) [] [0, 1] (unpack 258) (by decide +kernel)) v2_258)
    (Maps.value (certify 2 (trim (toggle (unpack 132354) 0)) [] [0, 1] (unpack 258) (by decide +kernel)) v2_258)
    (Maps.value (certify 2 (trim (toggle (toggle (unpack 132354) 1) 0)) [] [0, 1] (unpack 0) (by decide +kernel)) v2_0)
theorem v3_0 : Value 3 (unpack 0) 8 :=
  value_iso (x:=4) (y:=4) 2 (unpack 0) (by decide)
    (Maps.value (certify 2 (trim (unpack 0)) [] [0, 1] (unpack 0) (by decide +kernel)) v2_0)
    (Maps.value (certify 2 (trim (toggle (unpack 0) 0)) [] [0, 1] (unpack 0) (by decide +kernel)) v2_0)
theorem v4_67765248 : Value 4 (unpack 67765248) 32 :=
  value_iso (x:=16) (y:=16) 3 (unpack 67765248) (by decide)
    (Maps.value (certify 3 (trim (unpack 67765248)) [] [0, 1, 2] (unpack 132354) (by decide +kernel)) v3_132354)
    (Maps.value (certify 3 (trim (toggle (unpack 67765248) 0)) [] [0, 1, 2] (unpack 132354) (by decide +kernel)) v3_132354)
theorem v4_67765506 : Value 4 (unpack 67765506) 44 :=
  value_node (x:=16) (y:=16) (w:=12) 3 (unpack 67765506) 0 (by decide)
    (Maps.value (certify 3 (trim (unpack 67765506)) [] [0, 1, 2] (unpack 132354) (by decide +kernel)) v3_132354)
    (Maps.value (certify 3 (trim (toggle (unpack 67765506) 0)) [] [0, 1, 2] (unpack 132354) (by decide +kernel)) v3_132354)
    (Maps.value (certify 3 (trim (toggle (toggle (unpack 67765506) 1) 0)) [] [0, 1, 2] (unpack 132096) (by decide +kernel)) v3_132096)
theorem v4_67830788 : Value 4 (unpack 67830788) 40 :=
  value_node (x:=16) (y:=16) (w:=8) 3 (unpack 67830788) 1 (by decide)
    (Maps.value (certify 3 (trim (unpack 67830788)) [] [0, 1, 2] (unpack 132354) (by decide +kernel)) v3_132354)
    (Maps.value (certify 3 (trim (toggle (unpack 67830788) 0)) [] [0, 1, 2] (unpack 132354) (by decide +kernel)) v3_132354)
    (Maps.value (certify 3 (trim (toggle (toggle (unpack 67830788) 2) 0)) [] [0, 1, 2] (unpack 0) (by decide +kernel)) v3_0)
theorem v4_67633152 : Value 4 (unpack 67633152) 24 :=
  value_iso (x:=12) (y:=12) 3 (unpack 67633152) (by decide)
    (Maps.value (certify 3 (trim (unpack 67633152)) [] [0, 1, 2] (unpack 132096) (by decide +kernel)) v3_132096)
    (Maps.value (certify 3 (trim (toggle (unpack 67633152) 0)) [] [0, 1, 2] (unpack 132096) (by decide +kernel)) v3_132096)
theorem v4_0 : Value 4 (unpack 0) 16 :=
  value_iso (x:=8) (y:=8) 3 (unpack 0) (by decide)
    (Maps.value (certify 3 (trim (unpack 0)) [] [0, 1, 2] (unpack 0) (by decide +kernel)) v3_0)
    (Maps.value (certify 3 (trim (toggle (unpack 0) 0)) [] [0, 1, 2] (unpack 0) (by decide +kernel)) v3_0)
theorem v5_34695939072 : Value 5 (unpack 34695939072) 88 :=
  value_iso (x:=44) (y:=44) 4 (unpack 34695939072) (by decide)
    (Maps.value (certify 4 (trim (unpack 34695939072)) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
    (Maps.value (certify 4 (trim (toggle (unpack 34695939072) 0)) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
theorem v5_34695939330 : Value 5 (unpack 34695939330) 120 :=
  value_node (x:=44) (y:=44) (w:=32) 4 (unpack 34695939330) 0 (by decide)
    (Maps.value (certify 4 (trim (unpack 34695939330)) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
    (Maps.value (certify 4 (trim (toggle (unpack 34695939330) 0)) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
    (Maps.value (certify 4 (trim (toggle (toggle (unpack 34695939330) 1) 0)) [] [0, 1, 2, 3] (unpack 67765248) (by decide +kernel)) v4_67765248)
theorem v5_34696004612 : Value 5 (unpack 34696004612) 112 :=
  value_node (x:=44) (y:=44) (w:=24) 4 (unpack 34696004612) 1 (by decide)
    (Maps.value (certify 4 (trim (unpack 34696004612)) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
    (Maps.value (certify 4 (trim (toggle (unpack 34696004612) 0)) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
    (Maps.value (certify 4 (trim (toggle (toggle (unpack 34696004612) 2) 0)) [] [0, 1, 2, 3] (unpack 67633152) (by decide +kernel)) v4_67633152)
theorem v5_38990906642 : Value 5 (unpack 38990906642) 132 :=
  value_node (x:=44) (y:=44) (w:=44) 4 (unpack 38990906642) 0 (by decide)
    (Maps.value (certify 4 (trim (unpack 38990906642)) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
    (Maps.value (certify 4 (trim (toggle (unpack 38990906642) 0)) [0, 1, 0] [2, 0, 1, 3] (unpack 67765506) (by decide +kernel)) v4_67765506)
    (Maps.value (certify 4 (trim (toggle (toggle (unpack 38990906642) 1) 0)) [1] [0, 3, 1, 2] (unpack 67765506) (by decide +kernel)) v4_67765506)
theorem v5_34695806976 : Value 5 (unpack 34695806976) 64 :=
  value_iso (x:=32) (y:=32) 4 (unpack 34695806976) (by decide)
    (Maps.value (certify 4 (trim (unpack 34695806976)) [] [0, 1, 2, 3] (unpack 67765248) (by decide +kernel)) v4_67765248)
    (Maps.value (certify 4 (trim (toggle (unpack 34695806976) 0)) [] [0, 1, 2, 3] (unpack 67765248) (by decide +kernel)) v4_67765248)
theorem v5_8590071042 : Value 5 (unpack 8590071042) 80 :=
  value_node (x:=32) (y:=32) (w:=16) 4 (unpack 8590071042) 0 (by decide)
    (Maps.value (certify 4 (trim (unpack 8590071042)) [] [2, 1, 0, 3] (unpack 67765248) (by decide +kernel)) v4_67765248)
    (Maps.value (certify 4 (trim (toggle (unpack 8590071042) 0)) [] [2, 1, 0, 3] (unpack 67765248) (by decide +kernel)) v4_67765248)
    (Maps.value (certify 4 (trim (toggle (toggle (unpack 8590071042) 1) 0)) [] [0, 1, 2, 3] (unpack 0) (by decide +kernel)) v4_0)
theorem v5_132096 : Value 5 (unpack 132096) 48 :=
  value_iso (x:=24) (y:=24) 4 (unpack 132096) (by decide)
    (Maps.value (certify 4 (trim (unpack 132096)) [] [2, 3, 0, 1] (unpack 67633152) (by decide +kernel)) v4_67633152)
    (Maps.value (certify 4 (trim (toggle (unpack 132096) 0)) [] [2, 3, 0, 1] (unpack 67633152) (by decide +kernel)) v4_67633152)
theorem v6_19963344200704 : Value 6 (unpack 19963344200704) 264 :=
  value_iso (x:=132) (y:=132) 5 (unpack 19963344200704) (by decide)
    (Maps.value (certify 5 (trim (unpack 19963344200704)) [] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
    (Maps.value (certify 5 (trim (toggle (unpack 19963344200704) 0)) [] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
theorem v6_19963344200962 : Value 6 (unpack 19963344200962) 352 :=
  value_node (x:=132) (y:=132) (w:=88) 5 (unpack 19963344200962) 0 (by decide)
    (Maps.value (certify 5 (trim (unpack 19963344200962)) [] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
    (Maps.value (certify 5 (trim (toggle (unpack 19963344200962) 0)) [] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 19963344200962) 1) 0)) [] [0, 1, 2, 3, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
theorem v6_19963344266502 : Value 6 (unpack 19963344266502) 372 :=
  value_node (x:=132) (y:=120) (w:=120) 5 (unpack 19963344266502) 0 (by decide)
    (Maps.value (certify 5 (trim (unpack 19963344266502)) [] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
    (Maps.value (certify 5 (trim (toggle (unpack 19963344266502) 0)) [] [0, 4, 3, 2, 1] (unpack 34695939330) (by decide +kernel)) v5_34695939330)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 19963344266502) 1) 0)) [2, 3, 2] [0, 1, 3, 2, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330)
theorem v6_21067167638846 : Value 6 (unpack 21067167638846) 396 :=
  value_node (x:=132) (y:=132) (w:=132) 5 (unpack 21067167638846) 0 (by decide)
    (Maps.value (certify 5 (trim (unpack 21067167638846)) [] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
    (Maps.value (certify 5 (trim (toggle (unpack 21067167638846) 0)) [] [0, 2, 4, 1, 3] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 21067167638846) 1) 0)) [1, 2] [0, 1, 2, 4, 3] (unpack 38990906642) (by decide +kernel)) v5_38990906642)
theorem v6_17764320870404 : Value 6 (unpack 17764320870404) 240 :=
  value_node (x:=88) (y:=88) (w:=64) 5 (unpack 17764320870404) 1 (by decide)
    (Maps.value (certify 5 (trim (unpack 17764320870404)) [] [0, 1, 2, 3, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
    (Maps.value (certify 5 (trim (toggle (unpack 17764320870404) 0)) [] [0, 1, 2, 3, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 17764320870404) 2) 0)) [] [0, 1, 2, 3, 4] (unpack 34695806976) (by decide +kernel)) v5_34695806976)
theorem v6_19963344068866 : Value 6 (unpack 19963344068866) 328 :=
  value_node (x:=120) (y:=120) (w:=88) 5 (unpack 19963344068866) 0 (by decide)
    (Maps.value (certify 5 (trim (unpack 19963344068866)) [] [0, 4, 3, 2, 1] (unpack 34695939330) (by decide +kernel)) v5_34695939330)
    (Maps.value (certify 5 (trim (toggle (unpack 19963344068866) 0)) [] [0, 4, 3, 2, 1] (unpack 34695939330) (by decide +kernel)) v5_34695939330)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 19963344068866) 1) 0)) [] [0, 1, 2, 3, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
theorem v6_26560933464076 : Value 6 (unpack 26560933464076) 312 :=
  value_node (x:=88) (y:=112) (w:=112) 5 (unpack 26560933464076) 1 (by decide)
    (Maps.value (certify 5 (trim (unpack 26560933464076)) [3] [1, 0, 2, 3, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
    (Maps.value (certify 5 (trim (toggle (unpack 26560933464076) 0)) [3] [0, 1, 2, 3, 4] (unpack 34696004612) (by decide +kernel)) v5_34696004612)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 26560933464076) 2) 0)) [3] [0, 1, 2, 3, 4] (unpack 34696004612) (by decide +kernel)) v5_34696004612)
theorem v6_4445629453328 : Value 6 (unpack 4445629453328) 320 :=
  value_node (x:=120) (y:=120) (w:=80) 5 (unpack 4445629453328) 3 (by decide)
    (Maps.value (certify 5 (trim (unpack 4445629453328)) [0, 3, 0] [2, 0, 3, 1, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330)
    (Maps.value (certify 5 (trim (toggle (unpack 4445629453328) 0)) [0, 3, 0] [2, 0, 3, 1, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 4445629453328) 4) 0)) [] [0, 1, 2, 3, 4] (unpack 8590071042) (by decide +kernel)) v5_8590071042)
theorem v6_2199091028992 : Value 6 (unpack 2199091028992) 176 :=
  value_iso (x:=88) (y:=88) 5 (unpack 2199091028992) (by decide)
    (Maps.value (certify 5 (trim (unpack 2199091028992)) [] [3, 2, 1, 0, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
    (Maps.value (certify 5 (trim (toggle (unpack 2199091028992) 0)) [] [3, 2, 1, 0, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
theorem v6_47580712976 : Value 6 (unpack 47580712976) 224 :=
  value_node (x:=88) (y:=88) (w:=48) 5 (unpack 47580712976) 3 (by decide)
    (Maps.value (certify 5 (trim (unpack 47580712976)) [] [4, 0, 3, 2, 1] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
    (Maps.value (certify 5 (trim (toggle (unpack 47580712976) 0)) [] [4, 0, 3, 2, 1] (unpack 34695939072) (by decide +kernel)) v5_34695939072)
    (Maps.value (certify 5 (trim (toggle (toggle (unpack 47580712976) 4) 0)) [] [0, 1, 2, 3, 4] (unpack 132096) (by decide +kernel)) v5_132096)
theorem v7_10221232264449024 : Value 7 (unpack 10221232264449024) 744 :=
  value_iso (x:=372) (y:=372) 6 (unpack 10221232264449024) (by decide)
    (Maps.value (certify 6 (trim (unpack 10221232264449024)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (unpack 10221232264449024) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
theorem v7_10221232264449282 : Value 7 (unpack 10221232264449282) 1008 :=
  value_node (x:=372) (y:=372) (w:=264) 6 (unpack 10221232264449282) 0 (by decide)
    (Maps.value (certify 6 (trim (unpack 10221232264449282)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (unpack 10221232264449282) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10221232264449282) 1) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344200704) (by decide +kernel)) v6_19963344200704)
theorem v7_10221232264514564 : Value 7 (unpack 10221232264514564) 984 :=
  value_node (x:=372) (y:=372) (w:=240) 6 (unpack 10221232264514564) 1 (by decide)
    (Maps.value (certify 6 (trim (unpack 10221232264514564)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (unpack 10221232264514564) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10221232264514564) 2) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 17764320870404) (by decide +kernel)) v6_17764320870404)
theorem v7_10221232264514822 : Value 7 (unpack 10221232264514822) 1052 :=
  value_node (x:=372) (y:=352) (w:=328) 6 (unpack 10221232264514822) 0 (by decide)
    (Maps.value (certify 6 (trim (unpack 10221232264514822)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (unpack 10221232264514822) 0)) [] [0, 2, 1, 5, 4, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10221232264514822) 1) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344068866) (by decide +kernel)) v6_19963344068866)
theorem v7_10221236559481876 : Value 7 (unpack 10221236559481876) 1056 :=
  value_node (x:=372) (y:=372) (w:=312) 6 (unpack 10221236559481876) 1 (by decide)
    (Maps.value (certify 6 (trim (unpack 10221236559481876)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (unpack 10221236559481876) 0)) [2] [0, 2, 3, 4, 5, 1] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10221236559481876) 2) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 26560933464076) (by decide +kernel)) v6_26560933464076)
theorem v7_10222331776077090 : Value 7 (unpack 10222331776077090) 1096 :=
  value_node (x:=372) (y:=372) (w:=352) 6 (unpack 10222331776077090) 0 (by decide)
    (Maps.value (certify 6 (trim (unpack 10222331776077090)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (unpack 10222331776077090) 0)) [0, 1, 3] [5, 0, 1, 4, 3, 2] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10222331776077090) 1) 0)) [1, 5] [0, 4, 1, 5, 2, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962)
theorem v7_10222331792919596 : Value 7 (unpack 10222331792919596) 1064 :=
  value_node (x:=372) (y:=372) (w:=320) 6 (unpack 10222331792919596) 1 (by decide)
    (Maps.value (certify 6 (trim (unpack 10222331792919596)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (unpack 10222331792919596) 0)) [3] [5, 1, 4, 3, 2, 0] (unpack 19963344266502) (by decide +kernel)) v6_19963344266502)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10222331792919596) 2) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 4445629453328) (by decide +kernel)) v6_4445629453328)
theorem v7_10786389831089152 : Value 7 (unpack 10786389831089152) 792 :=
  value_iso (x:=396) (y:=396) 6 (unpack 10786389831089152) (by decide)
    (Maps.value (certify 6 (trim (unpack 10786389831089152)) [] [0, 1, 2, 3, 4, 5] (unpack 21067167638846) (by decide +kernel)) v6_21067167638846)
    (Maps.value (certify 6 (trim (toggle (unpack 10786389831089152) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 21067167638846) (by decide +kernel)) v6_21067167638846)
theorem v7_10786389831089410 : Value 7 (unpack 10786389831089410) 1056 :=
  value_node (x:=396) (y:=396) (w:=264) 6 (unpack 10786389831089410) 0 (by decide)
    (Maps.value (certify 6 (trim (unpack 10786389831089410)) [] [0, 1, 2, 3, 4, 5] (unpack 21067167638846) (by decide +kernel)) v6_21067167638846)
    (Maps.value (certify 6 (trim (toggle (unpack 10786389831089410) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 21067167638846) (by decide +kernel)) v6_21067167638846)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10786389831089410) 1) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344200704) (by decide +kernel)) v6_19963344200704)
theorem v7_10222331742388256 : Value 7 (unpack 10222331742388256) 704 :=
  value_node (x:=264) (y:=264) (w:=176) 6 (unpack 10222331742388256) 4 (by decide)
    (Maps.value (certify 6 (trim (unpack 10222331742388256)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344200704) (by decide +kernel)) v6_19963344200704)
    (Maps.value (certify 6 (trim (toggle (unpack 10222331742388256) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344200704) (by decide +kernel)) v6_19963344200704)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10222331742388256) 5) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 2199091028992) (by decide +kernel)) v6_2199091028992)
theorem v7_10225630312990724 : Value 7 (unpack 10225630312990724) 944 :=
  value_node (x:=352) (y:=352) (w:=240) 6 (unpack 10225630312990724) 1 (by decide)
    (Maps.value (certify 6 (trim (unpack 10225630312990724)) [5] [0, 2, 1, 5, 4, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962)
    (Maps.value (certify 6 (trim (toggle (unpack 10225630312990724) 0)) [5] [0, 2, 1, 5, 4, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10225630312990724) 2) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 17764320870404) (by decide +kernel)) v6_17764320870404)
theorem v7_10222331674952740 : Value 7 (unpack 10222331674952740) 880 :=
  value_node (x:=328) (y:=328) (w:=224) 6 (unpack 10222331674952740) 1 (by decide)
    (Maps.value (certify 6 (trim (unpack 10222331674952740)) [] [0, 1, 2, 3, 4, 5] (unpack 19963344068866) (by decide +kernel)) v6_19963344068866)
    (Maps.value (certify 6 (trim (toggle (unpack 10222331674952740) 0)) [5] [0, 1, 2, 3, 4, 5] (unpack 19963344068866) (by decide +kernel)) v6_19963344068866)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10222331674952740) 2) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 47580712976) (by decide +kernel)) v6_47580712976)
theorem v7_10222331674755362 : Value 7 (unpack 10222331674755362) 864 :=
  value_node (x:=240) (y:=312) (w:=312) 6 (unpack 10222331674755362) 0 (by decide)
    (Maps.value (certify 6 (trim (unpack 10222331674755362)) [] [1, 0, 5, 4, 3, 2] (unpack 17764320870404) (by decide +kernel)) v6_17764320870404)
    (Maps.value (certify 6 (trim (toggle (unpack 10222331674755362) 0)) [3] [5, 0, 1, 4, 2, 3] (unpack 26560933464076) (by decide +kernel)) v6_26560933464076)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10222331674755362) 1) 0)) [3] [5, 0, 1, 4, 2, 3] (unpack 26560933464076) (by decide +kernel)) v6_26560933464076)
theorem v7_10207930753816596 : Value 7 (unpack 10207930753816596) 968 :=
  value_node (x:=328) (y:=328) (w:=312) 6 (unpack 10207930753816596) 1 (by decide)
    (Maps.value (certify 6 (trim (unpack 10207930753816596)) [2, 0, 4] [3, 2, 5, 4, 1, 0] (unpack 19963344068866) (by decide +kernel)) v6_19963344068866)
    (Maps.value (certify 6 (trim (toggle (unpack 10207930753816596) 0)) [0, 4] [3, 0, 5, 4, 1, 2] (unpack 19963344068866) (by decide +kernel)) v6_19963344068866)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 10207930753816596) 2) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 26560933464076) (by decide +kernel)) v6_26560933464076)
theorem v7_1125934640532738 : Value 7 (unpack 1125934640532738) 656 :=
  value_node (x:=240) (y:=240) (w:=176) 6 (unpack 1125934640532738) 0 (by decide)
    (Maps.value (certify 6 (trim (unpack 1125934640532738)) [0] [3, 4, 2, 0, 1, 5] (unpack 17764320870404) (by decide +kernel)) v6_17764320870404)
    (Maps.value (certify 6 (trim (toggle (unpack 1125934640532738) 0)) [0] [3, 4, 2, 0, 1, 5] (unpack 17764320870404) (by decide +kernel)) v6_17764320870404)
    (Maps.value (certify 6 (trim (toggle (toggle (unpack 1125934640532738) 1) 0)) [] [0, 1, 2, 3, 4, 5] (unpack 2199091028992) (by decide +kernel)) v6_2199091028992)
theorem v8_5233833869351470080 : Value 8 (unpack 5233833869351470080) 2192 :=
  value_iso (x:=1096) (y:=1096) 7 (unpack 5233833869351470080) (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351470080)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351470080) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
theorem v8_5233833869351470338 : Value 8 (unpack 5233833869351470338) 2936 :=
  value_node (x:=1096) (y:=1096) (w:=744) 7 (unpack 5233833869351470338) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351470338)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351470338) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869351470338) 1) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10221232264449024) (by decide +kernel)) v7_10221232264449024)
theorem v8_5233833869351535620 : Value 8 (unpack 5233833869351535620) 2896 :=
  value_node (x:=1096) (y:=1096) (w:=704) 7 (unpack 5233833869351535620) 1 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351535620)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351535620) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869351535620) 2) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331742388256) (by decide +kernel)) v7_10222331742388256)
theorem v8_5233833869351535878 : Value 8 (unpack 5233833869351535878) 3088 :=
  value_node (x:=1096) (y:=984) (w:=1008) 7 (unpack 5233833869351535878) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869351535878)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869351535878) 0)) [1, 4] [0, 4, 5, 3, 1, 2, 6] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869351535878) 1) 0)) [2, 4, 6, 2] [0, 1, 3, 6, 2, 5, 4] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282)
theorem v8_5233833869368247562 : Value 8 (unpack 5233833869368247562) 3092 :=
  value_node (x:=1096) (y:=1052) (w:=944) 7 (unpack 5233833869368247562) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869368247562)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869368247562) 0)) [2, 6, 1, 0] [4, 3, 5, 0, 1, 6, 2] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869368247562) 1) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10225630312990724) (by decide +kernel)) v7_10225630312990724)
theorem v8_5233833869368312844 : Value 8 (unpack 5233833869368312844) 3032 :=
  value_node (x:=1096) (y:=1056) (w:=880) 7 (unpack 5233833869368312844) 1 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833869368312844)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833869368312844) 0)) [0] [4, 0, 5, 1, 3, 2, 6] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833869368312844) 2) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331674952740) (by decide +kernel)) v7_10222331674952740)
theorem v8_5233833873663280156 : Value 8 (unpack 5233833873663280156) 3024 :=
  value_node (x:=1096) (y:=864) (w:=1064) 7 (unpack 5233833873663280156) 1 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233833873663280156)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233833873663280156) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331674755362) (by decide +kernel)) v7_10222331674755362)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233833873663280156) 2) 0)) [1] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331792919596) (by decide +kernel)) v7_10222331792919596)
theorem v8_5233834968863163686 : Value 8 (unpack 5233834968863163686) 3156 :=
  value_node (x:=1096) (y:=1008) (w:=1052) 7 (unpack 5233834968863163686) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233834968863163686)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233834968863163686) 0)) [0, 1] [3, 1, 2, 4, 0, 5, 6] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233834968863163686) 1) 0)) [0, 4, 0, 5] [5, 6, 1, 2, 3, 0, 4] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822)
theorem v8_5233834968879875370 : Value 8 (unpack 5233834968879875370) 3160 :=
  value_node (x:=1096) (y:=1096) (w:=968) 7 (unpack 5233834968879875370) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5233834968879875370)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5233834968879875370) 0)) [1, 3, 1] [0, 3, 2, 1, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5233834968879875370) 1) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10207930753816596) (by decide +kernel)) v7_10207930753816596)
theorem v8_5234115344328180800 : Value 8 (unpack 5234115344328180800) 2848 :=
  value_node (x:=1096) (y:=1096) (w:=656) 7 (unpack 5234115344328180800) 5 (by decide)
    (Maps.value (certify 7 (trim (unpack 5234115344328180800)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5234115344328180800) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5234115344328180800) 6) 0)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 1125934640532738) (by decide +kernel)) v7_1125934640532738)
theorem v8_5305892562901026210 : Value 8 (unpack 5305892562901026210) 2936 :=
  value_node (x:=1096) (y:=1096) (w:=744) 7 (unpack 5305892562901026210) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5305892562901026210)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5305892562901026210) 0)) [5] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5305892562901026210) 1) 0)) [1, 2] [5, 3, 1, 6, 0, 4, 2] (unpack 10221232264449024) (by decide +kernel)) v7_10221232264449024)
theorem v8_5305892562917868974 : Value 8 (unpack 5305892562917868974) 3248 :=
  value_node (x:=1096) (y:=1096) (w:=1056) 7 (unpack 5305892562917868974) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5305892562917868974)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5305892562917868974) 0)) [3, 5] [0, 2, 1, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5305892562917868974) 1) 0)) [1, 5] [3, 6, 4, 0, 5, 1, 2] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876)
theorem v8_5305892567212836286 : Value 8 (unpack 5305892567212836286) 3256 :=
  value_node (x:=1096) (y:=1064) (w:=1096) 7 (unpack 5305892567212836286) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5305892567212836286)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5305892567212836286) 0)) [0, 2] [3, 5, 2, 6, 1, 4, 0] (unpack 10222331792919596) (by decide +kernel)) v7_10222331792919596)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5305892567212836286) 1) 0)) [4, 5, 6, 4] [1, 0, 4, 6, 2, 5, 3] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
theorem v8_5306174037877736930 : Value 8 (unpack 5306174037877736930) 2984 :=
  value_node (x:=1096) (y:=792) (w:=1096) 7 (unpack 5306174037877736930) 0 (by decide)
    (Maps.value (certify 7 (trim (unpack 5306174037877736930)) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
    (Maps.value (certify 7 (trim (toggle (unpack 5306174037877736930) 0)) [0] [5, 1, 0, 4, 3, 2, 6] (unpack 10786389831089152) (by decide +kernel)) v7_10786389831089152)
    (Maps.value (certify 7 (trim (toggle (toggle (unpack 5306174037877736930) 1) 0)) [5, 0] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) v7_10222331776077090)
theorem lvl0 : Level 0 0 [0] := start

-- All neighbourhood masks for extensions from order 0.
theorem b1_0_0 : Block 0 1 [0] 0 0 1 :=
  singleCase 0 0 0 (keep 1 [0] (certify 1 (extend (unpack 0) 0) [] [0] (unpack 0) (by decide +kernel)) (by decide))
theorem row1_0 : Block 0 1 [0] 0 0 1 :=
  b1_0_0
theorem lvl1 : Level 1 1 [0] := by
  apply advance lvl0 1 [0] (by decide)
  intro k hk
  simp at hk
  subst k
  exact row1_0

-- All neighbourhood masks for extensions from order 1.
theorem b2_0_0 : Block 1 4 [258] 0 0 1 :=
  singleCase 1 0 0 (low 4 [258] (Maps.value (certify 2 (extend (unpack 0) 0) [] [0, 1] (unpack 0) (by decide +kernel)) v2_0) (by decide))
theorem b2_0_1 : Block 1 4 [258] 0 1 2 :=
  singleCase 1 0 1 (keep 4 [258] (certify 2 (extend (unpack 0) 1) [] [0, 1] (unpack 258) (by decide +kernel)) (by decide))
theorem row2_0 : Block 1 4 [258] 0 0 2 :=
  (merge b2_0_0 b2_0_1)
theorem lvl2 : Level 2 4 [258] := by
  apply advance lvl1 4 [258] (by decide)
  intro k hk
  simp at hk
  subst k
  exact row2_0

-- All neighbourhood masks for extensions from order 2.
theorem b3_0_0 : Block 2 13 [132354] 258 0 1 :=
  singleCase 2 258 0 (low 13 [132354] (Maps.value (certify 3 (extend (unpack 258) 0) [] [0, 1, 2] (unpack 132096) (by decide +kernel)) v3_132096) (by decide))
theorem b3_0_1 : Block 2 13 [132354] 258 1 2 :=
  singleCase 2 258 1 (keep 13 [132354] (certify 3 (extend (unpack 258) 1) [] [0, 1, 2] (unpack 132354) (by decide +kernel)) (by decide))
theorem b3_0_2 : Block 2 13 [132354] 258 2 3 :=
  singleCase 2 258 2 (keep 13 [132354] (certify 3 (extend (unpack 258) 2) [] [0, 2, 1] (unpack 132354) (by decide +kernel)) (by decide))
theorem b3_0_3 : Block 2 13 [132354] 258 3 4 :=
  singleCase 2 258 3 (keep 13 [132354] (certify 3 (extend (unpack 258) 3) [0] [1, 0, 2] (unpack 132354) (by decide +kernel)) (by decide))
theorem row3_0 : Block 2 13 [132354] 258 0 4 :=
  (merge (merge b3_0_0 b3_0_1) (merge b3_0_2 b3_0_3))
theorem lvl3 : Level 3 13 [132354] := by
  apply advance lvl2 13 [132354] (by decide)
  intro k hk
  simp at hk
  subst k
  exact row3_0

-- All neighbourhood masks for extensions from order 3.
theorem b4_0_0 : Block 3 40 [67765506] 132354 0 1 :=
  singleCase 3 132354 0 (low 40 [67765506] (Maps.value (certify 4 (extend (unpack 132354) 0) [] [0, 1, 2, 3] (unpack 67765248) (by decide +kernel)) v4_67765248) (by decide))
theorem b4_0_1 : Block 3 40 [67765506] 132354 1 2 :=
  singleCase 3 132354 1 (keep 40 [67765506] (certify 4 (extend (unpack 132354) 1) [] [0, 1, 2, 3] (unpack 67765506) (by decide +kernel)) (by decide))
theorem b4_0_2 : Block 3 40 [67765506] 132354 2 3 :=
  singleCase 3 132354 2 (low 40 [67765506] (Maps.value (certify 4 (extend (unpack 132354) 2) [] [0, 1, 2, 3] (unpack 67830788) (by decide +kernel)) v4_67830788) (by decide))
theorem b4_0_3 : Block 3 40 [67765506] 132354 3 4 :=
  singleCase 3 132354 3 (keep 40 [67765506] (certify 4 (extend (unpack 132354) 3) [0] [1, 0, 2, 3] (unpack 67765506) (by decide +kernel)) (by decide))
theorem b4_0_4 : Block 3 40 [67765506] 132354 4 5 :=
  singleCase 3 132354 4 (keep 40 [67765506] (certify 4 (extend (unpack 132354) 4) [] [0, 3, 2, 1] (unpack 67765506) (by decide +kernel)) (by decide))
theorem b4_0_5 : Block 3 40 [67765506] 132354 5 6 :=
  singleCase 3 132354 5 (keep 40 [67765506] (certify 4 (extend (unpack 132354) 5) [0, 1, 0] [2, 0, 1, 3] (unpack 67765506) (by decide +kernel)) (by decide))
theorem b4_0_6 : Block 3 40 [67765506] 132354 6 7 :=
  singleCase 3 132354 6 (keep 40 [67765506] (certify 4 (extend (unpack 132354) 6) [0] [1, 2, 0, 3] (unpack 67765506) (by decide +kernel)) (by decide))
theorem b4_0_7 : Block 3 40 [67765506] 132354 7 8 :=
  singleCase 3 132354 7 (keep 40 [67765506] (certify 4 (extend (unpack 132354) 7) [0, 1] [2, 0, 1, 3] (unpack 67765506) (by decide +kernel)) (by decide))
theorem row4_0 : Block 3 40 [67765506] 132354 0 8 :=
  (merge (merge (merge b4_0_0 b4_0_1) (merge b4_0_2 b4_0_3)) (merge (merge b4_0_4 b4_0_5) (merge b4_0_6 b4_0_7)))
theorem lvl4 : Level 4 40 [67765506] := by
  apply advance lvl3 40 [67765506] (by decide)
  intro k hk
  simp at hk
  subst k
  exact row4_0

-- All neighbourhood masks for extensions from order 4.
theorem b5_0_0 : Block 4 120 [38990906642] 67765506 0 1 :=
  singleCase 4 67765506 0 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 0) [] [0, 1, 2, 3, 4] (unpack 34695939072) (by decide +kernel)) v5_34695939072) (by decide))
theorem b5_0_1 : Block 4 120 [38990906642] 67765506 1 2 :=
  singleCase 4 67765506 1 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 1) [] [0, 1, 2, 3, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_2 : Block 4 120 [38990906642] 67765506 2 3 :=
  singleCase 4 67765506 2 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 2) [] [0, 1, 2, 3, 4] (unpack 34696004612) (by decide +kernel)) v5_34696004612) (by decide))
theorem b5_0_3 : Block 4 120 [38990906642] 67765506 3 4 :=
  singleCase 4 67765506 3 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 3) [0] [1, 0, 2, 3, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_4 : Block 4 120 [38990906642] 67765506 4 5 :=
  singleCase 4 67765506 4 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 4) [] [0, 4, 3, 2, 1] (unpack 34696004612) (by decide +kernel)) v5_34696004612) (by decide))
theorem b5_0_5 : Block 4 120 [38990906642] 67765506 5 6 :=
  singleCase 4 67765506 5 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 5) [0, 1, 0] [2, 0, 1, 3, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_6 : Block 4 120 [38990906642] 67765506 6 7 :=
  singleCase 4 67765506 6 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 6) [0] [1, 2, 0, 3, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_7 : Block 4 120 [38990906642] 67765506 7 8 :=
  singleCase 4 67765506 7 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 7) [0, 1] [2, 0, 1, 3, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_8 : Block 4 120 [38990906642] 67765506 8 9 :=
  singleCase 4 67765506 8 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 8) [] [0, 4, 3, 2, 1] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_9 : Block 4 120 [38990906642] 67765506 9 10 :=
  singleCase 4 67765506 9 (keep 120 [38990906642] (certify 5 (extend (unpack 67765506) 9) [] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) (by decide))
theorem b5_0_10 : Block 4 120 [38990906642] 67765506 10 11 :=
  singleCase 4 67765506 10 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 10) [0, 4, 0] [1, 2, 4, 0, 3] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_11 : Block 4 120 [38990906642] 67765506 11 12 :=
  singleCase 4 67765506 11 (keep 120 [38990906642] (certify 5 (extend (unpack 67765506) 11) [1] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) (by decide))
theorem b5_0_12 : Block 4 120 [38990906642] 67765506 12 13 :=
  singleCase 4 67765506 12 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 12) [0] [1, 2, 3, 0, 4] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_13 : Block 4 120 [38990906642] 67765506 13 14 :=
  singleCase 4 67765506 13 (keep 120 [38990906642] (certify 5 (extend (unpack 67765506) 13) [4] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) (by decide))
theorem b5_0_14 : Block 4 120 [38990906642] 67765506 14 15 :=
  singleCase 4 67765506 14 (low 120 [38990906642] (Maps.value (certify 5 (extend (unpack 67765506) 14) [0, 4] [1, 2, 4, 0, 3] (unpack 34695939330) (by decide +kernel)) v5_34695939330) (by decide))
theorem b5_0_15 : Block 4 120 [38990906642] 67765506 15 16 :=
  singleCase 4 67765506 15 (keep 120 [38990906642] (certify 5 (extend (unpack 67765506) 15) [1, 4] [0, 1, 2, 3, 4] (unpack 38990906642) (by decide +kernel)) (by decide))
theorem row5_0 : Block 4 120 [38990906642] 67765506 0 16 :=
  (merge (merge (merge (merge b5_0_0 b5_0_1) (merge b5_0_2 b5_0_3)) (merge (merge b5_0_4 b5_0_5) (merge b5_0_6 b5_0_7))) (merge (merge (merge b5_0_8 b5_0_9) (merge b5_0_10 b5_0_11)) (merge (merge b5_0_12 b5_0_13) (merge b5_0_14 b5_0_15))))
theorem lvl5 : Level 5 120 [38990906642] := by
  apply advance lvl4 120 [38990906642] (by decide)
  intro k hk
  simp at hk
  subst k
  exact row5_0

-- All neighbourhood masks for extensions from order 5.
theorem b6_0_0 : Block 5 361 [19963344266502, 21067167638846] 38990906642 0 1 :=
  singleCase 5 38990906642 0 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 0) [] [0, 1, 2, 3, 4, 5] (unpack 19963344200704) (by decide +kernel)) v6_19963344200704) (by decide))
theorem b6_0_1 : Block 5 361 [19963344266502, 21067167638846] 38990906642 1 2 :=
  singleCase 5 38990906642 1 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 1) [] [0, 1, 2, 3, 4, 5] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_2 : Block 5 361 [19963344266502, 21067167638846] 38990906642 2 3 :=
  singleCase 5 38990906642 2 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 2) [] [0, 2, 1, 5, 4, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_3 : Block 5 361 [19963344266502, 21067167638846] 38990906642 3 4 :=
  singleCase 5 38990906642 3 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 3) [] [0, 1, 2, 3, 4, 5] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_4 : Block 5 361 [19963344266502, 21067167638846] 38990906642 4 5 :=
  singleCase 5 38990906642 4 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 4) [] [0, 3, 2, 1, 5, 4] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_5 : Block 5 361 [19963344266502, 21067167638846] 38990906642 5 6 :=
  singleCase 5 38990906642 5 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 5) [0, 1, 0, 4] [2, 0, 1, 3, 4, 5] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_6 : Block 5 361 [19963344266502, 21067167638846] 38990906642 6 7 :=
  singleCase 5 38990906642 6 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 6) [] [0, 2, 3, 4, 5, 1] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_7 : Block 5 361 [19963344266502, 21067167638846] 38990906642 7 8 :=
  singleCase 5 38990906642 7 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 7) [0, 1, 3, 4] [2, 0, 1, 4, 3, 5] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_8 : Block 5 361 [19963344266502, 21067167638846] 38990906642 8 9 :=
  singleCase 5 38990906642 8 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 8) [] [0, 4, 3, 2, 1, 5] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_9 : Block 5 361 [19963344266502, 21067167638846] 38990906642 9 10 :=
  singleCase 5 38990906642 9 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 9) [0, 1, 0, 3] [5, 0, 1, 4, 3, 2] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_10 : Block 5 361 [19963344266502, 21067167638846] 38990906642 10 11 :=
  singleCase 5 38990906642 10 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 10) [0, 1, 4, 0] [3, 0, 4, 2, 1, 5] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_11 : Block 5 361 [19963344266502, 21067167638846] 38990906642 11 12 :=
  singleCase 5 38990906642 11 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 11) [0, 1, 3] [5, 0, 1, 4, 3, 2] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_12 : Block 5 361 [19963344266502, 21067167638846] 38990906642 12 13 :=
  singleCase 5 38990906642 12 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 12) [] [0, 3, 4, 5, 1, 2] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_13 : Block 5 361 [19963344266502, 21067167638846] 38990906642 13 14 :=
  singleCase 5 38990906642 13 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 13) [0, 2, 4] [5, 0, 4, 1, 2, 3] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_14 : Block 5 361 [19963344266502, 21067167638846] 38990906642 14 15 :=
  singleCase 5 38990906642 14 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 14) [0, 1, 5, 1] [3, 0, 2, 5, 1, 4] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_15 : Block 5 361 [19963344266502, 21067167638846] 38990906642 15 16 :=
  singleCase 5 38990906642 15 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 15) [0, 2, 3] [5, 1, 4, 2, 0, 3] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_16 : Block 5 361 [19963344266502, 21067167638846] 38990906642 16 17 :=
  singleCase 5 38990906642 16 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 16) [] [0, 5, 1, 2, 3, 4] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_17 : Block 5 361 [19963344266502, 21067167638846] 38990906642 17 18 :=
  singleCase 5 38990906642 17 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 17) [] [0, 1, 5, 4, 3, 2] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_18 : Block 5 361 [19963344266502, 21067167638846] 38990906642 18 19 :=
  singleCase 5 38990906642 18 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 18) [0, 2, 0, 4] [1, 0, 2, 5, 4, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_19 : Block 5 361 [19963344266502, 21067167638846] 38990906642 19 20 :=
  singleCase 5 38990906642 19 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 19) [0, 2, 5, 4] [1, 0, 2, 4, 5, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_20 : Block 5 361 [19963344266502, 21067167638846] 38990906642 20 21 :=
  singleCase 5 38990906642 20 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 20) [0, 1, 3, 0] [4, 0, 2, 1, 5, 3] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_21 : Block 5 361 [19963344266502, 21067167638846] 38990906642 21 22 :=
  singleCase 5 38990906642 21 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 21) [0, 1, 2] [4, 3, 5, 0, 2, 1] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_22 : Block 5 361 [19963344266502, 21067167638846] 38990906642 22 23 :=
  singleCase 5 38990906642 22 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 22) [0, 1, 3] [4, 0, 3, 5, 1, 2] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_23 : Block 5 361 [19963344266502, 21067167638846] 38990906642 23 24 :=
  singleCase 5 38990906642 23 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 23) [0, 1, 2] [4, 3, 5, 2, 0, 1] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_24 : Block 5 361 [19963344266502, 21067167638846] 38990906642 24 25 :=
  singleCase 5 38990906642 24 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 24) [] [0, 4, 5, 1, 2, 3] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_25 : Block 5 361 [19963344266502, 21067167638846] 38990906642 25 26 :=
  singleCase 5 38990906642 25 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 25) [0, 1, 4, 3] [5, 0, 1, 3, 4, 2] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_26 : Block 5 361 [19963344266502, 21067167638846] 38990906642 26 27 :=
  singleCase 5 38990906642 26 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 26) [0, 1, 4] [3, 0, 4, 2, 1, 5] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_27 : Block 5 361 [19963344266502, 21067167638846] 38990906642 27 28 :=
  singleCase 5 38990906642 27 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 27) [0, 1, 3] [5, 0, 2, 3, 4, 1] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_28 : Block 5 361 [19963344266502, 21067167638846] 38990906642 28 29 :=
  singleCase 5 38990906642 28 (low 361 [19963344266502, 21067167638846] (Maps.value (certify 6 (extend (unpack 38990906642) 28) [0, 1, 2, 1] [4, 0, 3, 1, 2, 5] (unpack 19963344200962) (by decide +kernel)) v6_19963344200962) (by decide))
theorem b6_0_29 : Block 5 361 [19963344266502, 21067167638846] 38990906642 29 30 :=
  singleCase 5 38990906642 29 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 29) [0, 2, 4] [5, 0, 3, 2, 1, 4] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_30 : Block 5 361 [19963344266502, 21067167638846] 38990906642 30 31 :=
  singleCase 5 38990906642 30 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 30) [0, 1, 3] [4, 0, 2, 1, 5, 3] (unpack 19963344266502) (by decide +kernel)) (by decide))
theorem b6_0_31 : Block 5 361 [19963344266502, 21067167638846] 38990906642 31 32 :=
  singleCase 5 38990906642 31 (keep 361 [19963344266502, 21067167638846] (certify 6 (extend (unpack 38990906642) 31) [] [0, 1, 2, 3, 4, 5] (unpack 21067167638846) (by decide +kernel)) (by decide))
theorem row6_0 : Block 5 361 [19963344266502, 21067167638846] 38990906642 0 32 :=
  (merge (merge (merge (merge (merge b6_0_0 b6_0_1) (merge b6_0_2 b6_0_3)) (merge (merge b6_0_4 b6_0_5) (merge b6_0_6 b6_0_7))) (merge (merge (merge b6_0_8 b6_0_9) (merge b6_0_10 b6_0_11)) (merge (merge b6_0_12 b6_0_13) (merge b6_0_14 b6_0_15)))) (merge (merge (merge (merge b6_0_16 b6_0_17) (merge b6_0_18 b6_0_19)) (merge (merge b6_0_20 b6_0_21) (merge b6_0_22 b6_0_23))) (merge (merge (merge b6_0_24 b6_0_25) (merge b6_0_26 b6_0_27)) (merge (merge b6_0_28 b6_0_29) (merge b6_0_30 b6_0_31)))))
theorem lvl6 : Level 6 361 [19963344266502, 21067167638846] := by
  apply advance lvl5 361 [19963344266502, 21067167638846] (by decide)
  intro k hk
  simp at hk
  subst k
  exact row6_0

-- All neighbourhood masks for extensions from order 6.
theorem b7_0_0 : Block 6 1085 [10222331776077090] 19963344266502 0 1 :=
  singleCase 6 19963344266502 0 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 0) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10221232264449024) (by decide +kernel)) v7_10221232264449024) (by decide))
theorem b7_0_1 : Block 6 1085 [10222331776077090] 19963344266502 1 2 :=
  singleCase 6 19963344266502 1 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 1) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282) (by decide))
theorem b7_0_2 : Block 6 1085 [10222331776077090] 19963344266502 2 3 :=
  singleCase 6 19963344266502 2 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 2) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_3 : Block 6 1085 [10222331776077090] 19963344266502 3 4 :=
  singleCase 6 19963344266502 3 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 3) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_4 : Block 6 1085 [10222331776077090] 19963344266502 4 5 :=
  singleCase 6 19963344266502 4 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 4) [] [0, 1, 3, 2, 6, 5, 4] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_5 : Block 6 1085 [10222331776077090] 19963344266502 5 6 :=
  singleCase 6 19963344266502 5 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 5) [] [0, 1, 3, 2, 6, 5, 4] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_6 : Block 6 1085 [10222331776077090] 19963344266502 6 7 :=
  singleCase 6 19963344266502 6 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 6) [2, 0, 6, 5, 4] [1, 6, 0, 4, 5, 3, 2] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_7 : Block 6 1085 [10222331776077090] 19963344266502 7 8 :=
  singleCase 6 19963344266502 7 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 7) [0, 2] [1, 2, 0, 6, 5, 4, 3] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_8 : Block 6 1085 [10222331776077090] 19963344266502 8 9 :=
  singleCase 6 19963344266502 8 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 8) [1, 3] [0, 3, 4, 1, 2, 6, 5] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_9 : Block 6 1085 [10222331776077090] 19963344266502 9 10 :=
  singleCase 6 19963344266502 9 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 9) [3, 1, 0, 5] [5, 6, 4, 2, 3, 0, 1] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_10 : Block 6 1085 [10222331776077090] 19963344266502 10 11 :=
  singleCase 6 19963344266502 10 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 10) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876) (by decide))
theorem b7_0_11 : Block 6 1085 [10222331776077090] 19963344266502 11 12 :=
  singleCase 6 19963344266502 11 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 11) [1, 0] [3, 0, 1, 4, 5, 6, 2] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282) (by decide))
theorem b7_0_12 : Block 6 1085 [10222331776077090] 19963344266502 12 13 :=
  singleCase 6 19963344266502 12 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 12) [0, 2] [1, 2, 6, 3, 0, 4, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_13 : Block 6 1085 [10222331776077090] 19963344266502 13 14 :=
  singleCase 6 19963344266502 13 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 13) [3, 0, 1, 5] [5, 6, 4, 2, 0, 3, 1] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_14 : Block 6 1085 [10222331776077090] 19963344266502 14 15 :=
  singleCase 6 19963344266502 14 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 14) [3, 1, 0, 5] [5, 6, 4, 2, 3, 1, 0] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_15 : Block 6 1085 [10222331776077090] 19963344266502 15 16 :=
  singleCase 6 19963344266502 15 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 15) [0, 5, 6, 5] [3, 1, 0, 4, 6, 5, 2] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_16 : Block 6 1085 [10222331776077090] 19963344266502 16 17 :=
  singleCase 6 19963344266502 16 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 16) [1, 4] [0, 4, 5, 3, 1, 2, 6] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_17 : Block 6 1085 [10222331776077090] 19963344266502 17 18 :=
  singleCase 6 19963344266502 17 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 17) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_18 : Block 6 1085 [10222331776077090] 19963344266502 18 19 :=
  singleCase 6 19963344266502 18 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 18) [2, 0, 3, 4] [6, 1, 0, 4, 3, 5, 2] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_19 : Block 6 1085 [10222331776077090] 19963344266502 19 20 :=
  singleCase 6 19963344266502 19 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 19) [2, 6, 1, 0] [4, 3, 5, 0, 1, 6, 2] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_20 : Block 6 1085 [10222331776077090] 19963344266502 20 21 :=
  singleCase 6 19963344266502 20 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 20) [2, 1, 5, 0] [4, 5, 0, 3, 2, 1, 6] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_21 : Block 6 1085 [10222331776077090] 19963344266502 21 22 :=
  singleCase 6 19963344266502 21 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 21) [2, 6, 3, 4] [0, 1, 4, 6, 2, 5, 3] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_22 : Block 6 1085 [10222331776077090] 19963344266502 22 23 :=
  singleCase 6 19963344266502 22 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 22) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10222331792919596) (by decide +kernel)) v7_10222331792919596) (by decide))
theorem b7_0_23 : Block 6 1085 [10222331776077090] 19963344266502 23 24 :=
  singleCase 6 19963344266502 23 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 23) [1, 2] [0, 2, 1, 6, 5, 4, 3] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876) (by decide))
theorem b7_0_24 : Block 6 1085 [10222331776077090] 19963344266502 24 25 :=
  singleCase 6 19963344266502 24 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 24) [0, 2] [1, 2, 6, 3, 4, 0, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_25 : Block 6 1085 [10222331776077090] 19963344266502 25 26 :=
  singleCase 6 19963344266502 25 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 25) [2, 1, 0, 6, 3] [2, 5, 1, 0, 3, 6, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_26 : Block 6 1085 [10222331776077090] 19963344266502 26 27 :=
  singleCase 6 19963344266502 26 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 26) [0, 3, 1] [6, 5, 2, 0, 4, 1, 3] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_27 : Block 6 1085 [10222331776077090] 19963344266502 27 28 :=
  singleCase 6 19963344266502 27 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 27) [2, 0, 3, 4] [1, 6, 2, 4, 0, 3, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_28 : Block 6 1085 [10222331776077090] 19963344266502 28 29 :=
  singleCase 6 19963344266502 28 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 28) [0, 1] [4, 0, 3, 5, 6, 2, 1] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282) (by decide))
theorem b7_0_29 : Block 6 1085 [10222331776077090] 19963344266502 29 30 :=
  singleCase 6 19963344266502 29 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 29) [0, 5, 3] [6, 2, 3, 5, 0, 4, 1] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876) (by decide))
theorem b7_0_30 : Block 6 1085 [10222331776077090] 19963344266502 30 31 :=
  singleCase 6 19963344266502 30 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 30) [1, 4] [0, 4, 5, 3, 1, 2, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_31 : Block 6 1085 [10222331776077090] 19963344266502 31 32 :=
  singleCase 6 19963344266502 31 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 31) [2, 0, 4, 3] [1, 6, 2, 4, 3, 0, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_32 : Block 6 1085 [10222331776077090] 19963344266502 32 33 :=
  singleCase 6 19963344266502 32 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 32) [1, 2] [0, 2, 6, 1, 3, 4, 5] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_33 : Block 6 1085 [10222331776077090] 19963344266502 33 34 :=
  singleCase 6 19963344266502 33 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 33) [2, 1, 0, 4] [4, 5, 3, 6, 1, 0, 2] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_34 : Block 6 1085 [10222331776077090] 19963344266502 34 35 :=
  singleCase 6 19963344266502 34 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 34) [0, 2] [1, 2, 0, 3, 4, 5, 6] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_35 : Block 6 1085 [10222331776077090] 19963344266502 35 36 :=
  singleCase 6 19963344266502 35 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 35) [2, 0, 1, 4] [4, 5, 3, 6, 1, 2, 0] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_36 : Block 6 1085 [10222331776077090] 19963344266502 36 37 :=
  singleCase 6 19963344266502 36 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 36) [] [0, 1, 3, 2, 6, 5, 4] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876) (by decide))
theorem b7_0_37 : Block 6 1085 [10222331776077090] 19963344266502 37 38 :=
  singleCase 6 19963344266502 37 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 37) [1, 0] [2, 0, 1, 6, 5, 4, 3] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282) (by decide))
theorem b7_0_38 : Block 6 1085 [10222331776077090] 19963344266502 38 39 :=
  singleCase 6 19963344266502 38 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 38) [2, 1, 0, 4] [4, 5, 3, 6, 0, 1, 2] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_39 : Block 6 1085 [10222331776077090] 19963344266502 39 40 :=
  singleCase 6 19963344266502 39 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 39) [0, 4, 5, 4] [2, 1, 0, 6, 4, 5, 3] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_40 : Block 6 1085 [10222331776077090] 19963344266502 40 41 :=
  singleCase 6 19963344266502 40 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 40) [2, 1, 4, 0] [5, 4, 0, 6, 1, 2, 3] (unpack 10221232264514564) (by decide +kernel)) v7_10221232264514564) (by decide))
theorem b7_0_41 : Block 6 1085 [10222331776077090] 19963344266502 41 42 :=
  singleCase 6 19963344266502 41 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 41) [2, 4, 5, 4] [0, 1, 6, 2, 3, 5, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_42 : Block 6 1085 [10222331776077090] 19963344266502 42 43 :=
  singleCase 6 19963344266502 42 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 42) [0, 3, 1] [5, 6, 4, 0, 2, 3, 1] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_43 : Block 6 1085 [10222331776077090] 19963344266502 43 44 :=
  singleCase 6 19963344266502 43 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 43) [1, 3] [0, 3, 4, 1, 2, 6, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_44 : Block 6 1085 [10222331776077090] 19963344266502 44 45 :=
  singleCase 6 19963344266502 44 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 44) [0, 2, 1] [5, 4, 6, 0, 3, 2, 1] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_45 : Block 6 1085 [10222331776077090] 19963344266502 45 46 :=
  singleCase 6 19963344266502 45 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 45) [1, 2] [0, 2, 6, 1, 3, 4, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_46 : Block 6 1085 [10222331776077090] 19963344266502 46 47 :=
  singleCase 6 19963344266502 46 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 46) [2, 1, 4, 5] [0, 4, 5, 6, 1, 2, 3] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876) (by decide))
theorem b7_0_47 : Block 6 1085 [10222331776077090] 19963344266502 47 48 :=
  singleCase 6 19963344266502 47 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 47) [2] [3, 1, 2, 6, 5, 4, 0] (unpack 10222331792919596) (by decide +kernel)) v7_10222331792919596) (by decide))
theorem b7_0_48 : Block 6 1085 [10222331776077090] 19963344266502 48 49 :=
  singleCase 6 19963344266502 48 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 48) [0, 2] [1, 2, 6, 3, 4, 5, 0] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_49 : Block 6 1085 [10222331776077090] 19963344266502 49 50 :=
  singleCase 6 19963344266502 49 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 49) [3, 1, 0, 4, 2] [2, 0, 1, 5, 3, 4, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_50 : Block 6 1085 [10222331776077090] 19963344266502 50 51 :=
  singleCase 6 19963344266502 50 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 50) [0, 1] [6, 0, 2, 5, 4, 3, 1] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282) (by decide))
theorem b7_0_51 : Block 6 1085 [10222331776077090] 19963344266502 51 52 :=
  singleCase 6 19963344266502 51 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 51) [0, 5, 2] [4, 3, 2, 5, 0, 6, 1] (unpack 10221236559481876) (by decide +kernel)) v7_10221236559481876) (by decide))
theorem b7_0_52 : Block 6 1085 [10222331776077090] 19963344266502 52 53 :=
  singleCase 6 19963344266502 52 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 52) [0, 2, 1] [4, 5, 3, 0, 6, 1, 2] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_53 : Block 6 1085 [10222331776077090] 19963344266502 53 54 :=
  singleCase 6 19963344266502 53 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 53) [2, 6, 0, 3] [1, 4, 3, 6, 0, 2, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_54 : Block 6 1085 [10222331776077090] 19963344266502 54 55 :=
  singleCase 6 19963344266502 54 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 54) [1, 6] [0, 6, 5, 2, 1, 3, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_55 : Block 6 1085 [10222331776077090] 19963344266502 55 56 :=
  singleCase 6 19963344266502 55 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 55) [2, 0, 6, 3] [1, 4, 3, 6, 2, 0, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_56 : Block 6 1085 [10222331776077090] 19963344266502 56 57 :=
  singleCase 6 19963344266502 56 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 56) [0, 1] [5, 0, 4, 6, 2, 1, 3] (unpack 10221232264449282) (by decide +kernel)) v7_10221232264449282) (by decide))
theorem b7_0_57 : Block 6 1085 [10222331776077090] 19963344266502 57 58 :=
  singleCase 6 19963344266502 57 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 57) [0, 4, 6, 2] [3, 6, 1, 2, 4, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_58 : Block 6 1085 [10222331776077090] 19963344266502 58 59 :=
  singleCase 6 19963344266502 58 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 58) [0, 5, 6] [1, 3, 2, 4, 6, 0, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_59 : Block 6 1085 [10222331776077090] 19963344266502 59 60 :=
  singleCase 6 19963344266502 59 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 59) [2, 0, 5, 3] [1, 6, 0, 5, 3, 2, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_60 : Block 6 1085 [10222331776077090] 19963344266502 60 61 :=
  singleCase 6 19963344266502 60 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 19963344266502) 60) [0, 4, 5] [1, 2, 3, 6, 4, 0, 5] (unpack 10221232264514822) (by decide +kernel)) v7_10221232264514822) (by decide))
theorem b7_0_61 : Block 6 1085 [10222331776077090] 19963344266502 61 62 :=
  singleCase 6 19963344266502 61 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 61) [3, 0, 5, 2] [1, 4, 0, 5, 2, 3, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_62 : Block 6 1085 [10222331776077090] 19963344266502 62 63 :=
  singleCase 6 19963344266502 62 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 62) [2, 1, 5, 4] [0, 5, 4, 3, 2, 1, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_0_63 : Block 6 1085 [10222331776077090] 19963344266502 63 64 :=
  singleCase 6 19963344266502 63 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 19963344266502) 63) [1, 5] [0, 5, 4, 6, 2, 1, 3] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem row7_0 : Block 6 1085 [10222331776077090] 19963344266502 0 64 :=
  (merge (merge (merge (merge (merge (merge b7_0_0 b7_0_1) (merge b7_0_2 b7_0_3)) (merge (merge b7_0_4 b7_0_5) (merge b7_0_6 b7_0_7))) (merge (merge (merge b7_0_8 b7_0_9) (merge b7_0_10 b7_0_11)) (merge (merge b7_0_12 b7_0_13) (merge b7_0_14 b7_0_15)))) (merge (merge (merge (merge b7_0_16 b7_0_17) (merge b7_0_18 b7_0_19)) (merge (merge b7_0_20 b7_0_21) (merge b7_0_22 b7_0_23))) (merge (merge (merge b7_0_24 b7_0_25) (merge b7_0_26 b7_0_27)) (merge (merge b7_0_28 b7_0_29) (merge b7_0_30 b7_0_31))))) (merge (merge (merge (merge (merge b7_0_32 b7_0_33) (merge b7_0_34 b7_0_35)) (merge (merge b7_0_36 b7_0_37) (merge b7_0_38 b7_0_39))) (merge (merge (merge b7_0_40 b7_0_41) (merge b7_0_42 b7_0_43)) (merge (merge b7_0_44 b7_0_45) (merge b7_0_46 b7_0_47)))) (merge (merge (merge (merge b7_0_48 b7_0_49) (merge b7_0_50 b7_0_51)) (merge (merge b7_0_52 b7_0_53) (merge b7_0_54 b7_0_55))) (merge (merge (merge b7_0_56 b7_0_57) (merge b7_0_58 b7_0_59)) (merge (merge b7_0_60 b7_0_61) (merge b7_0_62 b7_0_63))))))
theorem b7_1_0 : Block 6 1085 [10222331776077090] 21067167638846 0 1 :=
  singleCase 6 21067167638846 0 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 0) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10786389831089152) (by decide +kernel)) v7_10786389831089152) (by decide))
theorem b7_1_1 : Block 6 1085 [10222331776077090] 21067167638846 1 2 :=
  singleCase 6 21067167638846 1 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 1) [] [0, 1, 2, 3, 4, 5, 6] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_2 : Block 6 1085 [10222331776077090] 21067167638846 2 3 :=
  singleCase 6 21067167638846 2 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 2) [3, 6] [0, 2, 1, 3, 4, 5, 6] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_3 : Block 6 1085 [10222331776077090] 21067167638846 3 4 :=
  singleCase 6 21067167638846 3 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 3) [2, 0] [2, 1, 5, 4, 3, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_4 : Block 6 1085 [10222331776077090] 21067167638846 4 5 :=
  singleCase 6 21067167638846 4 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 4) [2, 4] [0, 3, 1, 2, 6, 5, 4] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_5 : Block 6 1085 [10222331776077090] 21067167638846 5 6 :=
  singleCase 6 21067167638846 5 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 5) [3, 0] [2, 6, 5, 1, 3, 0, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_6 : Block 6 1085 [10222331776077090] 21067167638846 6 7 :=
  singleCase 6 21067167638846 6 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 6) [2, 0, 5, 4] [1, 5, 4, 3, 2, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_7 : Block 6 1085 [10222331776077090] 21067167638846 7 8 :=
  singleCase 6 21067167638846 7 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 7) [0, 5] [1, 5, 4, 6, 2, 0, 3] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_8 : Block 6 1085 [10222331776077090] 21067167638846 8 9 :=
  singleCase 6 21067167638846 8 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 8) [2, 3] [0, 4, 1, 2, 3, 6, 5] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_9 : Block 6 1085 [10222331776077090] 21067167638846 9 10 :=
  singleCase 6 21067167638846 9 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 9) [4, 0] [3, 2, 6, 1, 4, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_10 : Block 6 1085 [10222331776077090] 21067167638846 10 11 :=
  singleCase 6 21067167638846 10 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 10) [2, 0, 6, 5] [2, 4, 6, 1, 3, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_11 : Block 6 1085 [10222331776077090] 21067167638846 11 12 :=
  singleCase 6 21067167638846 11 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 11) [0, 1, 0] [3, 0, 1, 2, 5, 6, 4] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_12 : Block 6 1085 [10222331776077090] 21067167638846 12 13 :=
  singleCase 6 21067167638846 12 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 12) [3, 0, 6, 5] [1, 6, 4, 5, 2, 0, 3] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_13 : Block 6 1085 [10222331776077090] 21067167638846 13 14 :=
  singleCase 6 21067167638846 13 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 13) [0, 6] [1, 6, 5, 2, 3, 0, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_14 : Block 6 1085 [10222331776077090] 21067167638846 14 15 :=
  singleCase 6 21067167638846 14 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 14) [0, 5, 6, 5] [2, 5, 6, 1, 3, 0, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_15 : Block 6 1085 [10222331776077090] 21067167638846 15 16 :=
  singleCase 6 21067167638846 15 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 15) [0, 1] [3, 0, 1, 5, 4, 2, 6] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_16 : Block 6 1085 [10222331776077090] 21067167638846 16 17 :=
  singleCase 6 21067167638846 16 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 16) [2, 6] [0, 5, 1, 2, 6, 3, 4] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_17 : Block 6 1085 [10222331776077090] 21067167638846 17 18 :=
  singleCase 6 21067167638846 17 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 17) [5, 0] [4, 3, 2, 1, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_18 : Block 6 1085 [10222331776077090] 21067167638846 18 19 :=
  singleCase 6 21067167638846 18 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 18) [2, 0, 3, 4] [2, 5, 1, 3, 4, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_19 : Block 6 1085 [10222331776077090] 21067167638846 19 20 :=
  singleCase 6 21067167638846 19 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 19) [0, 1, 0] [6, 0, 1, 2, 4, 3, 5] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_20 : Block 6 1085 [10222331776077090] 21067167638846 20 21 :=
  singleCase 6 21067167638846 20 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 20) [2, 4, 5, 0] [4, 1, 2, 3, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_21 : Block 6 1085 [10222331776077090] 21067167638846 21 22 :=
  singleCase 6 21067167638846 21 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 21) [0, 1, 0] [4, 0, 1, 3, 6, 2, 5] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_22 : Block 6 1085 [10222331776077090] 21067167638846 22 23 :=
  singleCase 6 21067167638846 22 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 22) [0, 4, 6, 1] [2, 6, 1, 4, 3, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_23 : Block 6 1085 [10222331776077090] 21067167638846 23 24 :=
  singleCase 6 21067167638846 23 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 23) [1, 0, 5] [1, 5, 3, 2, 4, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_24 : Block 6 1085 [10222331776077090] 21067167638846 24 25 :=
  singleCase 6 21067167638846 24 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 24) [2, 3, 5, 0] [1, 2, 3, 4, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_25 : Block 6 1085 [10222331776077090] 21067167638846 25 26 :=
  singleCase 6 21067167638846 25 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 25) [0, 2] [1, 2, 6, 3, 4, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_26 : Block 6 1085 [10222331776077090] 21067167638846 26 27 :=
  singleCase 6 21067167638846 26 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 26) [0, 3, 6, 1] [2, 1, 6, 3, 4, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_27 : Block 6 1085 [10222331776077090] 21067167638846 27 28 :=
  singleCase 6 21067167638846 27 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 27) [1, 0, 2] [1, 2, 4, 5, 3, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_28 : Block 6 1085 [10222331776077090] 21067167638846 28 29 :=
  singleCase 6 21067167638846 28 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 28) [0, 2, 6, 2] [3, 6, 2, 1, 4, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_29 : Block 6 1085 [10222331776077090] 21067167638846 29 30 :=
  singleCase 6 21067167638846 29 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 29) [0, 1] [4, 0, 1, 2, 3, 5, 6] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_30 : Block 6 1085 [10222331776077090] 21067167638846 30 31 :=
  singleCase 6 21067167638846 30 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 30) [2, 0, 4, 3] [1, 6, 2, 4, 3, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_31 : Block 6 1085 [10222331776077090] 21067167638846 31 32 :=
  singleCase 6 21067167638846 31 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 31) [0, 3, 4] [1, 6, 2, 5, 3, 0, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_32 : Block 6 1085 [10222331776077090] 21067167638846 32 33 :=
  singleCase 6 21067167638846 32 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 32) [2, 5] [0, 6, 1, 2, 3, 4, 5] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_33 : Block 6 1085 [10222331776077090] 21067167638846 33 34 :=
  singleCase 6 21067167638846 33 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 33) [6, 0] [2, 3, 1, 4, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_34 : Block 6 1085 [10222331776077090] 21067167638846 34 35 :=
  singleCase 6 21067167638846 34 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 34) [2, 0, 4, 5] [1, 4, 5, 6, 2, 0, 3] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_35 : Block 6 1085 [10222331776077090] 21067167638846 35 36 :=
  singleCase 6 21067167638846 35 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 35) [0, 4] [1, 4, 5, 3, 2, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_36 : Block 6 1085 [10222331776077090] 21067167638846 36 37 :=
  singleCase 6 21067167638846 36 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 36) [2, 3, 0, 5] [2, 1, 5, 6, 3, 0, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_37 : Block 6 1085 [10222331776077090] 21067167638846 37 38 :=
  singleCase 6 21067167638846 37 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 37) [0, 1, 0] [2, 0, 1, 3, 5, 4, 6] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_38 : Block 6 1085 [10222331776077090] 21067167638846 38 39 :=
  singleCase 6 21067167638846 38 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 38) [0, 4, 5, 4] [2, 1, 4, 5, 3, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_39 : Block 6 1085 [10222331776077090] 21067167638846 39 40 :=
  singleCase 6 21067167638846 39 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 39) [0, 1] [2, 0, 1, 4, 3, 6, 5] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_40 : Block 6 1085 [10222331776077090] 21067167638846 40 41 :=
  singleCase 6 21067167638846 40 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 40) [2, 3, 6, 0] [3, 2, 4, 1, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_41 : Block 6 1085 [10222331776077090] 21067167638846 41 42 :=
  singleCase 6 21067167638846 41 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 41) [0, 1, 0] [5, 0, 1, 4, 2, 3, 6] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_42 : Block 6 1085 [10222331776077090] 21067167638846 42 43 :=
  singleCase 6 21067167638846 42 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 42) [0, 3, 5, 1] [2, 3, 5, 1, 4, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_43 : Block 6 1085 [10222331776077090] 21067167638846 43 44 :=
  singleCase 6 21067167638846 43 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 43) [1, 0, 4] [1, 4, 2, 6, 3, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_44 : Block 6 1085 [10222331776077090] 21067167638846 44 45 :=
  singleCase 6 21067167638846 44 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 44) [0, 2, 5, 1] [3, 2, 1, 5, 4, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_45 : Block 6 1085 [10222331776077090] 21067167638846 45 46 :=
  singleCase 6 21067167638846 45 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 45) [1, 0, 6] [1, 6, 3, 4, 2, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_46 : Block 6 1085 [10222331776077090] 21067167638846 46 47 :=
  singleCase 6 21067167638846 46 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 46) [2, 0, 3, 6] [1, 5, 6, 3, 2, 0, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_47 : Block 6 1085 [10222331776077090] 21067167638846 47 48 :=
  singleCase 6 21067167638846 47 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 47) [0, 2, 3] [1, 5, 6, 4, 2, 0, 3] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_48 : Block 6 1085 [10222331776077090] 21067167638846 48 49 :=
  singleCase 6 21067167638846 48 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 48) [3, 2, 5, 0] [1, 3, 6, 2, 4, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_49 : Block 6 1085 [10222331776077090] 21067167638846 49 50 :=
  singleCase 6 21067167638846 49 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 49) [0, 3] [1, 3, 2, 4, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_50 : Block 6 1085 [10222331776077090] 21067167638846 50 51 :=
  singleCase 6 21067167638846 50 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 50) [0, 3, 4, 3] [2, 4, 1, 3, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_51 : Block 6 1085 [10222331776077090] 21067167638846 51 52 :=
  singleCase 6 21067167638846 51 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 51) [0, 1] [6, 0, 1, 3, 2, 5, 4] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_52 : Block 6 1085 [10222331776077090] 21067167638846 52 53 :=
  singleCase 6 21067167638846 52 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 52) [0, 2, 4, 1] [3, 1, 2, 4, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_53 : Block 6 1085 [10222331776077090] 21067167638846 53 54 :=
  singleCase 6 21067167638846 53 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 53) [1, 0, 3] [1, 3, 6, 5, 2, 0, 4] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_54 : Block 6 1085 [10222331776077090] 21067167638846 54 55 :=
  singleCase 6 21067167638846 54 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 54) [2, 0, 6, 3] [1, 4, 3, 6, 2, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_55 : Block 6 1085 [10222331776077090] 21067167638846 55 56 :=
  singleCase 6 21067167638846 55 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 55) [0, 2, 6] [1, 4, 3, 5, 2, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_56 : Block 6 1085 [10222331776077090] 21067167638846 56 57 :=
  singleCase 6 21067167638846 56 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 56) [0, 2, 3, 2] [4, 2, 3, 1, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_57 : Block 6 1085 [10222331776077090] 21067167638846 57 58 :=
  singleCase 6 21067167638846 57 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 57) [0, 1] [5, 0, 1, 2, 6, 4, 3] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_58 : Block 6 1085 [10222331776077090] 21067167638846 58 59 :=
  singleCase 6 21067167638846 58 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 58) [2, 0, 5, 6] [1, 3, 5, 2, 4, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_59 : Block 6 1085 [10222331776077090] 21067167638846 59 60 :=
  singleCase 6 21067167638846 59 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 59) [0, 5, 6] [1, 3, 4, 2, 5, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_60 : Block 6 1085 [10222331776077090] 21067167638846 60 61 :=
  singleCase 6 21067167638846 60 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 60) [3, 0, 5, 4] [1, 2, 3, 5, 4, 0, 6] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_61 : Block 6 1085 [10222331776077090] 21067167638846 61 62 :=
  singleCase 6 21067167638846 61 (keep 1085 [10222331776077090] (certify 7 (extend (unpack 21067167638846) 61) [0, 4, 5] [1, 2, 3, 6, 4, 0, 5] (unpack 10222331776077090) (by decide +kernel)) (by decide))
theorem b7_1_62 : Block 6 1085 [10222331776077090] 21067167638846 62 63 :=
  singleCase 6 21067167638846 62 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 62) [2, 0, 3, 4] [1, 0, 2, 3, 4, 6, 5] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem b7_1_63 : Block 6 1085 [10222331776077090] 21067167638846 63 64 :=
  singleCase 6 21067167638846 63 (low 1085 [10222331776077090] (Maps.value (certify 7 (extend (unpack 21067167638846) 63) [0] [1, 0, 2, 4, 6, 3, 5] (unpack 10786389831089410) (by decide +kernel)) v7_10786389831089410) (by decide))
theorem row7_1 : Block 6 1085 [10222331776077090] 21067167638846 0 64 :=
  (merge (merge (merge (merge (merge (merge b7_1_0 b7_1_1) (merge b7_1_2 b7_1_3)) (merge (merge b7_1_4 b7_1_5) (merge b7_1_6 b7_1_7))) (merge (merge (merge b7_1_8 b7_1_9) (merge b7_1_10 b7_1_11)) (merge (merge b7_1_12 b7_1_13) (merge b7_1_14 b7_1_15)))) (merge (merge (merge (merge b7_1_16 b7_1_17) (merge b7_1_18 b7_1_19)) (merge (merge b7_1_20 b7_1_21) (merge b7_1_22 b7_1_23))) (merge (merge (merge b7_1_24 b7_1_25) (merge b7_1_26 b7_1_27)) (merge (merge b7_1_28 b7_1_29) (merge b7_1_30 b7_1_31))))) (merge (merge (merge (merge (merge b7_1_32 b7_1_33) (merge b7_1_34 b7_1_35)) (merge (merge b7_1_36 b7_1_37) (merge b7_1_38 b7_1_39))) (merge (merge (merge b7_1_40 b7_1_41) (merge b7_1_42 b7_1_43)) (merge (merge b7_1_44 b7_1_45) (merge b7_1_46 b7_1_47)))) (merge (merge (merge (merge b7_1_48 b7_1_49) (merge b7_1_50 b7_1_51)) (merge (merge b7_1_52 b7_1_53) (merge b7_1_54 b7_1_55))) (merge (merge (merge b7_1_56 b7_1_57) (merge b7_1_58 b7_1_59)) (merge (merge b7_1_60 b7_1_61) (merge b7_1_62 b7_1_63))))))
theorem lvl7 : Level 7 1085 [10222331776077090] := by
  apply advance lvl6 1085 [10222331776077090] (by decide)
  intro k hk
  simp at hk
  rcases hk with rfl | rfl
  · exact row7_0
  · exact row7_1

-- All neighbourhood masks for extensions from order 7.
theorem b8_0_0 : Block 7 3256 [] 10222331776077090 0 1 :=
  singleCase 7 10222331776077090 0 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 0) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351470080) (by decide +kernel)) v8_5233833869351470080) (by decide))
theorem b8_0_1 : Block 7 3256 [] 10222331776077090 1 2 :=
  singleCase 7 10222331776077090 1 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 1) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_2 : Block 7 3256 [] 10222331776077090 2 3 :=
  singleCase 7 10222331776077090 2 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 2) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351535620) (by decide +kernel)) v8_5233833869351535620) (by decide))
theorem b8_0_3 : Block 7 3256 [] 10222331776077090 3 4 :=
  singleCase 7 10222331776077090 3 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 3) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_4 : Block 7 3256 [] 10222331776077090 4 5 :=
  singleCase 7 10222331776077090 4 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 4) [] [0, 7, 3, 2, 4, 5, 6, 1] (unpack 5233833869351535620) (by decide +kernel)) v8_5233833869351535620) (by decide))
theorem b8_0_5 : Block 7 3256 [] 10222331776077090 5 6 :=
  singleCase 7 10222331776077090 5 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 5) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_6 : Block 7 3256 [] 10222331776077090 6 7 :=
  singleCase 7 10222331776077090 6 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 6) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833869368312844) (by decide +kernel)) v8_5233833869368312844) (by decide))
theorem b8_0_7 : Block 7 3256 [] 10222331776077090 7 8 :=
  singleCase 7 10222331776077090 7 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 7) [0, 1, 7] [7, 3, 1, 6, 0, 2, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_8 : Block 7 3256 [] 10222331776077090 8 9 :=
  singleCase 7 10222331776077090 8 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 8) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233833869351535620) (by decide +kernel)) v8_5233833869351535620) (by decide))
theorem b8_0_9 : Block 7 3256 [] 10222331776077090 9 10 :=
  singleCase 7 10222331776077090 9 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 9) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_10 : Block 7 3256 [] 10222331776077090 10 11 :=
  singleCase 7 10222331776077090 10 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 10) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233833869368312844) (by decide +kernel)) v8_5233833869368312844) (by decide))
theorem b8_0_11 : Block 7 3256 [] 10222331776077090 11 12 :=
  singleCase 7 10222331776077090 11 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 11) [0, 1, 5] [5, 4, 1, 6, 0, 2, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_12 : Block 7 3256 [] 10222331776077090 12 13 :=
  singleCase 7 10222331776077090 12 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 12) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869368312844) (by decide +kernel)) v8_5233833869368312844) (by decide))
theorem b8_0_13 : Block 7 3256 [] 10222331776077090 13 14 :=
  singleCase 7 10222331776077090 13 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 13) [0, 1, 0, 5, 7] [2, 0, 1, 3, 4, 5, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_14 : Block 7 3256 [] 10222331776077090 14 15 :=
  singleCase 7 10222331776077090 14 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 14) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233833873663280156) (by decide +kernel)) v8_5233833873663280156) (by decide))
theorem b8_0_15 : Block 7 3256 [] 10222331776077090 15 16 :=
  singleCase 7 10222331776077090 15 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 15) [0, 1, 3, 7] [2, 0, 1, 4, 7, 3, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_16 : Block 7 3256 [] 10222331776077090 16 17 :=
  singleCase 7 10222331776077090 16 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 16) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_17 : Block 7 3256 [] 10222331776077090 17 18 :=
  singleCase 7 10222331776077090 17 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 17) [0, 1, 0, 4, 7] [7, 6, 3, 4, 5, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_18 : Block 7 3256 [] 10222331776077090 18 19 :=
  singleCase 7 10222331776077090 18 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 18) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_19 : Block 7 3256 [] 10222331776077090 19 20 :=
  singleCase 7 10222331776077090 19 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 19) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_20 : Block 7 3256 [] 10222331776077090 20 21 :=
  singleCase 7 10222331776077090 20 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 20) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_21 : Block 7 3256 [] 10222331776077090 21 22 :=
  singleCase 7 10222331776077090 21 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 21) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_22 : Block 7 3256 [] 10222331776077090 22 23 :=
  singleCase 7 10222331776077090 22 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 22) [0, 1, 5, 0, 7] [4, 0, 5, 3, 2, 1, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_23 : Block 7 3256 [] 10222331776077090 23 24 :=
  singleCase 7 10222331776077090 23 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 23) [2, 1, 3, 7] [0, 5, 4, 7, 1, 2, 6, 3] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_24 : Block 7 3256 [] 10222331776077090 24 25 :=
  singleCase 7 10222331776077090 24 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 24) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_25 : Block 7 3256 [] 10222331776077090 25 26 :=
  singleCase 7 10222331776077090 25 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 25) [] [0, 5, 4, 3, 2, 1, 6, 7] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_26 : Block 7 3256 [] 10222331776077090 26 27 :=
  singleCase 7 10222331776077090 26 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 26) [0, 1, 5] [1, 2, 5, 6, 0, 4, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_27 : Block 7 3256 [] 10222331776077090 27 28 :=
  singleCase 7 10222331776077090 27 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 27) [1, 0, 3, 5, 7, 2] [3, 6, 7, 1, 2, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_28 : Block 7 3256 [] 10222331776077090 28 29 :=
  singleCase 7 10222331776077090 28 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 28) [0, 5, 7] [7, 3, 5, 6, 0, 4, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_29 : Block 7 3256 [] 10222331776077090 29 30 :=
  singleCase 7 10222331776077090 29 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 29) [3, 0, 1, 6] [7, 4, 3, 0, 6, 1, 5, 2] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_30 : Block 7 3256 [] 10222331776077090 30 31 :=
  singleCase 7 10222331776077090 30 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 30) [0, 5, 2, 1] [4, 0, 5, 3, 1, 2, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_31 : Block 7 3256 [] 10222331776077090 31 32 :=
  singleCase 7 10222331776077090 31 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 31) [0, 1, 4, 3, 7] [3, 6, 7, 5, 4, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_32 : Block 7 3256 [] 10222331776077090 32 33 :=
  singleCase 7 10222331776077090 32 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 32) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5234115344328180800) (by decide +kernel)) v8_5234115344328180800) (by decide))
theorem b8_0_33 : Block 7 3256 [] 10222331776077090 33 34 :=
  singleCase 7 10222331776077090 33 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 33) [0, 1] [1, 0, 2, 3, 4, 5, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_34 : Block 7 3256 [] 10222331776077090 34 35 :=
  singleCase 7 10222331776077090 34 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 34) [2, 0, 3, 7] [1, 2, 0, 4, 7, 3, 6, 5] (unpack 5233833869351535620) (by decide +kernel)) v8_5233833869351535620) (by decide))
theorem b8_0_35 : Block 7 3256 [] 10222331776077090 35 36 :=
  singleCase 7 10222331776077090 35 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 35) [0, 3, 5, 7, 3] [1, 0, 2, 4, 7, 3, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_36 : Block 7 3256 [] 10222331776077090 36 37 :=
  singleCase 7 10222331776077090 36 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 36) [2, 1, 3, 0] [7, 3, 0, 1, 4, 5, 6, 2] (unpack 5233833869351535620) (by decide +kernel)) v8_5233833869351535620) (by decide))
theorem b8_0_37 : Block 7 3256 [] 10222331776077090 37 38 :=
  singleCase 7 10222331776077090 37 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 37) [3, 7, 4, 5] [0, 1, 2, 7, 5, 4, 6, 3] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_38 : Block 7 3256 [] 10222331776077090 38 39 :=
  singleCase 7 10222331776077090 38 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 38) [2, 1, 4, 5] [0, 2, 1, 3, 5, 4, 6, 7] (unpack 5233833869368312844) (by decide +kernel)) v8_5233833869368312844) (by decide))
theorem b8_0_39 : Block 7 3256 [] 10222331776077090 39 40 :=
  singleCase 7 10222331776077090 39 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 39) [0, 1, 7] [5, 4, 2, 6, 0, 1, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_40 : Block 7 3256 [] 10222331776077090 40 41 :=
  singleCase 7 10222331776077090 40 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 40) [2, 1, 4, 0] [5, 4, 0, 1, 3, 7, 6, 2] (unpack 5233833869351535620) (by decide +kernel)) v8_5233833869351535620) (by decide))
theorem b8_0_41 : Block 7 3256 [] 10222331776077090 41 42 :=
  singleCase 7 10222331776077090 41 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 41) [3, 7, 4, 5] [0, 1, 2, 5, 7, 3, 6, 4] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_42 : Block 7 3256 [] 10222331776077090 42 43 :=
  singleCase 7 10222331776077090 42 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 42) [2, 1, 3, 7] [0, 2, 1, 4, 7, 3, 6, 5] (unpack 5233833869368312844) (by decide +kernel)) v8_5233833869368312844) (by decide))
theorem b8_0_43 : Block 7 3256 [] 10222331776077090 43 44 :=
  singleCase 7 10222331776077090 43 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 43) [0, 1, 5] [7, 3, 2, 6, 0, 1, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_44 : Block 7 3256 [] 10222331776077090 44 45 :=
  singleCase 7 10222331776077090 44 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 44) [2, 1, 3, 7] [0, 5, 4, 7, 1, 2, 6, 3] (unpack 5233833869368312844) (by decide +kernel)) v8_5233833869368312844) (by decide))
theorem b8_0_45 : Block 7 3256 [] 10222331776077090 45 46 :=
  singleCase 7 10222331776077090 45 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 45) [0, 1, 5, 7] [2, 0, 1, 3, 4, 5, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_46 : Block 7 3256 [] 10222331776077090 46 47 :=
  singleCase 7 10222331776077090 46 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 46) [1, 2, 1, 5, 7] [0, 2, 1, 3, 4, 5, 6, 7] (unpack 5233833873663280156) (by decide +kernel)) v8_5233833873663280156) (by decide))
theorem b8_0_47 : Block 7 3256 [] 10222331776077090 47 48 :=
  singleCase 7 10222331776077090 47 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 47) [3, 0, 1, 7] [2, 0, 1, 4, 7, 3, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_48 : Block 7 3256 [] 10222331776077090 48 49 :=
  singleCase 7 10222331776077090 48 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 48) [0, 5] [5, 0, 4, 3, 2, 1, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_49 : Block 7 3256 [] 10222331776077090 49 50 :=
  singleCase 7 10222331776077090 49 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 49) [1, 0, 2, 4, 7] [0, 1, 5, 3, 2, 4, 6, 7] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_50 : Block 7 3256 [] 10222331776077090 50 51 :=
  singleCase 7 10222331776077090 50 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 50) [2, 1, 3, 7] [0, 5, 4, 1, 7, 3, 6, 2] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_51 : Block 7 3256 [] 10222331776077090 51 52 :=
  singleCase 7 10222331776077090 51 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 51) [5, 0, 1] [5, 4, 1, 6, 0, 2, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_52 : Block 7 3256 [] 10222331776077090 52 53 :=
  singleCase 7 10222331776077090 52 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 52) [2, 1, 3, 7] [0, 5, 4, 7, 1, 2, 6, 3] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_53 : Block 7 3256 [] 10222331776077090 53 54 :=
  singleCase 7 10222331776077090 53 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 53) [0, 1, 5, 4] [7, 6, 3, 5, 4, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_54 : Block 7 3256 [] 10222331776077090 54 55 :=
  singleCase 7 10222331776077090 54 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 54) [0, 1, 5, 7] [4, 0, 5, 3, 2, 1, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_55 : Block 7 3256 [] 10222331776077090 55 56 :=
  singleCase 7 10222331776077090 55 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 55) [0, 1, 7] [5, 4, 2, 6, 0, 1, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_56 : Block 7 3256 [] 10222331776077090 56 57 :=
  singleCase 7 10222331776077090 56 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 56) [0, 1, 2, 1, 7] [5, 0, 4, 3, 1, 2, 6, 7] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_57 : Block 7 3256 [] 10222331776077090 57 58 :=
  singleCase 7 10222331776077090 57 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 57) [1, 0, 5] [1, 2, 5, 6, 0, 4, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_58 : Block 7 3256 [] 10222331776077090 58 59 :=
  singleCase 7 10222331776077090 58 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 58) [0, 1, 5] [7, 3, 4, 6, 0, 5, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_59 : Block 7 3256 [] 10222331776077090 59 60 :=
  singleCase 7 10222331776077090 59 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 59) [2, 1, 3, 7] [0, 2, 1, 7, 4, 5, 6, 3] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_60 : Block 7 3256 [] 10222331776077090 60 61 :=
  singleCase 7 10222331776077090 60 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 60) [0, 5, 7] [1, 2, 4, 6, 0, 5, 3, 7] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_61 : Block 7 3256 [] 10222331776077090 61 62 :=
  singleCase 7 10222331776077090 61 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 61) [0, 5, 7] [1, 2, 4, 6, 0, 5, 3, 7] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_62 : Block 7 3256 [] 10222331776077090 62 63 :=
  singleCase 7 10222331776077090 62 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 62) [2, 0, 5, 1] [4, 0, 5, 3, 1, 2, 6, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_63 : Block 7 3256 [] 10222331776077090 63 64 :=
  singleCase 7 10222331776077090 63 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 63) [0, 2, 3, 4, 7] [0, 2, 5, 7, 1, 4, 6, 3] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_64 : Block 7 3256 [] 10222331776077090 64 65 :=
  singleCase 7 10222331776077090 64 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 64) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_65 : Block 7 3256 [] 10222331776077090 65 66 :=
  singleCase 7 10222331776077090 65 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 65) [0, 1, 0, 3, 5] [5, 6, 4, 3, 7, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_66 : Block 7 3256 [] 10222331776077090 66 67 :=
  singleCase 7 10222331776077090 66 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 66) [] [0, 7, 3, 2, 4, 5, 6, 1] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_67 : Block 7 3256 [] 10222331776077090 67 68 :=
  singleCase 7 10222331776077090 67 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 67) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_68 : Block 7 3256 [] 10222331776077090 68 69 :=
  singleCase 7 10222331776077090 68 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 68) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_69 : Block 7 3256 [] 10222331776077090 69 70 :=
  singleCase 7 10222331776077090 69 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 69) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_70 : Block 7 3256 [] 10222331776077090 70 71 :=
  singleCase 7 10222331776077090 70 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 70) [0, 1, 7] [1, 2, 7, 6, 0, 3, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_71 : Block 7 3256 [] 10222331776077090 71 72 :=
  singleCase 7 10222331776077090 71 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 71) [1, 0, 4, 5, 2, 7] [4, 6, 5, 1, 2, 3, 0, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_72 : Block 7 3256 [] 10222331776077090 72 73 :=
  singleCase 7 10222331776077090 72 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 72) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_73 : Block 7 3256 [] 10222331776077090 73 74 :=
  singleCase 7 10222331776077090 73 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 73) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_74 : Block 7 3256 [] 10222331776077090 74 75 :=
  singleCase 7 10222331776077090 74 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 74) [0, 1, 5, 7, 0] [3, 0, 7, 4, 2, 1, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_75 : Block 7 3256 [] 10222331776077090 75 76 :=
  singleCase 7 10222331776077090 75 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 75) [2, 1, 4, 5] [0, 7, 3, 5, 1, 2, 6, 4] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_76 : Block 7 3256 [] 10222331776077090 76 77 :=
  singleCase 7 10222331776077090 76 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 76) [0, 5, 7] [5, 4, 7, 6, 0, 3, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_77 : Block 7 3256 [] 10222331776077090 77 78 :=
  singleCase 7 10222331776077090 77 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 77) [3, 7, 4, 5] [0, 1, 2, 5, 7, 3, 6, 4] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_78 : Block 7 3256 [] 10222331776077090 78 79 :=
  singleCase 7 10222331776077090 78 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 78) [0, 7, 2, 1] [3, 0, 7, 4, 1, 2, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_79 : Block 7 3256 [] 10222331776077090 79 80 :=
  singleCase 7 10222331776077090 79 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 79) [0, 1, 3, 4, 5] [4, 6, 5, 7, 3, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_80 : Block 7 3256 [] 10222331776077090 80 81 :=
  singleCase 7 10222331776077090 80 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 80) [0, 1, 3, 5, 0] [1, 6, 2, 7, 3, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_81 : Block 7 3256 [] 10222331776077090 81 82 :=
  singleCase 7 10222331776077090 81 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 81) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5305892562901026210) (by decide +kernel)) v8_5305892562901026210) (by decide))
theorem b8_0_82 : Block 7 3256 [] 10222331776077090 82 83 :=
  singleCase 7 10222331776077090 82 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 82) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_83 : Block 7 3256 [] 10222331776077090 83 84 :=
  singleCase 7 10222331776077090 83 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 83) [3, 5, 6, 5] [1, 4, 3, 2, 7, 5, 6, 0] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_84 : Block 7 3256 [] 10222331776077090 84 85 :=
  singleCase 7 10222331776077090 84 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 84) [] [0, 7, 3, 2, 4, 5, 6, 1] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_85 : Block 7 3256 [] 10222331776077090 85 86 :=
  singleCase 7 10222331776077090 85 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 85) [1, 4, 6, 1] [7, 1, 5, 3, 4, 2, 6, 0] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_86 : Block 7 3256 [] 10222331776077090 86 87 :=
  singleCase 7 10222331776077090 86 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 86) [2, 0, 5, 6] [1, 3, 2, 0, 6, 5, 7, 4] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_87 : Block 7 3256 [] 10222331776077090 87 88 :=
  singleCase 7 10222331776077090 87 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 87) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5305892562917868974) (by decide +kernel)) v8_5305892562917868974) (by decide))
theorem b8_0_88 : Block 7 3256 [] 10222331776077090 88 89 :=
  singleCase 7 10222331776077090 88 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 88) [] [0, 5, 4, 2, 3, 7, 6, 1] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_89 : Block 7 3256 [] 10222331776077090 89 90 :=
  singleCase 7 10222331776077090 89 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 89) [1, 3, 6, 1] [5, 1, 7, 4, 3, 2, 6, 0] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_90 : Block 7 3256 [] 10222331776077090 90 91 :=
  singleCase 7 10222331776077090 90 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 90) [2, 0, 7, 6] [1, 4, 2, 0, 6, 7, 5, 3] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_91 : Block 7 3256 [] 10222331776077090 91 92 :=
  singleCase 7 10222331776077090 91 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 91) [] [0, 1, 2, 4, 3, 7, 6, 5] (unpack 5305892562917868974) (by decide +kernel)) v8_5305892562917868974) (by decide))
theorem b8_0_92 : Block 7 3256 [] 10222331776077090 92 93 :=
  singleCase 7 10222331776077090 92 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 92) [2, 1, 5, 0, 4, 7] [2, 6, 1, 5, 4, 3, 0, 7] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_93 : Block 7 3256 [] 10222331776077090 93 94 :=
  singleCase 7 10222331776077090 93 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 93) [] [0, 7, 3, 4, 2, 1, 6, 5] (unpack 5305892562917868974) (by decide +kernel)) v8_5305892562917868974) (by decide))
theorem b8_0_94 : Block 7 3256 [] 10222331776077090 94 95 :=
  singleCase 7 10222331776077090 94 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 94) [0, 2, 1, 5, 3] [2, 6, 1, 3, 7, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_95 : Block 7 3256 [] 10222331776077090 95 96 :=
  singleCase 7 10222331776077090 95 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 95) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5305892567212836286) (by decide +kernel)) v8_5305892567212836286) (by decide))
theorem b8_0_96 : Block 7 3256 [] 10222331776077090 96 97 :=
  singleCase 7 10222331776077090 96 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 96) [0, 7] [7, 0, 3, 4, 2, 1, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_97 : Block 7 3256 [] 10222331776077090 97 98 :=
  singleCase 7 10222331776077090 97 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 97) [1, 0, 2, 3, 5] [0, 1, 7, 4, 2, 3, 6, 5] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_98 : Block 7 3256 [] 10222331776077090 98 99 :=
  singleCase 7 10222331776077090 98 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 98) [2, 1, 4, 5] [0, 7, 3, 1, 5, 4, 6, 2] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_99 : Block 7 3256 [] 10222331776077090 99 100 :=
  singleCase 7 10222331776077090 99 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 99) [7, 0, 1] [7, 3, 1, 6, 0, 2, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_100 : Block 7 3256 [] 10222331776077090 100 101 :=
  singleCase 7 10222331776077090 100 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 100) [0, 1, 2, 1, 5] [7, 0, 3, 4, 1, 2, 6, 5] (unpack 5233833869351470338) (by decide +kernel)) v8_5233833869351470338) (by decide))
theorem b8_0_101 : Block 7 3256 [] 10222331776077090 101 102 :=
  singleCase 7 10222331776077090 101 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 101) [1, 0, 7] [1, 2, 7, 6, 0, 3, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_102 : Block 7 3256 [] 10222331776077090 102 103 :=
  singleCase 7 10222331776077090 102 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 102) [0, 1, 7] [5, 4, 3, 6, 0, 7, 2, 1] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_103 : Block 7 3256 [] 10222331776077090 103 104 :=
  singleCase 7 10222331776077090 103 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 103) [2, 1, 4, 5] [0, 2, 1, 5, 3, 7, 6, 4] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_104 : Block 7 3256 [] 10222331776077090 104 105 :=
  singleCase 7 10222331776077090 104 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 104) [2, 1, 4, 5] [0, 7, 3, 5, 1, 2, 6, 4] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_105 : Block 7 3256 [] 10222331776077090 105 106 :=
  singleCase 7 10222331776077090 105 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 105) [0, 1, 7, 3] [5, 6, 4, 7, 3, 1, 0, 2] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_106 : Block 7 3256 [] 10222331776077090 106 107 :=
  singleCase 7 10222331776077090 106 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 106) [0, 1, 5, 7] [3, 0, 7, 4, 2, 1, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_107 : Block 7 3256 [] 10222331776077090 107 108 :=
  singleCase 7 10222331776077090 107 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 107) [0, 1, 5] [7, 3, 2, 6, 0, 1, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_108 : Block 7 3256 [] 10222331776077090 108 109 :=
  singleCase 7 10222331776077090 108 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 108) [0, 5, 7] [1, 2, 3, 6, 0, 7, 4, 5] (unpack 5233833869368247562) (by decide +kernel)) v8_5233833869368247562) (by decide))
theorem b8_0_109 : Block 7 3256 [] 10222331776077090 109 110 :=
  singleCase 7 10222331776077090 109 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 109) [0, 5, 7] [1, 2, 3, 6, 0, 7, 4, 5] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_110 : Block 7 3256 [] 10222331776077090 110 111 :=
  singleCase 7 10222331776077090 110 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 110) [2, 0, 7, 1] [3, 0, 7, 4, 1, 2, 6, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_111 : Block 7 3256 [] 10222331776077090 111 112 :=
  singleCase 7 10222331776077090 111 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 111) [0, 2, 3, 4, 5] [0, 2, 7, 5, 1, 3, 6, 4] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_112 : Block 7 3256 [] 10222331776077090 112 113 :=
  singleCase 7 10222331776077090 112 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 112) [1, 3, 4, 7, 0] [0, 4, 3, 2, 5, 7, 6, 1] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_113 : Block 7 3256 [] 10222331776077090 113 114 :=
  singleCase 7 10222331776077090 113 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 113) [] [0, 1, 2, 3, 4, 5, 6, 7] (unpack 5306174037877736930) (by decide +kernel)) v8_5306174037877736930) (by decide))
theorem b8_0_114 : Block 7 3256 [] 10222331776077090 114 115 :=
  singleCase 7 10222331776077090 114 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 114) [0, 5, 7, 3] [1, 6, 2, 3, 7, 4, 0, 5] (unpack 5233833869351535878) (by decide +kernel)) v8_5233833869351535878) (by decide))
theorem b8_0_115 : Block 7 3256 [] 10222331776077090 115 116 :=
  singleCase 7 10222331776077090 115 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 115) [0, 3, 5, 1] [1, 4, 3, 2, 7, 5, 0, 6] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_116 : Block 7 3256 [] 10222331776077090 116 117 :=
  singleCase 7 10222331776077090 116 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 116) [5, 0, 7] [5, 4, 7, 6, 0, 3, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_117 : Block 7 3256 [] 10222331776077090 117 118 :=
  singleCase 7 10222331776077090 117 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 117) [0, 1, 4, 7] [7, 1, 5, 3, 4, 2, 0, 6] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_118 : Block 7 3256 [] 10222331776077090 118 119 :=
  singleCase 7 10222331776077090 118 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 118) [0, 1, 7] [5, 4, 3, 6, 0, 7, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_119 : Block 7 3256 [] 10222331776077090 119 120 :=
  singleCase 7 10222331776077090 119 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 119) [2, 1, 5] [6, 2, 1, 3, 4, 5, 0, 7] (unpack 5305892562917868974) (by decide +kernel)) v8_5305892562917868974) (by decide))
theorem b8_0_120 : Block 7 3256 [] 10222331776077090 120 121 :=
  singleCase 7 10222331776077090 120 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 120) [7, 0, 5] [7, 3, 5, 6, 0, 4, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_121 : Block 7 3256 [] 10222331776077090 121 122 :=
  singleCase 7 10222331776077090 121 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 121) [0, 1, 3, 5] [5, 1, 7, 4, 3, 2, 0, 6] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_122 : Block 7 3256 [] 10222331776077090 122 123 :=
  singleCase 7 10222331776077090 122 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 122) [0, 1, 5] [7, 3, 4, 6, 0, 5, 2, 1] (unpack 5233834968863163686) (by decide +kernel)) v8_5233834968863163686) (by decide))
theorem b8_0_123 : Block 7 3256 [] 10222331776077090 123 124 :=
  singleCase 7 10222331776077090 123 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 123) [2, 1, 7] [6, 2, 1, 4, 3, 7, 0, 5] (unpack 5305892562917868974) (by decide +kernel)) v8_5305892562917868974) (by decide))
theorem b8_0_124 : Block 7 3256 [] 10222331776077090 124 125 :=
  singleCase 7 10222331776077090 124 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 124) [2, 1, 3, 7] [0, 3, 7, 1, 4, 5, 6, 2] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_125 : Block 7 3256 [] 10222331776077090 125 126 :=
  singleCase 7 10222331776077090 125 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 125) [1, 3, 2] [3, 0, 1, 2, 7, 4, 5, 6] (unpack 5305892562917868974) (by decide +kernel)) v8_5305892562917868974) (by decide))
theorem b8_0_126 : Block 7 3256 [] 10222331776077090 126 127 :=
  singleCase 7 10222331776077090 126 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 126) [0, 2, 1, 3, 4] [0, 3, 5, 1, 7, 4, 6, 2] (unpack 5233834968879875370) (by decide +kernel)) v8_5233834968879875370) (by decide))
theorem b8_0_127 : Block 7 3256 [] 10222331776077090 127 128 :=
  singleCase 7 10222331776077090 127 (low 3256 [] (Maps.value (certify 8 (extend (unpack 10222331776077090) 127) [1, 5, 7] [6, 1, 2, 3, 4, 5, 0, 7] (unpack 5305892567212836286) (by decide +kernel)) v8_5305892567212836286) (by decide))
theorem row8_0 : Block 7 3256 [] 10222331776077090 0 128 :=
  (merge (merge (merge (merge (merge (merge (merge b8_0_0 b8_0_1) (merge b8_0_2 b8_0_3)) (merge (merge b8_0_4 b8_0_5) (merge b8_0_6 b8_0_7))) (merge (merge (merge b8_0_8 b8_0_9) (merge b8_0_10 b8_0_11)) (merge (merge b8_0_12 b8_0_13) (merge b8_0_14 b8_0_15)))) (merge (merge (merge (merge b8_0_16 b8_0_17) (merge b8_0_18 b8_0_19)) (merge (merge b8_0_20 b8_0_21) (merge b8_0_22 b8_0_23))) (merge (merge (merge b8_0_24 b8_0_25) (merge b8_0_26 b8_0_27)) (merge (merge b8_0_28 b8_0_29) (merge b8_0_30 b8_0_31))))) (merge (merge (merge (merge (merge b8_0_32 b8_0_33) (merge b8_0_34 b8_0_35)) (merge (merge b8_0_36 b8_0_37) (merge b8_0_38 b8_0_39))) (merge (merge (merge b8_0_40 b8_0_41) (merge b8_0_42 b8_0_43)) (merge (merge b8_0_44 b8_0_45) (merge b8_0_46 b8_0_47)))) (merge (merge (merge (merge b8_0_48 b8_0_49) (merge b8_0_50 b8_0_51)) (merge (merge b8_0_52 b8_0_53) (merge b8_0_54 b8_0_55))) (merge (merge (merge b8_0_56 b8_0_57) (merge b8_0_58 b8_0_59)) (merge (merge b8_0_60 b8_0_61) (merge b8_0_62 b8_0_63)))))) (merge (merge (merge (merge (merge (merge b8_0_64 b8_0_65) (merge b8_0_66 b8_0_67)) (merge (merge b8_0_68 b8_0_69) (merge b8_0_70 b8_0_71))) (merge (merge (merge b8_0_72 b8_0_73) (merge b8_0_74 b8_0_75)) (merge (merge b8_0_76 b8_0_77) (merge b8_0_78 b8_0_79)))) (merge (merge (merge (merge b8_0_80 b8_0_81) (merge b8_0_82 b8_0_83)) (merge (merge b8_0_84 b8_0_85) (merge b8_0_86 b8_0_87))) (merge (merge (merge b8_0_88 b8_0_89) (merge b8_0_90 b8_0_91)) (merge (merge b8_0_92 b8_0_93) (merge b8_0_94 b8_0_95))))) (merge (merge (merge (merge (merge b8_0_96 b8_0_97) (merge b8_0_98 b8_0_99)) (merge (merge b8_0_100 b8_0_101) (merge b8_0_102 b8_0_103))) (merge (merge (merge b8_0_104 b8_0_105) (merge b8_0_106 b8_0_107)) (merge (merge b8_0_108 b8_0_109) (merge b8_0_110 b8_0_111)))) (merge (merge (merge (merge b8_0_112 b8_0_113) (merge b8_0_114 b8_0_115)) (merge (merge b8_0_116 b8_0_117) (merge b8_0_118 b8_0_119))) (merge (merge (merge b8_0_120 b8_0_121) (merge b8_0_122 b8_0_123)) (merge (merge b8_0_124 b8_0_125) (merge b8_0_126 b8_0_127)))))))
theorem lvl8 : Level 8 3256 [] := by
  apply advance lvl7 3256 [] (by decide)
  intro k hk
  simp at hk
  subst k
  exact row8_0
end StabilizerHalfLaw
