module
public import StabilizerHalfLaw.Search
public import StabilizerRigidity.Projection
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
/-- Nine-vertex adjacency matrices with nine bits per row (`StabilizerHalfLaw.unpack` packs eight). -/
def unpack9 (x : Nat) : Mat := fun i j => x.testBit (9*i+j)
end NineCeiling
