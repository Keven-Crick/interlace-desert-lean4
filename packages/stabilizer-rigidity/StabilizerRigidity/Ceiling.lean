module
public import StabilizerRigidity.Four
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1800000
theorem capT (F : Frame) (b : Basis) (D : Ids) (d : D.Nodup) (sub : D ⊆ F.V) (l : 4 ≤ D.length) :
    81 * weightT F D b (hit 0) ≤ 44*3^D.length ∧
    (Reaches F D b 3 → 81 * weightT F D b (hit 0) + 324*3^(D.length-7) ≤ 44*3^D.length) := by
  by_cases e : D.length = 4
  · have := fourBound F (b:=b) d sub e
    rw [e]; constructor
    · omega
    intro t; have := this.2 t;omega
  have cut (i : Nat) (hi : i ∈ D) (a : Axis) :=
    capT F (put b i a) (D.erase i) (d.erase i) (fun _ g => sub (List.erase_subset g))
      (by rw [List.length_erase_of_mem hi];omega)
  have p (i : Nat) (hi : i ∈ D) : (3:Int)^D.length = 3^(D.erase i).length*3 := by
    rw [← Int.pow_succ,List.length_erase_of_mem hi,show (D.length-1).succ = D.length by omega]
  obtain ⟨j,hj⟩ := List.exists_mem_of_ne_nil (l:=D) (by rintro rfl; simp at l)
  have x := (cut j hj .X).1; have y := (cut j hj .Y).1; have z := (cut j hj .Z).1
  constructor
  · rw [splitT _ _ d hj,p j hj];omega
  intro g
  by_cases r : 8 ≤ D.length
  · obtain ⟨i,hi,t⟩ := tripleSplit F b 3 d sub g (by decide) r
    have st (a : Axis) := (cut i hi a).2 (by
      obtain ⟨u,m,q,v⟩ := t a
      exact ⟨u,sliceIn d m q,v⟩)
    rw [splitT _ _ d hi,p i hi,show D.length-7 = ((D.erase i).length-7)+1 by
      rw [List.length_erase_of_mem hi];omega,Int.pow_succ]
    have := st .X;have := st .Y;have := st .Z;omega
  obtain ⟨u,m,q⟩ := g
  have t := (cut j hj (u j)).2 ⟨u,sliceIn d m rfl,q⟩
  rw [show (D.erase j).length-7=0 by rw [List.length_erase_of_mem hj]; omega,Int.pow_zero] at t
  rw [splitT _ _ d hj,p j hj,Nat.sub_eq_zero_of_le (show D.length ≤ 7 by omega),Int.pow_zero]
  cases aju : u j <;> rw [aju] at t <;> omega
termination_by D.length
decreasing_by rw [List.length_erase_of_mem hi]; omega
theorem stronger (F : Frame) (l : 4 ≤ F.V.length) (e : Reaches F F.V standard 3) :
    2187 * Q0 F ≤ 1184*3^F.V.length := by
  have q := (capT F standard F.V F.nd (fun _ h => h) l).2 e
  have t : (3:Int)^F.V.length ≤ 2187*3^(F.V.length-7) := by
    have u := Nat.pow_le_pow_right (n:=3) (i:=F.V.length) (j:=7+(F.V.length-7)) (by decide) (by omega)
    rw [Nat.pow_add] at u
    simpa using (Int.ofNat_le.mpr u)
  change 2187 * weightT F F.V standard (hit 0) ≤ _
  omega
theorem valOne (F : Frame) : Q F 1 = Q0 F := by
  unfold Q Q0 hist
  apply te; intro b _
  cases h F b <;> simp [hit,Int.pow_succ]
end StabilizerRigidity
