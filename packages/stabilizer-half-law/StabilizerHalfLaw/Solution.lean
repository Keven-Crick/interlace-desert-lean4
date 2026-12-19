module
public import StabilizerHalfLaw.Bound
public import StabilizerHalfLaw.Witness
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
theorem sharp : (∀ F : Frame, F.V.length = 8 → Q0 F ≤ 3256) ∧
    ∃ F : Frame, F.V.length = 8 ∧ Q0 F = 3256 := by
  refine ⟨fun F e => ?_,graphF g1,rfl,secondValue⟩
  simpa [e] using scaled F (by omega)
end StabilizerHalfLaw
