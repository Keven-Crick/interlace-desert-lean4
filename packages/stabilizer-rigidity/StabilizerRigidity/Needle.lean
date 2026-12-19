module
public import InterlaceDesert.Solution
@[expose] public section
open InterlaceDesert Classical
namespace StabilizerRigidity
set_option maxHeartbeats 1400000
variable {D : Ids} (G : Graph) (s : Vec)
theorem poolFour (a : Valid G D) (h : HasZero G s D) (k : nul G s = 4)
    (no : D.length ≥ 6 → ∀ x ∈ ker G s, ¬∀ i ∈ D, phi G s x i = true) :
    16 * (pool G s D).length ≤ 2^D.length ∧
    (D.length ≥ 6 → 32 * (pool G s D).length ≤ 2^D.length) := by
  let L := ker G s
  let F := fun (y x : Vec) => sg (dot D y (phi G s x))
  let P := fun y => total L (F y)
  let Q := fun y => sg (dot D y y) * P y
  have p (y : Vec) : P y = (if ∀ x ∈ L, dot D y (phi G s x) = false then 16 else 0) := by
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
  have count := tconst (pool G s D) 16
  rw [pool,tf] at count
  have lo := tle (l:=cube D) (f:=fun y => if decide (Good G s D y) then 16 else 0) (g:=P) (by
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
    (g:=fun y => 2 * (if decide (Good G s D y) then 16 else 0)) (by
      intro y _
      unfold Q
      rw [p]
      unfold Good L sg
      by_cases t : ∀ x ∈ ker G s, dot D y (phi G s x) = false <;> cases e : dot D y y <;> simp [t] <;> omega)
  rw [tadd,sumP,sumQ,tscale,count,lenC] at v
  omega
theorem nonnegW (a : Valid G D) (k : nul G s = 4) {u : Vec} (hu : u ∈ ker G s)
    (all : ∀ i ∈ D, phi G s u i = true) : 0 ≤ face G s D weight := by
  let f := fun x => dot D (err G s x) (err G s x)
  have lin (x y : Vec) : f (x ⊕ᵥ y) = (f x ^^ f y) := by unfold f; rw [elin,diagAdd]
  have t : face G s D weight = signN (nul G s) * total (slice G s D true) (fun x => sg (f x)) := by
    have e : face G s D weight = total (cube G.V) (col G s D) := by
      unfold face col
      rw [swapS]
      apply te
      intro y _
      have u := tconst (ker G (s ⊕ᵥ y)) (signN (nul G (s ⊕ᵥ y)))
      rw [ksize] at u
      have p := te (l:=cube G.V)
        (f:=fun x => if x ∈ ker G (s ⊕ᵥ y) then signN (nul G (s ⊕ᵥ y)) else 0)
        (g:=fun x => if G.V.all (fun i => !(err G (s ⊕ᵥ y) x i)) then signN (nul G (s ⊕ᵥ y)) else 0)
        (by intro x hx; simp [ker,hx])
      rw [p,← tf _ _ (fun _ => signN (nul G (s ⊕ᵥ y))),powW,Int.mul_comm]
      simpa only [ker,Int.natCast_pow,Int.cast_ofNat_Int] using u.symm
    rw [e,← tscale,slice,tf]
    apply te
    intro x hx
    rw [colEq G s a hx]
    simp [f]
  rw [t,k,show signN 4 = 1 from rfl,Int.one_mul,te (g:=fun _ => 1) ?_,tconst]; omega
  intro x hx
  obtain ⟨b,h⟩ := (ms G s _ _).mp hx
  have e := orth G s hu b
  rw [trim a.nd G.V G.nd a.sub _ _ (by intro i hi ne; simpa [ne] using h i hi)] at e
  have w : f x = false := by
    unfold f
    generalize D = l at all e ⊢
    induction l with
    | nil => rfl
    | cons i l ih =>
      have g (L : Ids) (t : ∀ j ∈ L, phi G s u j = true) :
          dot L (err G s x) (err G s x) = dot L (phi G s u) (err G s x) := by
        induction L with
        | nil => rfl
        | cons j l ih => simp [dot,t j (by simp),ih (fun j hj => t j (by simp [hj]))]
      exact (g _ all).trans e
  rw [w]; rfl
theorem neighbors (a : Valid G D) (p : Alone G s D) (k : nul G s = 4) (i : Nat) (hi : i ∈ D) :
    nul G (unitV i ⊕ᵥ s) = 3 := by
  have := down G s (a.sub hi) ((separated G s a p).live i hi); omega
def threes (G : Graph) (s : Vec) (D : Ids) :=
  (cube D).filter fun x => decide (nul G (s ⊕ᵥ x) = 3)
theorem spokes (a : Valid G D) (p : Alone G s D) (k : nul G s = 4) :
    (D.map unitV).Nodup ∧ D.map unitV ⊆ threes G s D := by
  constructor
  · apply ndmap a.nd
    intro i _ j _ e
    have u := congrFun e i; simp [unitV] at u; exact u.symm
  intro x hx
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hx
  exact List.mem_filter.mpr ⟨(memC a.nd).mpr (su hi),decide_eq_true (by rw [comm,neighbors G s a p k i hi])⟩
theorem isolated (a : Valid G D) (p : Alone G s D) (k : nul G s = 4)
    (tight : (threes G s D).length ≤ D.length) {i : Nat} (hi : i ∈ D) :
    Alone G (unitV i ⊕ᵥ s) (D.erase i) := by
  intro y hy ne
  have e : y i = false := hy i a.nd.not_mem_erase
  have t : unitV i ⊕ᵥ y ≠ z := by intro t; have := congrFun t i; simp [plus,unitV,e,z] at this
  have u := (su hi).add (hy.mono List.erase_subset)
  have b := p _ u t
  rw [neighbors G s a p k i hi,comm (unitV i) s,assoc]
  apply Nat.lt_of_le_of_ne (by omega)
  intro h
  have w : unitV i ⊕ᵥ y ∈ threes G s D :=
    List.mem_filter.mpr ⟨(memC a.nd).mpr u,decide_eq_true h⟩
  have nm : unitV i ⊕ᵥ y ∉ D.map unitV := by
    intro j; obtain ⟨v,_,r⟩ := List.mem_map.mp j
    have m := congrFun r i; simp [unitV,plus,e] at m
    subst v; exact ne (injp (unitV i) (by rw [z']; exact r.symm))
  obtain ⟨nd,sub⟩ := spokes G s a p k
  have l := (List.nodup_cons.mpr ⟨nm,nd⟩).length_le_of_subset (l₂:=threes G s D)
    (by intro x hx; rcases List.mem_cons.mp hx with rfl|hx; exact w; exact sub hx)
  simp at l; omega
theorem traceParity (x : Vec) (D : Ids) : (D.length - traceV D x : Int)%2=0 := by
  unfold traceV; induction D with
  | nil => rfl
  | cons i l ih => rw [List.length_cons,Int.natCast_add,tc]; have := sgval (x i); omega
theorem mustGrow (a : Valid G D) (p : Alone G s D) (k : nul G s = 4) (d : D.length=7)
    (no : ∀ x ∈ ker G s, ¬∀ i ∈ D, phi G s x i = true) :
    D.length < (threes G s D).length := by
  apply Nat.lt_of_not_ge
  intro t
  have sub := sk G s
  have en := energy G s a (separated G s a p)
  rw [ksize,k,d,tp (List.perm_cons_erase sub.zero),tc,score0,d] at en
  have b := tle (l:=(ker G s).erase z) (f:=fun x => score G s D x * score G s D x) (g:=fun _ => 4) (by
    intro x hx
    have h := List.erase_subset hx
    have ne : x ≠ z := by rintro rfl; exact sub.nd.not_mem_erase hx
    obtain ⟨i,hi,e⟩ : ∃ i ∈ D, phi G s x i = false := by
      apply Classical.byContradiction
      intro g; exact no x h (fun i hi => by cases l : phi G s x i; exact False.elim (g ⟨_,hi,l⟩); rfl)
    have u := cutV G a i
    have l := isolated G s a p k t hi
    have m := (downKer G s (a.sub hi) ((separated G s a p).live i hi)).mpr ⟨h,e⟩
    have w := tailEnergy G _ u (separated G _ u l) m ne (neighbors G s a p k i hi)
    have len : (D.erase i).length = 6 := by rw [List.length_erase_of_mem hi,d]
    rw [len] at w
    let y := score G (unitV i ⊕ᵥ s) (D.erase i) x
    have o : score G s D x = 1 + y := by
      unfold y score traceV
      rw [tp (List.perm_cons_erase hi),tc,e,te (l:=D.erase i)
        (g:=fun j => sg (phi G (unitV i ⊕ᵥ s) x j)) (by
          intro j hj
          rw [(flipOff G s (by rintro rfl; exact a.nd.not_mem_erase hj : i ≠ j) x).2])]
      unfold sg; simp
    have f := traceParity (phi G (unitV i ⊕ᵥ s) x) (D.erase i)
    rw [len] at f
    have q : y%2=1 := by unfold y score; omega
    have g : y*y ≤ 7 := w
    have z1 : y=1 ∨ y= -1 := by
      by_cases u : 3 ≤ y
      · have := Int.mul_le_mul u u (by decide) (by omega); omega
      by_cases u : 3 ≤ -y
      · have v := Int.mul_le_mul u u (by decide) (by omega); rw [Int.neg_mul_neg] at v; omega
      omega
    rw [o]; rcases z1 with r|r <;> rw [r] <;> decide)
  rw [tconst,List.length_erase_of_mem sub.zero,ksize,k] at b
  omega
end StabilizerRigidity
