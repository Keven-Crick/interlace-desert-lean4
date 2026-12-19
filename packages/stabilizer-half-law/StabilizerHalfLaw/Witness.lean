module
public import StabilizerHalfLaw.Table
public import StabilizerHalfLaw.Distance
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000
theorem firstValue : Q0 (graphF g0) = 3248 :=
  v8_5305892562917868974 g0 g0.V ⟨g0.nd,fun _ h => h⟩ rfl fits0
theorem secondValue : Q0 (graphF g1) = 3256 :=
  v8_5305892567212836286 g1 g1.V ⟨g1.nd,fun _ h => h⟩ rfl fits1

theorem pair :
    ∃ (G H : Graph) (F R : Frame), OfGraph F G ∧ OfGraph R H ∧
      F.V.length = 8 ∧ R.V.length = 8 ∧ Q0 F = 3248 ∧ Q0 R = 3256 ∧
      distanceFour F ∧ distanceFour R ∧ enumerator F = enumerator R ∧
      (List.range 9).map (enumerator F) = [1,0,0,0,26,64,72,64,29] := by
  have pe : (weights (graphF g0)).Perm (weights (graphF g1)) := by
    rw [calc0,calc1]
    exact List.isPerm_iff.mp (by decide +kernel)
  have d : distanceFour (graphF g0) := by
    unfold distanceFour
    rw [calc0]
    have a : w0.all (fun k => (k == 0) || decide (4 ≤ k)) = true := by decide +kernel
    simp only [List.all_eq_true,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at a
    exact ⟨by decide +kernel,fun k h e => (a k h).resolve_left e⟩
  refine ⟨g0,g1,graphF g0,graphF g1,⟨rfl,rfl,rfl⟩,⟨rfl,rfl,rfl⟩,rfl,rfl,
    firstValue,secondValue,d,⟨pe.mem_iff.mp d.1,fun k hk => d.2 k (pe.mem_iff.mpr hk)⟩,
    funext (fun k => (pe.filter (· == k)).length_eq),?_⟩
  unfold enumerator
  rw [show weights (graphF g0) = w0 from calc0]
  decide +kernel
end StabilizerHalfLaw
