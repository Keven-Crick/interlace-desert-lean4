module
public import InterlaceDesert.Dual
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1000000
variable (G : Graph) (s : Vec) {D : Ids}
theorem common (a : Valid G D) (b : Sep G s D) (k : nul G s = 3) (d : D.length = 7)
    {x y : Vec} (hx : x ∈ ker G s) (hy : y ∈ ker G s) :
    ∃ i ∈ D, phi G s x i = false ∧ phi G s y i = false := by
  have w (u : Vec) (hu : u ∈ ker G s) : -1 ≤ traceV D (phi G s u) := by
    by_cases e : u=z
    · subst u; simp [traceV,z,sg,tconst,d]
    rw [trace7 G s a b k d hu e]; omega
  apply Classical.byContradiction
  intro no
  have e := te (l:=D) (f:=fun i => sg (phi G s x i) + sg (phi G s y i) + sg (phi G s (x ⊕ᵥ y) i))
    (g:=fun _ => -1) (by
      intro i hi
      rw [plin]
      simp only [plus]
      cases u : phi G s x i <;> cases v : phi G s y i <;> first | decide | exact False.elim (no ⟨i,hi,u,v⟩))
  rw [tadd,tadd,tconst,d] at e
  have u := w _ hx
  have v := w _ hy
  have t := w _ ((sk G s).add hx hy)
  unfold traceV at u v t
  omega
theorem diagMask (d : D.Nodup) : ∀ i, mask D i = decide (i ∈ D) := by
  induction D with
  | nil => simp [mask,z]
  | cons j l ih =>
    obtain ⟨h,dl⟩ := List.nodup_cons.mp d
    intro i
    by_cases e : j=i
    · subst j; simp [mask,plus,unitV,ih dl,h]
    simp [mask,plus,unitV,ih dl,beq_eq_false_iff_ne.mpr e,Ne.symm e]
theorem diagonal (d : D.Nodup) : sg (dot D (mask D) (mask D)) = signN D.length := by
  have h (l : Ids) (hl : l ⊆ D) : sg (dot l (mask D) (mask D)) = signN l.length := by
    induction l with
    | nil => rfl
    | cons i l ih =>
      rw [dot,diagMask d i,decide_eq_true (hl (by simp)),sgx,ih (fun _ e => hl (by simp [e]))]
      unfold signN; rw [List.length_cons,Int.pow_succ]; change -1 * _ = _; omega
  exact h _ (fun _ e => e)
theorem moveR (a : Valid G D) {x u : Vec} (hx : x ∈ slice G s D false) (hu : u ∈ ker G s)
    (e : ∀ i ∈ D, phi G s u i = err G s x i)
    {i : Nat} (h : phi G s u i = false) :
    x ⊕ᵥ u ∈ ker G (s ⊕ᵥ mask (D.erase i)) := by
  obtain ⟨o,p⟩ := rr G s hx
  obtain ⟨t,v⟩ := (mk G s u).mp hu
  refine (mk G _ _).mpr ⟨((ms G s _ _).mp hx).1.add t,fun j hj => ?_⟩
  rw [xorErr,diagMask (a.nd.erase i),elin,plin]
  by_cases b : j=i
  · subst j
    have ne := a.nd.not_mem_erase (a:=i)
    by_cases g : i ∈ D
    · simp [ne,plus,v i hj,← e i g,h]
    simp [ne,plus,v i hj,o i hj g]
  by_cases g : j ∈ D
  · simp [List.mem_erase_of_ne b,g,plus,e j g,p j g hj]
  simp [List.mem_erase_of_ne b,g,plus,v j hj,o j hj g]
theorem two (a : Valid G D) (alone : Alone G s D) (k : nul G s = 3) (d : D.length = 7)
    (h : HasZero G s D) : (slice G s D false).length ≤ 2 := by
  classical
  have b := separated G s a alone
  let R := slice G s D false
  have r0 := (subR G s D).zero
  by_cases g : ∃ x ∈ R, x ≠ z
  case neg =>
    have t := (subR G s D).nd.length_le_of_subset (l₂:=[z]) (by
      intro x hx; rw [List.mem_singleton]; exact Classical.byContradiction (fun e => g ⟨x,hx,e⟩))
    exact Nat.le_trans t (by decide)
  obtain ⟨x,hx,xn⟩ := g
  apply (subR G s D).nd.length_le_of_subset (l₂:=[x,z])
  intro y hy
  apply Classical.byContradiction
  intro ny
  simp at ny
  obtain ⟨u,hu,eu⟩ := contained G s a b k d h hx
  obtain ⟨v,hv,ev⟩ := contained G s a b k d h hy
  obtain ⟨i,hi,gu,gv⟩ := common G s a b k d hu hv
  let w := mask (D.erase i)
  have diff {x y u v : Vec} (hx : x ∈ R) (hy : y ∈ R) (hu : u ∈ ker G s) (hv : v ∈ ker G s)
      (e : x ⊕ᵥ u = y ⊕ᵥ v) : x = y := by
    apply injR G s a h hx hy
    intro j hj
    have t := congrFun (congrArg (err G s) e) j
    rw [elin,elin] at t
    simpa [plus,((mk G s _).mp hu).2 j (a.sub hj),((mk G s _).mp hv).2 j (a.sub hj)] using t
  have nd : [x ⊕ᵥ u,y ⊕ᵥ v,z].Nodup := by
    simp only [List.nodup_cons,List.mem_cons,List.not_mem_nil,or_false,not_or,List.nodup_nil]
    exact ⟨⟨fun e => ny.1 (diff hx hy hu hv e).symm,
      fun e => xn (diff hx r0 hu (sk G s).zero (by simpa using e))⟩,
      ⟨fun e => ny.2 (diff hy r0 hv (sk G s).zero (by simpa using e)),by simp⟩⟩
  have t := nd.length_le_of_subset (l₂:=ker G (s ⊕ᵥ w)) (by
    intro p hp; simp at hp
    rcases hp with rfl|rfl|rfl
    · exact moveR G s a hx hu eu gu
    · exact moveR G s a hy hv ev gv
    exact (sk G _).zero)
  have dl : (D.erase i).length = 6 := by rw [List.length_erase_of_mem hi,d]
  have sw : Supported (D.erase i) w := by
    intro j hj; simp [w,diagMask (a.nd.erase i),hj]
  have e := diagonal (a.nd.erase i)
  rw [dl] at e
  have wn : w ≠ z := by
    obtain ⟨j,hj⟩ := List.exists_mem_of_ne_nil (D.erase i) (by intro r; rw [r] at dl; contradiction)
    intro r; have := congrFun r j; simp [w,diagMask (a.nd.erase i),hj,z] at this
  have l := alone w (sw.mono List.erase_subset) wn
  have q := signDot G s (D:=D.erase i) ⟨a.nd.erase i,fun _ t => a.sub (List.erase_subset t)⟩ w sw
  rw [k,show sg (dot (D.erase i) w w) = signN 6 from e,pm] at q
  rw [ksize] at t
  change 3 ≤ 2^nul G (s ⊕ᵥ w) at t
  change (if nul G (s ⊕ᵥ w)%2=1 then (-1:Int) else 1) = -1 at q
  have eq : nul G (s ⊕ᵥ w) = 1 := by split at q <;> omega
  rw [eq] at t; omega
end InterlaceDesert
