module
public import InterlaceDesert.Geometry
@[expose] public section
namespace InterlaceDesert
open Classical
set_option maxHeartbeats 1500000
variable (G : Graph) (s : Vec) {D : Ids}
noncomputable def pool (D : Ids) := (cube D).filter (fun y => decide (Good G s D y))
theorem poolMem {y : Vec} (a : Valid G D) : y ∈ pool G s D ↔ Supported D y ∧ Good G s D y := by
  simp [pool,memC a.nd]
theorem poolCount (a : Valid G D) (h : HasZero G s D) (k : nul G s = 3)
    (no : D.length ≥ 6 → ∀ x ∈ ker G s, ¬∀ i ∈ D, phi G s x i = true) :
    8 * (pool G s D).length ≤ 2^D.length ∧
    (D.length ≥ 6 → 16 * (pool G s D).length ≤ 2^D.length) := by
  let L := ker G s
  let F := fun (y x : Vec) => sg (dot D y (phi G s x))
  let P := fun y => total L (F y)
  let Q := fun y => sg (dot D y y) * P y
  have p (y : Vec) : P y = (if ∀ x ∈ L, dot D y (phi G s x) = false then 8 else 0) := by
    split
    next t =>
      unfold P F
      rw [te (g:=fun _ => 1) (fun x hx => by rw [t x hx]; rfl),tconst]
      unfold L; rw [ksize,k]; decide
    next t =>
      apply balance (sk G s) (f:=fun x => dot D y (phi G s x))
      · intro x w; rw [plin,dp']
      apply Classical.byContradiction
      intro e
      exact t (fun x hx => Bool.eq_false_iff.mpr (fun m => e ⟨x,hx,m⟩))
  have sumP : total (cube D) P = (cube D).length := by
    unfold P
    rw [swapS,single (sk G s).nd (sk G s).zero]
    · have u (x : Vec) : dot D x z = false := dz (by simp [z])
      simp [F,sg,u,tconst]
    intro x hx ne
    unfold F
    rw [fourier a.nd,ite_eq_right]
    intro t
    simp at t
    apply ne
    exact injK G s a h hx (sk G s).zero (by intro i hi; rw [pz]; exact t i hi)
  have count := tconst (pool G s D) 8
  rw [pool,tf] at count
  have lo := tle (l:=cube D) (f:=fun y => if decide (Good G s D y) then 8 else 0) (g:=P) (by
    intro y _
    rw [p]; split
    next t => rw [ite_eq_left (of_decide_eq_true t).1]; omega
    split <;> omega)
  rw [count,sumP,lenC] at lo
  unfold pool
  refine ⟨by omega,fun d => ?_⟩
  have sumQ : total (cube D) Q = 0 := by
    unfold Q P
    simp only [← tscale]
    rw [swapS,te (g:=fun _ => 0) ?_,tconst,Int.mul_zero]
    intro x hx
    simp only [F,← sgx]
    apply balance (subC a.nd) (f:=fun y => dot D y y ^^ dot D y (phi G s x))
    · intro y w; rw [diagAdd,dp]; simp [Bool.xor_left_comm]
    apply Classical.byContradiction
    intro t
    apply no d x hx
    intro i hi
    cases e : phi G s x i
    · exact False.elim (t ⟨unitV i,(memC a.nd).mpr (su hi),by rw [du a.nd hi,du a.nd hi,e]; simp [unitV]⟩)
    rfl
  have v := te (l:=cube D) (f:=fun y => P y + Q y)
    (g:=fun y => 2 * (if decide (Good G s D y) then 8 else 0)) (by
      intro y _
      unfold Q
      rw [p]
      unfold Good L sg
      by_cases t : ∀ x ∈ ker G s, dot D y (phi G s x) = false <;> cases e : dot D y y <;> simp [t] <;> omega)
  rw [tadd,sumP,sumQ,tscale,count,lenC] at v
  omega
theorem inPool (a : Valid G D) (h : HasZero G s D) :
    (slice G s D false).length ≤ (pool G s D).length := by
  let f := fun x => restricted D (err G s x)
  have m := ndmap (subR G s D).nd (f:=f) (by
    intro x hx y hy e
    exact injR G s a h hx hy (by intro i hi; simpa [f,restricted,hi] using congrFun e i))
  rw [← List.length_map (f:=f)]
  apply m.length_le_of_subset
  intro y hy
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
  exact (poolMem G s a).mpr ⟨rs _ _,goodR G s a hx⟩
theorem contained (a : Valid G D) (b : Sep G s D) (k : nul G s = 3) (d : D.length = 7)
    (h : HasZero G s D) {x : Vec} (hx : x ∈ slice G s D false) :
    ∃ u ∈ ker G s, ∀ i ∈ D, phi G s u i = err G s x i := by
  let f := fun u => restricted D (phi G s u)
  have m := ndmap (sk G s).nd (f:=f) (by
    intro x hx y hy e
    exact injK G s a h hx hy (by intro i hi; simpa [f,restricted,hi] using congrFun e i))
  have sub : (ker G s).map f ⊆ pool G s D := by
    intro y hy
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hy
    have e (i : Nat) (hi : i ∈ D) : f u i = phi G s u i := by simp [f,restricted,hi]
    refine (poolMem G s a).mpr ⟨rs _ _,fun v hv => ?_,?_⟩
    · rw [onD e]; exact self7 G s a b k d hu hv
    rw [onD e,dc,onD e]; exact self7 G s a b k d hu hu
  have c := (poolCount G s a h k (fun _ _ hx => noOnes G s a b k (.inr d) hx)).2 (by omega)
  rw [d] at c
  have t : restricted D (err G s x) ∈ (ker G s).map f := by
    apply Classical.byContradiction
    intro e
    have nd := List.nodup_cons.mpr ⟨e,m⟩
    have l := nd.length_le_of_subset (l₂:=pool G s D) (by
      intro y hy; rcases List.mem_cons.mp hy with rfl|hy
      · exact (poolMem G s a).mpr ⟨rs _ _,goodR G s a hx⟩
      exact sub hy)
    rw [List.length_cons,List.length_map,ksize,k] at l
    omega
  obtain ⟨u,hu,r⟩ := List.mem_map.mp t
  exact ⟨u,hu,fun i hi => by simpa [f,restricted,hi] using congrFun r i⟩
end InterlaceDesert
