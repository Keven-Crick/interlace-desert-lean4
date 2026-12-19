module
public import NineCeiling.Nine.Row9_0
public import NineCeiling.Nine.Row9_1
public import NineCeiling.Nine.Row9_2
public import NineCeiling.Nine.Row9_3
public import NineCeiling.Nine.Row9_4
public import NineCeiling.Nine.Row9_5
public import NineCeiling.Nine.Row9_6
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Nlvl9 : Level 9 9432 [] := by
  apply advance Nlvl8 9432 [] (by decide)
  intro k hk
  simp at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Nrow9_0
  · exact Nrow9_1
  · exact Nrow9_2
  · exact Nrow9_3
  · exact Nrow9_4
  · exact Nrow9_5
  · exact Nrow9_6
end NineCeiling
