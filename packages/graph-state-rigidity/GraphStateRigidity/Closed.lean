module
public import GraphStateRigidity.Derivative
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert Classical
set_option maxHeartbeats 1200000
variable {D L : Ids} {i j : Nat} {f : Vec → Bool}

theorem congr4 {T : Type} {l : List T} {a b : T → Int}
    (h : ∀ x ∈ l, a x % 4 = b x % 4) : total l a % 4 = total l b % 4 := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [tc,tc]
    have p := h i (by simp)
    have q := ih fun j hj => h j (by simp [hj])
    omega

def inner (D : Ids) (f g : Vec → Bool) : Int :=
  total (cube D) fun s => bit (f s) * bit (g s)
def shift (f : Vec → Bool) (i : Nat) (s : Vec) := f (unitV i ⊕ᵥ s)
def deriv (f : Vec → Bool) (i : Nat) (s : Vec) := diff f s i
theorem unit_ne (i : Nat) : unitV i ≠ z := by
  intro h; have := congrFun h i; simp [unitV,z] at this

theorem pair_shift (d : D.Nodup) (hi : i ∈ D) (f : Vec → Bool) :
    inner D f (shift f i) % 2 = 0 := by
  apply evenPair d (su hi) (unit_ne i)
  intro x _
  simp [shift,Int.mul_comm]

theorem two_shift (d : D.Nodup) (hi : i ∈ D) (hj : j ∈ D) (f : Vec → Bool)
    (w : wt D f % 2 = 0) : inner D (shift f i) (shift f j) % 2 = 0 := by
  by_cases e : i=j
  · subst j
    have h := tp ((subC d).trans ((memC d).mpr (su hi))) (fun x => bit (f x))
    rw [tm] at h
    unfold inner shift
    rw [te (g:=fun x => bit (f (unitV i ⊕ᵥ x))) (by
      intro x _; cases f (unitV i ⊕ᵥ x) <;> decide),h]
    exact w
  have ne : unitV i ⊕ᵥ unitV j ≠ z := by
    intro h; have := congrFun h j
    simp [plus,unitV,beq_eq_false_iff_ne.mpr e,z] at this
  apply evenPair d ((su hi).add (su hj)) ne
  intro x _
  unfold shift
  rw [assoc,cancel,← assoc,comm (unitV j) (unitV i),assoc,cancel,Int.mul_comm]

theorem deriv_even (d : D.Nodup) (hi : i ∈ D) (hj : j ∈ D) (w : wt D f % 2 = 0) :
    inner D (deriv f i) (deriv f j) % 2 = 0 := by
  have h := congr2 (L:=cube D) (f:=fun x => bit (deriv f i x)*bit (deriv f j x))
    (g:=fun x => bit (f x) + bit (f x)*bit (shift f i x) + bit (f x)*bit (shift f j x)
      + bit (shift f i x)*bit (shift f j x)) (by
      intro x _
      change (bit (f x ^^ shift f i x) * bit (f x ^^ shift f j x)) % 2 = _
      cases f x <;> cases shift f i x <;> cases shift f j x <;> decide)
  rw [tadd,tadd,tadd] at h
  have a := pair_shift d hi f
  have b := pair_shift d hj f
  have c := two_shift d hi hj f w
  unfold inner at a b c ⊢
  unfold wt at w
  omega

def combo (f : Vec → Bool) (y : Vec) (L : Ids) (s : Vec) := dot L y (diff f s)
theorem combo_even (d : D.Nodup) (sub : L ⊆ D) (hi : i ∈ D) (w : wt D f % 2 = 0)
    (y : Vec) : inner D (combo f y L) (deriv f i) % 2 = 0 := by
  induction L with
  | nil => simp [inner,combo,dot,bit,tconst]
  | cons j L ih =>
    specialize ih (fun _ h => sub (by simp [h]))
    have hj := sub (List.mem_cons_self ..)
    cases e : y j
    · simpa [combo,dot,e,inner] using ih
    have h := congr2 (L:=cube D) (f:=fun x => bit (combo f y (j::L) x)*bit (deriv f i x))
      (g:=fun x => bit (deriv f j x)*bit (deriv f i x) + bit (combo f y L x)*bit (deriv f i x))
      (by
        intro x _
        have a : combo f y (j::L) x = (deriv f j x ^^ combo f y L x) := by simp [combo,dot,e,deriv]
        rw [a]; cases deriv f j x <;> cases combo f y L x <;> cases deriv f i x <;> decide)
    rw [tadd] at h
    have b := deriv_even d hj hi w
    unfold inner at b ih ⊢
    omega

