module
public import GraphStateRigidity.Quantum
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert
set_option maxHeartbeats 1200000
variable {G : Graph} {i : Nat} {x y : Vec} {D : Ids}

theorem had_twice (i : Nat) (f : Vec → Int) (b : Vec) : had i (had i f) b = 2*f b := by
  have e : (unitV i ⊕ᵥ b) i = !(b i) := by simp [plus,unitV]
  cases h : b i <;> simp [had,e,h] <;> omega

def act (G : Graph) (x y : Vec) (a : Bool) (f : Vec → Int) (b : Vec) :=
  signBit (a ^^ dot G.V y b) * f (x ⊕ᵥ b)

def axis (i : Nat) (v : Bool) := if v then unitV i else z

/-- Conjugating a local X by the basis change turns it into a Z. -/
theorem swap_axis (hi : i ∈ G.V) (hx : x i = false) (hy : y i = false)
    (a v : Bool) (f : Vec → Int) :
    had i (act G (axis i v ⊕ᵥ x) y a f) = act G x (axis i v ⊕ᵥ y) a (had i f) := by
  funext b
  have t : (x ⊕ᵥ b) i = b i := by simp [plus,hx]
  have u : dot G.V y (unitV i ⊕ᵥ b) = dot G.V y b := by
    rw [dp',dc _ y (unitV i),du G.nd hi,hy,Bool.false_xor]
  have w : x ⊕ᵥ (unitV i ⊕ᵥ b) = unitV i ⊕ᵥ (x ⊕ᵥ b) := by rw [move,assoc]
  cases v <;> simp only [had,act,axis,ite_true,Bool.false_eq_true,ite_false,zz,
    t,u,dp,du G.nd hi,assoc,w,cancel] <;>
    cases h : b i <;> cases ha : a <;> cases hd : dot G.V y b <;>
      simp [signBit] <;> omega

theorem had_injective (hi : i ∈ G.V) (f g : Vec → Int) :
    (∀ b, Supported G.V b → had i f b = had i g b) ↔
    (∀ b, Supported G.V b → f b = g b) := by
  constructor
  · intro h b hb
    have e : had i (had i f) b = had i (had i g) b := by
      rw [had,h b hb,h _ ((su hi).add hb)]
      rfl
    rw [had_twice,had_twice] at e
    omega
  · intro h b hb; rw [had,had,h b hb,h _ ((su hi).add hb)]

theorem diagonal (a : Bool) (d : Valid G D) (hx : Supported D x)
    (hy : ∀ i ∈ D, y i = false) (f : Vec → Int) :
    (∀ b, Supported G.V b → act G x y a f b = f b) ↔
    ∀ b, Supported G.V b → changeBasis D f b ≠ 0 → dot G.V (x ⊕ᵥ y) b = a := by
  induction D generalizing x y f with
  | nil =>
    have e : x = z := funext fun i => hx i (by simp)
    rw [e,zz]
    apply forall_congr'; intro b
    apply forall_congr'; intro _
    change act G z y a f b = f b ↔ f b ≠ 0 → dot G.V y b = a
    cases a <;> cases t : dot G.V y b <;> simp [act,t,signBit] <;> omega
  | cons i D ih =>
    obtain ⟨ni,nd⟩ := List.nodup_cons.mp d.nd
    have hi := d.sub (List.mem_cons_self (a:=i) (l:=D))
    let u := axis i (x i)
    let r := u ⊕ᵥ x
    have ri : r i = false := by cases p : x i <;> simp [r,u,axis,p,plus,unitV]
    have hr : Supported D r := by
      intro j hj
      by_cases e : i=j
      · exact e ▸ ri
      have b := hx j (by simp [Ne.symm e,hj])
      cases p : x i <;> simp [r,u,axis,p,plus,unitV,e,b]
    have ht : ∀ j ∈ D, (u ⊕ᵥ y) j = false := by
      intro j hj
      have e : i ≠ j := by rintro rfl; contradiction
      cases p : x i <;> simp [u,axis,p,plus,z,unitV,e,hy j (by simp [hj])]
    have he : u ⊕ᵥ r = x := cancel _ _
    have H := swap_axis hi ri (hy i (by simp)) a (x i) f
    change had i (act G (u ⊕ᵥ r) y a f) = act G r (u ⊕ᵥ y) a (had i f) at H
    rw [he] at H
    rw [← had_injective hi,H,ih ⟨nd,fun _ hj => d.sub (List.mem_cons_of_mem _ hj)⟩ hr ht,
      move r u y,he]
    rfl

theorem measurement_iff (G : Graph) (s m : Vec) (a : Bool) (hm : Supported G.V m) :
    Deterministic G s m a ↔ Check G s (observable s m a) := by
  let p := observable s m a
  have hx : Supported (G.V.filter s) p.x := by
    intro i hi; simp at hi
    by_cases e : i ∈ G.V
    · simp [p,observable,hi e]
    simp [p,observable,hm i e]
  have hy : ∀ i ∈ G.V.filter s, p.zz i = false := by
    intro i hi; simp [p,observable,(List.mem_filter.mp hi).2]
  have eq : p.x ⊕ᵥ p.zz = m := by
    funext i; cases h : s i <;> simp [plus,p,observable,h]
  have v : validP G p := by
    refine ⟨hx.mono (fun _ hi => (List.mem_filter.mp hi).1),?_⟩
    intro i hi; simp [p,observable,hm i hi]
  have c : compatible G s p := by
    intro i _; cases e : s i <;> simp [p,observable,e]
  have r := diagonal a (G:=G) ⟨ndf G.nd s,fun _ hi => (List.mem_filter.mp hi).1⟩ hx hy
    (fun b => signBit (edges G G.V b))
  rw [eq] at r
  change Deterministic G s m a ↔ Check G s p
  unfold Deterministic measured
  rw [← r,Check,and_iff_left c,stabilizes,and_iff_right v,and_iff_right (show p.lo = false from rfl)]
  apply forall_congr'; intro b
  apply forall_congr'; intro _
  have neg : p.neg = a := rfl
  rw [neg,act]
  cases a <;> cases dot G.V p.zz b <;> cases edges G G.V b <;>
    cases edges G G.V (p.x ⊕ᵥ b) <;> decide

theorem outcome_exists (G : Graph) (s : Vec) :
    ∃ b, Supported G.V b ∧ measured G s b ≠ 0 := by
  apply Classical.byContradiction
  intro h
  have d : Deterministic G s z true := fun b hb nz => False.elim (h ⟨b,hb,nz⟩)
  have e := ((stabilizer G _).mp ((measurement_iff G s z true (sz _)).mp d).1).2
  have ex : (observable s z true).x = z := by funext i; simp [observable,z]
  rw [ex,K_zero] at e
  exact Bool.noConfusion (congrArg Pauli.neg e)

theorem deterministic_iff (G : Graph) (s m : Vec) (a : Bool) (hm : Supported G.V m) :
    Deterministic G s m a ↔
      ∃ x ∈ ker G s, m = outcomeMask (K G x) ∧ a = edges G G.V x := by
  rw [measurement_iff G s m a hm]
  constructor
  · intro h
    obtain ⟨hx,e⟩ := (check_bijection G s _).mp h
    refine ⟨_,hx,?_,?_⟩
    · rw [← e]
      funext i; cases u : s i <;> simp [observable,outcomeMask,plus,u]
    · have t := congrArg Pauli.neg e
      rw [K_form G ((mk G s _).mp hx).1] at t
      exact t
  · rintro ⟨x,hx,rfl,rfl⟩
    have u := ((mk G s _).mp hx).1
    have h := (measurable_iff G s x u).mpr hx
    have e : (K G x).neg = edges G G.V x := by rw [K_form G u]
    rw [← e,← (y_free G s _ h).2.1]
    exact h
end GraphStateRigidity
