module
public import StabilizerRigidity.Slice
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1600000
theorem graphPos (G : Graph) : 0 < Q0 (graphF G) := by
  have m := (fixed standard (c:=standard) G.nd).mpr (by simp)
  have e := oneTerm (ndT standard G.nd) m (fun x => hit 0 (h (graphF G) x))
    (by intro x _; unfold hit;split <;> omega)
  have t : h (graphF G) standard = 0 := (xzH G z).trans (zeroN G)
  rw [t] at e; exact e
theorem anyPos (F : Frame) : 0 < Q0 F := by
  obtain ⟨G,m⟩ := equivalent F
  rw [Q0,← wtLocal m];exact graphPos G
theorem shrink (F : Frame) (b : Basis) (D : Ids) (d : D.Nodup) (sub : D ⊆ F.V)
    (pos : 0 < weightT F D b (hit 0)) (k : Nat) (l : k ≤ D.length) :
    ∃ G : Graph, n G = k ∧ weightT F D b (hit 0) ≤ 3^(D.length-k)*Q0 (graphF G) := by
  by_cases r : k = D.length
  · have e : ∃ a ∈ axes D b, h F a = 0 := by
      apply Classical.byContradiction; intro q; rw [nonzeroQ _ _ d _ q] at pos;omega
    obtain ⟨a,m,u⟩ := e
    obtain ⟨G,v,w⟩ := normalize F d b m u
    rw [← v] at sub
    let H : Graph := ⟨D,d,G.A,G.linear,alternating _ d _ G.linear
      (by simp only [List.all_eq_true,Bool.not_eq_true'];exact fun i hi => azero G (sub hi))
      (by simp only [List.all_eq_true,beq_iff_eq];exact fun i hi j hj => col (sub hi) (sub hj))⟩
    refine ⟨H,r.symm,?_⟩
    rw [w,r,Nat.sub_self,Int.pow_zero,Int.one_mul]
    apply Int.le_of_eq
    change total (axes D standard) _ = total (axes D standard) _
    apply te; intro t ht
    apply congrArg (hit 0)
    rw [h,(restrictedChecks sub d ht).length_eq];rfl
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil (l:=D) (by rintro rfl;simp at l r;omega)
  obtain ⟨a,g⟩ : ∃ a, weightT F D b (hit 0) ≤ 3 * weightT F (D.erase i) (put b i a) (hit 0) := by
    rw [splitT _ _ d hi]
    apply Classical.byContradiction;intro h
    have p (a : Axis) := Int.lt_of_not_ge (fun t => h ⟨a,t⟩)
    have := p .X;have := p .Y;have := p .Z;omega
  obtain ⟨G,v,w⟩ := shrink F (put b i a) _ (d.erase i) (fun _ e => sub (List.erase_subset e))
    (by omega) k (by rw [List.length_erase_of_mem hi];omega)
  refine ⟨G,v,?_⟩
  rw [show D.length-k = ((D.erase i).length-k)+1 by rw [List.length_erase_of_mem hi];omega,
    Int.pow_succ,Int.mul_comm _ 3,Int.mul_assoc]
  omega
termination_by D.length
decreasing_by rw [List.length_erase_of_mem hi];omega
theorem profile (G : Graph) (a : High G 4) (l : 7 ≤ n G) :
    c G 0 + 9 ≤ 41*2^(n G-7) := by
  by_cases t : 7 = n G
  · have f := (global4 G a).2 (by omega)
    rw [← t] at f ⊢; omega
  have q := recur G a (41*2^(n G-8)-9) (by
    have := Int.pow_pos (m:=n G-8) (by decide : (0:Int)<2);omega) (by
      intro H h b
      have u := profile H b (by omega)
      rw [show n H-7 = n G-8 by omega] at u
      omega)
  rw [show n G-1 = n G-8+7 by omega,Int.pow_add] at q
  rw [show n G-7 = n G-8+1 by omega,Int.pow_succ];omega
termination_by n G
decreasing_by omega
theorem fromSeven (G : Graph) (a : High G 4) (l : 15 ≤ n G) :
    32768*c G 0 ≤ 10487*2^n G := by
  by_cases t : n G = 15
  · have q := profile G a (by omega)
    rw [t] at q ⊢;omega
  obtain ⟨H,d,h,e⟩ := reduce4 G a (by omega)
  have p := fromSeven H h (by omega)
  rw [← d,Int.pow_succ];omega
termination_by n G
decreasing_by omega
end StabilizerRigidity
