module
public import NineCeiling.Nine.Top
public import NineCeiling.Eight.Top
public import NineCeiling.Witness
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 1200000

theorem graph_nine (G : Graph) (hn : n G = 9) : Q0 (graphF G) ≤ 9432 := by
  apply Int.le_of_not_gt
  intro gt
  obtain ⟨_,bad,_⟩ := Nlvl9 G G.V ⟨G.nd,fun _ h => h⟩ hn gt
  contradiction

theorem scaled_nine (F : Frame) (h : 9 ≤ F.V.length) :
    Q0 F ≤ 9432*3^(F.V.length-9) := by
  obtain ⟨G,hg,u⟩ := shrink F standard F.V F.nd (fun _ x => x) (anyPos F) 9 h
  rw [Int.mul_comm 9432]
  exact Int.le_trans u (Int.mul_le_mul_of_nonneg_left (graph_nine G hg)
    (Int.pow_nonneg (by decide)))

theorem nine_law (F : Frame) (h : 9 ≤ F.V.length) :
    19683*Q0 F ≤ 9432*3^F.V.length ∧ 2187*Q0 F ≤ 1048*3^F.V.length := by
  have u := scaled_nine F h
  have p := Int.pow_pos (m:=F.V.length-9) (by decide : (0:Int)<3)
  have e : (3:Int)^F.V.length = 3^(F.V.length-9)*19683 := calc
    _ = (3:Int)^(F.V.length-9+9) := by rw [Nat.sub_add_cancel h]
    _ = _ := by rw [Int.pow_add];rfl
  rw [e];omega

theorem nine_sharp : (∀ F : Frame, F.V.length = 9 → Q0 F ≤ 9432) ∧
    ∃ F : Frame, F.V.length = 9 ∧ Q0 F = 9432 := by
  refine ⟨fun F e => ?_,graphF g9,rfl,nineValue⟩
  simpa [e] using scaled_nine F (by omega)

theorem nine_not_lower : ¬ ∀ F : Frame, F.V.length = 9 → Q0 F ≤ 9431 := by
  intro h
  have t := h (graphF g9) rfl
  rw [nineValue] at t
  omega

/-- Consistency instance: the companion's own order-8 table gives HalfLaw's eight-site bound again. -/
theorem graph_eight_again (G : Graph) (hn : n G = 8) : Q0 (graphF G) ≤ 3256 := by
  apply Int.le_of_not_gt
  intro gt
  obtain ⟨_,bad,_⟩ := Elvl8 G G.V ⟨G.nd,fun _ h => h⟩ hn gt
  contradiction
end NineCeiling
