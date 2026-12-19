module
public import InterlaceDesert.Face
@[expose] public section
namespace InterlaceDesert
open Classical
set_option maxHeartbeats 1200000
variable (G : Graph) (s : Vec) {D : Ids}
def relation (D : Ids) (b : Bool) (x : Vec) :=
  ∀ i ∈ G.V, if i ∈ D then (err G s x i ^^ phi G s x i) = b else err G s x i = false
noncomputable def slice (D : Ids) (b : Bool) :=
  (cube G.V).filter (fun x => decide (relation G s D b x))
theorem ms (b : Bool) (x : Vec) : x ∈ slice G s D b ↔ Supported G.V x ∧ relation G s D b x := by
  simp [slice,memC G.nd]
theorem relAdd {x y : Vec} {b c : Bool} (h : x ∈ slice G s D b) (k : y ∈ slice G s D c) :
    x ⊕ᵥ y ∈ slice G s D (b ^^ c) := by
  obtain ⟨a,h⟩ := (ms G s _ _).mp h
  obtain ⟨d,k⟩ := (ms G s _ _).mp k
  refine (ms G s _ _).mpr ⟨a.add d,fun i hi => ?_⟩
  specialize h i hi
  specialize k i hi
  rw [elin,plin]
  by_cases e : i ∈ D
  · simp only [e,↓reduceIte] at h k ⊢
    rw [← h,← k]; simp [plus,Bool.xor_left_comm]
  simp [e] at h k
  simp [e,plus,h,k]
theorem subR (D : Ids) : Sub (slice G s D false) := by
  refine ⟨ndf (ndC G.nd) _,(ms G s _ z).mpr ⟨sz _,?_⟩,fun hx hy => relAdd G s hx hy⟩
  intro i hi; simp [z,err,phi]
def restricted (D : Ids) (w : Vec) : Vec := fun i => decide (i ∈ D) && w i
theorem rs (D : Ids) (w : Vec) : Supported D (restricted D w) := by
  intro i hi; simp [restricted,hi]
theorem xorErr (x y : Vec) (i : Nat) :
    err G (s ⊕ᵥ y) x i = (if y i then phi G s x i else err G s x i) := by
  cases e : s i <;> cases h : y i <;> simp [err,phi,plus,e,h]
noncomputable def col (D : Ids) (x : Vec) :=
  total (cube D) fun y => if x ∈ ker G (s ⊕ᵥ y) then signN (nul G (s ⊕ᵥ y)) else 0
