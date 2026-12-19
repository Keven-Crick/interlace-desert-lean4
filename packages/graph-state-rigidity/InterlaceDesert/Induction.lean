module
public import InterlaceDesert.Seven
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1200000
variable (G : Graph) (s : Vec) {D : Ids}
theorem cutVec {x : Vec} (hx : Supported D x) (ne : x ≠ z) :
    ∃ i ∈ D, Supported (D.erase i) (unitV i ⊕ᵥ x) := by
  have ex : ∃ i, x i = true := by
    apply Classical.byContradiction
    intro h
    exact ne (funext fun i => Bool.eq_false_iff.mpr (fun e => h ⟨i,e⟩))
  obtain ⟨i,hi⟩ := ex
  refine ⟨i,Classical.byContradiction (fun e => by rw [hx _ e] at hi; contradiction),?_⟩
  intro j hj
  by_cases e : i=j
  · subst j; simp [plus,unitV,hi]
  rw [List.mem_erase_of_ne (Ne.symm e)] at hj
  simp [plus,unitV,beq_eq_false_iff_ne.mpr e,hx _ hj]
theorem flipCancel (s x : Vec) (i : Nat) :
    unitV i ⊕ᵥ s ⊕ᵥ (unitV i ⊕ᵥ x) = s ⊕ᵥ x := by
  rw [comm (unitV i) s,assoc,cancel]
theorem cutV (a : Valid G D) (i : Nat) : Valid G (D.erase i) :=
  ⟨a.nd.erase i,fun _ h => a.sub (List.erase_subset h)⟩
theorem cutPow {i : Nat} (hi : i ∈ D) : (2:Int)^D.length = 2^(D.erase i).length * 2 := by
  have e := (List.perm_cons_erase hi).length_eq
  rw [e,List.length_cons,Int.pow_succ]
theorem int2 (k : Nat) : (2:Int)^k = ((2^k : Nat):Int) := by simp
theorem multFace (G : Graph) (s : Vec) (D : Ids) (a : Valid G D)
    (m : Low G s D (nul G s)) :
    (2:Int)^(D.length + 1 - 2^nul G s) ≤ face G s D (hit (nul G s)) := by
  by_cases b : Alone G s D
  · have t := boundSep G s a (separated G s a b)
    rw [Nat.sub_eq_zero_of_le t,Int.pow_zero]
    have q := oneTerm (ndC a.nd) (subC a.nd).zero (fun x => hit (nul G s) (nul G (s ⊕ᵥ x)))
      (by intro x _; unfold hit; split <;> omega)
    simpa [face,hit] using q
  have ex : ∃ x, Supported D x ∧ x ≠ z ∧ nul G (s ⊕ᵥ x) = nul G s := by
    apply Classical.byContradiction
    intro t
    exact b fun x hx n => Nat.lt_of_le_of_ne (m x hx) (fun e => t ⟨_,hx,n,e⟩)
  obtain ⟨x,hx,ne,e⟩ := ex
  obtain ⟨i,hi,h⟩ := cutVec hx ne
  have p := cutV G a i
  have l := multFace G s _ p (fun y hy => m y (hy.mono List.erase_subset))
  have r := multFace G (s ⊕ᵥ x) _ p (by
    intro y hy
    rw [e,assoc]
    exact m _ (hx.add (hy.mono List.erase_subset)))
  rw [e,← flipCancel s x i,shiftF G _ p h] at r
  rw [splitF G s a hi]
  have u : D.length + 1 - 2^nul G s ≤ ((D.erase i).length + 1 - 2^nul G s) + 1 := by
    rw [List.length_erase_of_mem hi]; omega
  have w := Nat.pow_le_pow_right (n:=2) (by decide) u
  rw [Nat.pow_succ] at w
  rw [int2] at r l ⊢
  omega
termination_by D.length
decreasing_by all_goals have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega
theorem uniqueBound (a : Valid G D) (k : nul G s = 3) (b : Alone G s D) (h : HasZero G s D) :
    128 * face G s D (hit 0) ≤ 41 * 2^D.length := by
  have e := separated G s a b
  have hd := boundSep G s a e
  rw [k] at hd
  have ne : D ≠ [] := by
    rintro rfl
    obtain ⟨y,hy,u⟩ := h
    have t : y = z := funext fun i => hy _ (by simp)
    rw [t,z',k] at u; contradiction
  have t := mass G s a ne
  have p : face G s D alpha = 2 := by
    unfold face
    rw [single (ndC a.nd) (subC a.nd).zero, z',k]; rfl
    intro x hx xn
    have l := b x ((memC a.nd).mp hx) xn
    simp [alpha,show nul G (s ⊕ᵥ x) < 3 by omega]
  rw [p] at t
  have j := signed G s a ne
  have c := poolCount G s a h k (fun g _ hx => noOnes G s a e k (by omega) hx)
  have w := inPool G s a h
  by_cases u : D.length = 7
  · have l := two G s a b k u h
    rw [u] at t ⊢
    omega
  by_cases v : D.length = 6
  · have l := c.2 (by omega)
    rw [v] at t l ⊢
    omega
  have r := Nat.pow_le_pow_right (n:=2) (i:=D.length) (j:=5) (by decide) (by omega)
  rw [int2] at t ⊢
  omega
theorem desert (G : Graph) (s : Vec) (D : Ids) (a : Valid G D) (k : 3 ≤ nul G s) :
    128 * face G s D (hit 0) ≤ 41 * 2^D.length := by
  by_cases h : HasZero G s D
  case neg =>
    unfold face
    rw [te (f:=fun x => hit 0 (nul G (s ⊕ᵥ x))) (g:=fun _ => 0) (fun x hx => ite_eq_right (fun e => h ⟨_,(memC a.nd).mp hx,e⟩)),tconst,Int.mul_zero,Int.mul_zero]
    exact Int.mul_nonneg (by decide) (Int.pow_nonneg (by decide))
  by_cases u : ∃ x, Supported D x ∧ x ≠ z ∧ 3 ≤ nul G (s ⊕ᵥ x)
  · obtain ⟨x,hx,ne,e⟩ := u
    obtain ⟨i,hi,w⟩ := cutVec hx ne
    have p := cutV G a i
    have l := desert G s _ p k
    have r := desert G (s ⊕ᵥ x) _ p e
    rw [← flipCancel s x i,shiftF G _ p w] at r
    rw [splitF G s a hi,cutPow hi]; omega
  have eq : nul G s = 3 := by
    have ne : D ≠ [] := by
      rintro rfl
      obtain ⟨y,hy,t⟩ := h
      have e : y = z := funext fun i => hy _ (by simp)
      rw [e,z'] at t; omega
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil D ne
    have l := step G s (a.sub hi)
    have t : ¬3 ≤ nul G (unitV i ⊕ᵥ s) := fun e =>
      u ⟨_,su hi,by intro r; have := congrFun r i; simp [unitV,z] at this,by rw [comm]; exact e⟩
    omega
  exact uniqueBound G s a eq (fun x hx ne => by
    rw [eq]; exact Nat.lt_of_not_ge (fun t => u ⟨_,hx,ne,t⟩)) h
termination_by D.length
decreasing_by all_goals have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega
end InterlaceDesert
