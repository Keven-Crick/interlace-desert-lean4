module
public import InterlaceDesert.Induction
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1200000
open Classical
variable (G : Graph) (s : Vec) {D : Ids}
theorem capacity (a : Valid G D) (h : HasZero G s D) : 2^nul G s ≤ 2^D.length := by
  let f := fun u => restricted D (phi G s u)
  have m := ndmap (sk G s).nd (f:=f) (by
    intro x hx y hy e
    exact injK G s a h hx hy (by intro i hi; simpa [f,restricted,hi] using congrFun e i))
  rw [← ksize,← lenC,← List.length_map (f:=f)]
  apply m.length_le_of_subset
  intro y hy
  obtain ⟨x,_,rfl⟩ := List.mem_map.mp hy
  exact (memC a.nd).mpr (rs _ _)
theorem radHalf (a : Valid G D) (h : HasZero G s D) (ne : D ≠ []) :
    2 * (slice G s D false).length ≤ 2^D.length := by
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil D ne
  have t := half (subC a.nd) (f:=fun x => dot D x x) (diagAdd D)
    ⟨unitV i,(memC a.nd).mpr (su hi),by rw [du a.nd hi]; simp [unitV]⟩
  have p := (ndf (ndC a.nd) (fun x => decide (Good G s D x))).length_le_of_subset
    (l₂:=(cube D).filter (fun x => !(dot D x x))) (by
      intro y hy
      obtain ⟨m,b⟩ := (poolMem G s a).mp hy
      simp [b.2,(memC a.nd).mpr m])
  change (pool G s D).length ≤ _ at p
  have u := inPool G s a h
  rw [lenC] at t; omega
def Witness (D : Ids) (k : Nat) := ∃ x, Supported D x ∧ k ≤ nul G (s ⊕ᵥ x)
theorem lowerThree (a : Valid G D) (w : Witness G s D 3) (no : ¬Witness G s D 4) :
    64 * face G s D alpha ≥ 2^D.length := by
  obtain ⟨x,hx,b⟩ := w
  have m (y : Vec) (hy : Supported D y) : nul G (s ⊕ᵥ y) ≤ 3 :=
    Nat.le_of_not_gt (fun t => no ⟨_,hy,t⟩)
  have eq := Nat.le_antisymm (m x hx) b
  have t := multFace G (s ⊕ᵥ x) _ a (by
    intro y hy; rw [eq,assoc]; exact m _ (hx.add hy))
  rw [eq,shiftF G s a hx] at t
  have v : face G s D alpha = 2 * face G s D (hit 3) := by
    unfold face; rw [← tscale]
    apply te
    intro y hy
    have b := m y ((memC a.nd).mp hy)
    generalize nul G (s ⊕ᵥ y) = n at *
    match n with
    | 0 | 1 | 2 | 3 => decide
    | n+4 => omega
  have u := Nat.pow_le_pow_right (n:=2) (i:=D.length) (j:=D.length + 1 - 2^3 + 7)
    (by decide) (by omega)
  rw [Nat.pow_add] at u
  rw [v,int2]
  rw [int2] at t
  omega
theorem cutWitness (a : Valid G D) {i : Nat} (hi : i ∈ D) (w : Witness G s D 4) :
    Witness G s (D.erase i) 3 ∧ Witness G (unitV i ⊕ᵥ s) (D.erase i) 3 := by
  obtain ⟨x,hx,b⟩ := w
  have t := step G (s ⊕ᵥ x) (a.sub hi)
  cases e : x i
  · have g : Supported (D.erase i) x := by
      intro j hj
      by_cases l : j=i
      · subst j; exact e
      exact hx j (by rwa [List.mem_erase_of_ne l] at hj)
    exact ⟨⟨_,g,by omega⟩,⟨_,g,by rw [assoc]; omega⟩⟩
  have g : Supported (D.erase i) (unitV i ⊕ᵥ x) := by
    intro j hj
    by_cases l : i=j
    · subst j; simp [plus,unitV,e]
    rw [List.mem_erase_of_ne (Ne.symm l)] at hj
    simp [plus,unitV,beq_eq_false_iff_ne.mpr l,hx _ hj]
  exact ⟨⟨_,g,by rw [move,assoc]; omega⟩,⟨_,g,by rw [flipCancel]; omega⟩⟩
theorem lower (G : Graph) (s : Vec) (D : Ids) (a : Valid G D) (zero : nul G s = 0)
    (w : Witness G s D 3) : 64 * face G s D alpha ≥ 2^D.length := by
  by_cases v : Witness G s D 4
  case neg => exact lowerThree G s a w v
  by_cases e : ∃ x, Supported D x ∧ x ≠ z ∧ nul G (s ⊕ᵥ x) = 0
  · obtain ⟨x,hx,ne,t⟩ := e
    obtain ⟨i,hi,f⟩ := cutVec hx ne
    have p := cutV G a i
    obtain ⟨l,r⟩ := cutWitness G s a hi v
    have left := lower G s _ p zero l
    obtain ⟨y,hy,b⟩ := r
    have right := lower G (s ⊕ᵥ x) _ p t (by
      exact ⟨_,f.add hy,by rw [← flipCancel s x i,assoc,cancel]; exact b⟩)
    rw [← flipCancel s x i,shiftF G _ p f] at right
    rw [splitF G s a hi,cutPow hi]; omega
  obtain ⟨x,hx,b⟩ := v
  have cap := capacity G (s ⊕ᵥ x) a ⟨_,hx,by rw [assoc,xx,z',zero]⟩
  have le := Nat.le_trans (Nat.pow_le_pow_right (n:=2) (by decide) b) cap
  have ne : D ≠ [] := by rintro rfl; exact absurd le (by decide)
  have p := mass G s a ne
  have q : face G s D (hit 0) = 1 := by
    unfold face
    rw [single (ndC a.nd) (subC a.nd).zero,z',zero]; rfl
    intro y hy yn
    exact ite_eq_right (fun r => e ⟨y,(memC a.nd).mp hy,yn,r⟩)
  have t := signed G s a ne
  have u := radHalf G s a ⟨z,sz _,by rw [z',zero]⟩ ne
  rw [int2] at p ⊢
  omega
termination_by D.length
decreasing_by all_goals have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega
end InterlaceDesert
