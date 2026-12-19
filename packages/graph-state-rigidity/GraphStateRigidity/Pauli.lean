module
public import GraphStateRigidity.Model
public import InterlaceDesert.Solution
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert
set_option maxHeartbeats 1000000
variable {G : Graph} {D : Ids} {i : Nat} {x y : Vec}

theorem extP {p q : Pauli} (a : p.lo = q.lo) (b : p.neg = q.neg)
    (c : p.x = q.x) (d : p.zz = q.zz) : p = q := by
  cases p; cases q; simp_all

theorem mul_assoc (G : Graph) (p q r : Pauli) :
    mul G (mul G p q) r = mul G p (mul G q r) := by
  apply extP <;> simp only [mul,assoc,dp,dp',Bool.xor_assoc]
  cases p.lo <;> cases q.lo <;> cases r.lo <;>
    simp [Bool.xor_comm,Bool.xor_left_comm]

theorem mul_left (G : Graph) (p : Pauli) : mul G ident p = p := by
  apply extP <;> simp [mul,ident,dz (x:=z) (l:=G.V) (y:=p.x) (by intro i _; simp [z])]
theorem mul_right (G : Graph) (p : Pauli) : mul G p ident = p := by
  apply extP <;> simp [mul,ident,dz (x:=p.zz) (l:=G.V) (y:=z) (by intro i _; simp [z])]
theorem pauli_group (G : Graph) (p q : Pauli) (hp : validP G p) (hq : validP G q) :
    validP G ident ∧ validP G (mul G p q) ∧ validP G (inv G p) ∧
    mul G ident p = p ∧ mul G p ident = p ∧ mul G (inv G p) p = ident ∧
    mul G p (inv G p) = ident := by
  refine ⟨⟨sz _,sz _⟩,⟨hp.1.add hq.1,hp.2.add hq.2⟩,hp,mul_left G p,mul_right G p,?_,?_⟩ <;>
    apply extP <;> simp [mul,inv,ident,Bool.xor_left_comm,Bool.xor_comm]

theorem commutation (G : Graph) (p q : Pauli) :
    mul G p q = mul G q p ↔ symp G p q = false := by
  have e : symp G p q = false ↔ dot G.V p.zz q.x = dot G.V q.zz p.x := by
    rw [symp,dc G.V p.x]; grind
  rw [e]
  constructor
  · intro h
    have b := congrArg Pauli.neg h
    simp only [mul,Bool.and_comm q.lo p.lo,Bool.xor_comm q.neg p.neg] at b
    grind
  · intro h; apply extP <;> simp [mul,h,comm,Bool.and_comm,Bool.xor_comm]

theorem clipEq (h : Supported D x) : clip D x = x := by
  funext i; by_cases b : i ∈ D
  · simp [clip,b]
  simp [clip,b,h i b]
theorem clipAdd (D : Ids) (x y : Vec) : clip D (x ⊕ᵥ y) = clip D x ⊕ᵥ clip D y := by
  funext i; by_cases h : i ∈ D <;> simp [clip,plus,h]
theorem clipZ (D : Ids) : clip D z = z := clipEq (sz D)
theorem clipDot (D : Ids) (x y : Vec) : dot D (clip D x) y = dot D x y :=
  onD (fun _ h => by simp [clip,h]) _
theorem gen_commute (hi : i ∈ G.V) {j : Nat} (hj : j ∈ G.V) :
    mul G (gen G i) (gen G j) = mul G (gen G j) (gen G i) := by
  rw [commutation]
  change (dot G.V (unitV i) (clip G.V (G.A (unitV j))) ^^
    dot G.V (clip G.V (G.A (unitV i))) (unitV j)) = false
  rw [dc G.V (unitV i),clipDot,clipDot,dc G.V (G.A (unitV j)),dc G.V (G.A (unitV i)),
    symmA G (su hi) (su hj),Bool.xor_self]
theorem gen_square (hi : i ∈ G.V) : mul G (gen G i) (gen G i) = ident := by
  apply extP <;> simp [mul,gen,ident,clipDot,dc G.V (G.A (unitV i)),G.alt _ (su hi)]

private theorem clip_cons (h : i ∉ D) (x : Vec) :
    clip (i::D) x = (if x i then unitV i else z) ⊕ᵥ clip D x := by
  funext j
  by_cases e : i=j
  · subst j; cases v : x i <;> simp [clip,unitV,z,v,plus,h]
  cases v : x i <;> simp [clip,plus,unitV,z,Ne.symm e,beq_eq_false_iff_ne.mpr e]

theorem word_form (G : Graph) (x : Vec) (D : Ids) (a : Valid G D) :
    word G D x = ⟨false,edges G D x,clip D x,clip G.V (G.A (clip D x))⟩ := by
  induction D with
  | nil =>
    have e : clip [] x = z := by funext i; simp [clip,z]
    simp [word,ident,edges,e,clipZ]
  | cons i D ih =>
    obtain ⟨h,d⟩ := List.nodup_cons.mp a.nd
    have sub : D ⊆ G.V := fun _ h => a.sub (by simp [h])
    specialize ih ⟨d,sub⟩
    have t : dot G.V (clip G.V (G.A (unitV i))) (clip D x) = dot D (G.A (unitV i)) x := by
      rw [clipDot,trim d G.V G.nd sub _ _ (by intro j _ hj; simp [clip,hj]),dc,clipDot,dc]
    change (if x i then mul G (gen G i) (word G D x) else word G D x) = _
    rw [ih,clip_cons h,edges]
    cases e : x i <;> simp [mul,gen,t,G.linear,clipAdd,Bool.xor_comm]

theorem K_form (G : Graph) (hx : Supported G.V x) :
    K G x = ⟨false,edges G G.V x,x,clip G.V (G.A x)⟩ := by
  rw [K,word_form G x _ (whole G),clipEq hx]
theorem K_zero (G : Graph) : K G z = ident := by
  unfold K; generalize G.V = l
  induction l with
  | nil => rfl
  | cons i l ih => unfold word at *; simp [z] at *; exact ih

theorem word_comm (G : Graph) (hi : i ∈ G.V) (x : Vec) (D : Ids) (a : D ⊆ G.V) :
    mul G (word G D x) (gen G i) = mul G (gen G i) (word G D x) := by
  induction D with
  | nil => change mul G ident _ = mul G _ ident; rw [mul_left,mul_right]
  | cons j D ih =>
    specialize ih (fun _ h => a (by simp [h]))
    have e : word G (j::D) x = if x j then mul G (gen G j) (word G D x) else word G D x := rfl
    rw [e]; split
    · rw [mul_assoc,ih,← mul_assoc,gen_commute (a (by simp : j ∈ j::D)) hi,mul_assoc]
    exact ih

theorem word_add (G : Graph) (x y : Vec) (D : Ids) (a : D ⊆ G.V) :
    word G D (x ⊕ᵥ y) = mul G (word G D x) (word G D y) := by
  induction D with
  | nil => exact (mul_left G ident).symm
  | cons j D ih =>
    have sub : D ⊆ G.V := fun _ h => a (by simp [h])
    have hj : j ∈ G.V := a (by simp)
    have e (x : Vec) : word G (j::D) x = if x j then mul G (gen G j) (word G D x) else word G D x := rfl
    rw [e,e,e,ih sub]
    have u := word_comm G hj x D sub
    cases h : x j <;> cases k : y j <;> simp [plus,h,k,mul_assoc]
    · rw [← mul_assoc G (word G D x),u,mul_assoc]
    · rw [← mul_assoc G (word G D x),u,mul_assoc,← mul_assoc,gen_square hj,mul_left]

theorem K_add (G : Graph) (x y : Vec) : K G (x ⊕ᵥ y) = mul G (K G x) (K G y) :=
  word_add G x y G.V (fun _ h => h)

theorem K_generator (G : Graph) (hi : i ∈ G.V) : K G (unitV i) = gen G i := by
  have e (l : Ids) (h : i ∉ l) : word G l (unitV i) = ident := by
    induction l with
    | nil => rfl
    | cons j l ih =>
      simp at h
      change (if unitV i j then mul G (gen G j) (word G l (unitV i)) else word G l (unitV i)) = _
      rw [ite_eq_right (by simpa [unitV] using h.1)]
      exact ih h.2
  suffices ∀ l : Ids, l.Nodup → i ∈ l → word G l (unitV i) = gen G i from this G.V G.nd hi
  intro l d h
  induction l with
  | nil => simp at h
  | cons j l ih =>
    obtain ⟨n,d⟩ := List.nodup_cons.mp d
    change (if unitV i j then mul G (gen G j) (word G l (unitV i)) else word G l (unitV i)) = _
    by_cases b : i=j
    · subst j; rw [ite_eq_left (by simp [unitV]), e l n,mul_right]
    simp [unitV,beq_eq_false_iff_ne.mpr b]
    exact ih d (by simpa [b] using h)
end GraphStateRigidity
