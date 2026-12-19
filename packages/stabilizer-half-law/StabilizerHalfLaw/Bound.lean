module
public import StabilizerHalfLaw.Table
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
set_option maxHeartbeats 1200000
theorem settings (F : Frame) :
    (axes F.V standard).Nodup ∧ (axes F.V standard).length = 3^F.V.length ∧
    ∀ a, a ∈ axes F.V standard ↔ ∀ j, j ∉ F.V → a j = Axis.Z :=
  ⟨ndT standard F.nd,lenT standard _,fun _ => fixed standard F.nd⟩

theorem correlation_free (F : Frame) (a : Basis) :
    h F a = 0 ↔ ∀ x, Supported F.V x →
      (∀ i ∈ F.V, row (a i) (F.X x i) (F.Z x i) = false) → x = z := by
  rw [triv]
  exact ⟨fun r x hx g => r x ((ck F a x).mpr ⟨hx,g⟩),fun r x hx =>
    r x ((ck F a x).mp hx).1 ((ck F a x).mp hx).2⟩

theorem graph_eight (G : Graph) (hn : n G = 8) : Q0 (graphF G) ≤ 3256 := by
  apply Int.le_of_not_gt
  intro gt
  obtain ⟨_,bad,_⟩ := lvl8 G G.V ⟨G.nd,fun _ h => h⟩ hn gt
  contradiction

theorem graph_bound (F : Frame) (G : Graph) (hg : OfGraph F G) (hn : n G = 8) :
    Q0 F ≤ 3256 := by
  have e : F = graphF G := by
    cases F
    simp only [OfGraph] at hg
    obtain ⟨rfl,rfl,rfl⟩ := hg
    rfl
  rw [e]
  exact graph_eight G hn

theorem scaled (F : Frame) (h : 8 ≤ F.V.length) :
    Q0 F ≤ 3256*3^(F.V.length-8) := by
  obtain ⟨G,hg,u⟩ := shrink F standard F.V F.nd (fun _ x => x) (anyPos F) 8 h
  rw [Int.mul_comm 3256]
  exact Int.le_trans u (Int.mul_le_mul_of_nonneg_left (graph_eight G hg)
    (Int.pow_nonneg (by decide)))

theorem half_law (F : Frame) (h : 8 ≤ F.V.length) :
    6561*Q0 F ≤ 3256*3^F.V.length ∧ 2*Q0 F < 3^F.V.length := by
  have u := scaled F h
  have p := Int.pow_pos (m:=F.V.length-8) (by decide : (0:Int)<3)
  have e : (3:Int)^F.V.length = 3^(F.V.length-8)*6561 := calc
    _ = (3:Int)^(F.V.length-8+8) := by rw [Nat.sub_add_cancel h]
    _ = _ := by rw [Int.pow_add];rfl
  rw [e];omega
end StabilizerHalfLaw
