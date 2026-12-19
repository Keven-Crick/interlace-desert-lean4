module
public import InterlaceDesert.Seed
public import InterlaceDesert.Twin
@[expose] public section
namespace InterlaceDesert
theorem fam (j : Nat) : ∃ G : Graph, n G = 7+j ∧ 0 ∈ G.V ∧
    c G 0 = 41*2^j ∧ c G 3 = 2^j ∧ ¬High G 4 := by
  induction j with
  | zero => exact ⟨g7,rfl,by decide,by simpa using base⟩
  | succ j ih =>
    obtain ⟨G,l,h,a,b,d⟩ := ih
    have ne : G.V ≠ [] := by intro e; simp [e] at h
    let v := G.V.max ne + 1
    have hv : v ∉ G.V := fun e => Nat.not_succ_le_self _ (List.le_max_of_mem e)
    refine ⟨twin G h hv,by simp [n,twin] at l ⊢; omega,by simp [twin,h],?_,?_,?_⟩
    · unfold c at *
      rw [double,a,Int.pow_succ]; omega
    · unfold c at *
      rw [double,b,Int.pow_succ,Int.mul_comm]
    rintro ⟨s,hs,t⟩
    rw [tnul] at t
    exact d ⟨_,fsup G h hs,t⟩
end InterlaceDesert