theorem colEq (a : Valid G D) {x : Vec} (hx : x ∈ cube G.V) :
    col G s D x = if relation G s D true x then
      signN (nul G s) * sg (dot D (err G s x) (err G s x)) else 0 := by
  have sx := (memC G.nd).mp hx
  by_cases b : ∃ i ∈ D, err G s x i = phi G s x i
  · obtain ⟨i,hi,e⟩ := b
    have nb : ¬ relation G s D true x := by
      intro h; have := h i (a.sub hi); simp [hi,e] at this
    rw [ite_eq_right nb]
    let f := fun y => if x ∈ ker G (s ⊕ᵥ y) then signN (nul G (s ⊕ᵥ y)) else 0
    have h := tp ((subC a.nd).trans ((memC a.nd).mpr (su hi))) f
    rw [tm,te (g:=fun y => -1 * f y) ?_,tscale] at h
    · change total (cube D) f = 0
      omega
    intro y _
    have u : err G (s ⊕ᵥ (unitV i ⊕ᵥ y)) x = err G (s ⊕ᵥ y) x := by
      funext j
      rw [xorErr,xorErr]
      by_cases ij : i=j
      · subst j; simp [e]
      simp [plus,unitV,beq_eq_false_iff_ne.mpr ij]
    unfold f
    simp only [mk,u]
    simp only [move s (unitV i),assoc (unitV i) s,signStep G _ (a.sub hi)]
    split <;> omega
  have ne (i : Nat) (hi : i ∈ D) : (err G s x i ^^ phi G s x i) = true := by
    have t : err G s x i ≠ phi G s x i := fun h => b ⟨i,hi,h⟩
    simpa using t
  let w := restricted D (err G s x)
  have hw := rs D (err G s x)
  have uniq (y : Vec) (hy : y ∈ cube D) (k : x ∈ ker G (s ⊕ᵥ y)) :
      relation G s D true x ∧ y = w := by
    have t := ((mk G _ _).mp k).2
    constructor
    · intro i hi
      split
      next h => exact ne i h
      next h =>
        specialize t i hi
        rw [xorErr,(memC a.nd |>.mp hy) i h] at t
        exact t
    funext i
    by_cases hi : i ∈ D
    · specialize t i (a.sub hi)
      have p := ne i hi
      rw [xorErr] at t
      simp only [w,restricted,hi,decide_true,Bool.true_and]
      revert t p; cases y i <;> cases err G s x i <;> cases phi G s x i <;> decide
    exact ((memC a.nd).mp hy i hi).trans (hw i hi).symm
  unfold col
  split
  next h =>
    have k : x ∈ ker G (s ⊕ᵥ w) := by
      refine (mk G _ _).mpr ⟨sx,fun i hi => ?_⟩
      rw [xorErr]
      specialize h i hi
      by_cases b : i ∈ D
      · simp [b] at h
        simp [w,restricted,b]; grind
      simp [b] at h
      simp [w,restricted,b,h]
    rw [single (ndC a.nd) ((memC a.nd).mpr hw) _ (fun y hy yn =>
      ite_eq_right (fun t => yn (uniq y hy t).2)),ite_eq_left k,signDot G s a _ hw]
    have e : dot D w w = dot D (err G s x) (err G s x) := by
      suffices ∀ l, l ⊆ D → dot l w w = dot l (err G s x) (err G s x) from this D (fun _ h => h)
      intro l
      induction l with
      | nil => intros; rfl
      | cons i l ih =>
        intro t
        have b := t (List.mem_cons_self ..)
        rw [dot,dot,ih (fun _ e => t (by simp [e]))]; simp [w,restricted,b]
    rw [show restricted D (err G s x) = w from rfl,e]
  next h =>
    rw [te (g:=fun _ => 0) (fun y hy => ite_eq_right (fun k => h (uniq y hy k).1)),tconst,Int.mul_zero]
theorem diagAdd (l : Ids) (x y : Vec) : dot l (x ⊕ᵥ y) (x ⊕ᵥ y) = (dot l x x ^^ dot l y y) := by
  rw [dp,dp',dp',dc l y x]; simp [Bool.xor_left_comm]
theorem signed (a : Valid G D) (hd : D ≠ []) :
    face G s D weight = (slice G s D false).length ∨
    face G s D weight = -((slice G s D false).length : Int) := by
  have nz : face G s D weight ≠ 0 := by
    have m := mass G s a hd
    have t := modW D.length
    rw [powW,pm] at t
    split at t <;> omega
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
  have ex : ∃ x, x ∈ slice G s D true := by
    cases e : slice G s D true with
    | nil => simp [e] at t; contradiction
    | cons x l => exact ⟨x,by simp⟩
  obtain ⟨x,hx⟩ := ex
  have sub := subR G s D
  have p : ((slice G s D false).map (plus x)).Perm (slice G s D true) := by
    apply neqperm (ndmap sub.nd (fun _ _ _ _ => injp _)) (ndf (ndC G.nd) _)
    intro y
    rw [List.mem_map]
    exact ⟨by rintro ⟨u,hu,rfl⟩; exact relAdd G s hx hu,
      fun hy => ⟨_,relAdd G s hx hy,cancel _ _⟩⟩
  rw [← tp p,tm] at t
  simp only [lin,sgx,tscale] at t
  by_cases b : ∃ y ∈ slice G s D false, f y = true
  · rw [balance sub lin b] at t; simp at t; contradiction
  rw [te (g:=fun _ => 1) (fun y hy => by
    rw [Bool.eq_false_iff.mpr (show f y ≠ true from fun r => b ⟨y,hy,r⟩)]; rfl),tconst,pm] at t
  rcases sgval (f x) with u|u <;> rw [u] at t <;> split at t <;> omega
end InterlaceDesert