/-- Adding any sum of first differences preserves the weight modulo four
    when the starting truth table has even weight. -/
theorem wt_combo (d : D.Nodup) (sub : L ⊆ D) (w : wt D f % 2 = 0)
    (y : Vec) : wt D (fun x => f x ^^ combo f y L x) % 4 = wt D f % 4 := by
  induction L with
  | nil => simp [combo,dot]
  | cons j L ih =>
    have l : L ⊆ D := fun _ h => sub (by simp [h])
    specialize ih l
    have hj := sub (List.mem_cons_self ..)
    cases e : y j
    · simpa [combo,dot,e] using ih
    have ev := combo_even d l hj w y
    have p := tp ((subC d).trans ((memC d).mpr (su hj))) (fun x => bit (f x))
    rw [tm] at p
    have h := congr4 (l:=cube D)
      (a:=fun x => bit (f x ^^ combo f y (j::L) x))
      (b:=fun x => bit (f x ^^ combo f y L x) + bit (f (unitV j ⊕ᵥ x)) - bit (f x) +
        2 * (bit (combo f y L x) * bit (deriv f j x))) (by
        intro x _
        have a : combo f y (j::L) x = (deriv f j x ^^ combo f y L x) := by simp [combo,dot,e,deriv]
        rw [a]
        unfold deriv diff
        cases f x <;> cases f (unitV j ⊕ᵥ x) <;> cases combo f y L x <;> decide)
    rw [tadd,tsub,tadd,p,tscale] at h
    unfold inner at ev
    unfold wt at ih ⊢
    simp only [Int.add_sub_cancel] at h
    rw [h,Int.add_emod,ih]
    have t : (2 * total (cube D) (fun x => bit (combo f y L x)*bit (deriv f j x))) % 4 = 0 := by omega
    rw [t,Int.add_zero,Int.emod_emod]

theorem closed_odd (G : Graph) (h : n G % 2 = 1) : ns G % 2 = 0 := by
  rw [ns_eq,parity_face (whole G)]
  exact odd_rad (whole G) h

theorem closed_even (G : Graph) (h : n G % 2 = 0) : ns G % 4 ≠ 2 := by
  rw [ns_eq]
  intro bad
  obtain ⟨y,hy,ne⟩ := (parity_face (whole G)).mp (by omega)
  obtain ⟨i,hi,hs⟩ := cutVec hy.1 ne
  have yi : y i = true := by
    have e := hs i (G.nd.not_mem_erase (a:=i))
    simpa [unitV,plus] using e
  let D := G.V.erase i
  have a : Valid G D := cutV G (whole G) i
  have ev : wt D (fn G) % 2 = 0 := (parity_face a).mpr (odd_rad a (by
    unfold n at h
    have := List.length_pos_of_mem hi
    unfold D; rw [List.length_erase_of_mem hi]; omega))
  have eq (s : Vec) (hm : s ∈ cube D) :
      fn G (unitV i ⊕ᵥ s) = (fn G s ^^ combo (fn G) y D s) := by
    have b := annihilator G s y (((memC a.nd).mp hm).mono a.sub) hy
    have r : dot G.V y (diff (fn G) s) = dot (i::D) y (diff (fn G) s) := by
      have q := List.perm_cons_erase hi
      generalize diff (fn G) s = u
      change dot _ _ _ = dot (i::G.V.erase i) _ _
      generalize G.V = l at q ⊢
      suffices ∀ (l r : Ids), l.Perm r → dot l y u = dot r y u from this _ _ q
      intro l r p
      induction p with
      | nil => rfl
      | cons _ _ ih => rw [dot,dot,ih]
      | swap => simp [dot,Bool.xor_left_comm]
      | trans _ _ m n => exact m.trans n
    rw [r,dot,yi,Bool.true_and] at b
    change ((fn G s ^^ fn G (unitV i ⊕ᵥ s)) ^^ combo (fn G) y D s) = false at b
    grind
  have perm := List.perm_cons_erase hi
  have p := neqperm (ndC G.nd) (ndC (G.nd.perm perm)) (by
    intro x; rw [memC G.nd,memC (G.nd.perm perm)]
    exact ⟨fun h => h.mono perm.subset,fun h => h.mono perm.symm.subset⟩)
  have e : wt G.V (fn G) =
      wt D (fn G) + wt D (fun s => fn G s ^^ combo (fn G) y D s) := by
    unfold wt; rw [tp p,cube,ta,tm]
    exact congrArg (_ + ·) (te fun s hs => congrArg bit (eq s hs))
  have m := wt_combo a.nd (L:=D) (fun _ x => x) ev y
  omega
end GraphStateRigidity
