module
public import NineCeiling.Eight.Row8_0
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
theorem Elvl8 : Level 8 3256 [] := by
  apply advance Elvl7 3256 [] (by decide)
  intro k hk
  simp at hk
  subst k
  exact Erow8_0
end NineCeiling
