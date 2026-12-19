module
public import InterlaceDesert.Basic
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 800000
variable {l : Ids} {x y : Vec} {i : Nat}
structure Sub (L : List Vec) : Prop where
  nd : L.Nodup
  zero : z ∈ L
  add : ∀ {x y}, x ∈ L → y ∈ L → x ⊕ᵥ y ∈ L
variable {L : List Vec}
theorem subC (d : l.Nodup) : Sub (cube l) :=
  ⟨ndC d,(memC d).mpr (sz _),fun hx hy => (memC d).mpr (((memC d).mp hx).add ((memC d).mp hy))⟩
theorem Sub.trans (a : Sub L) (hx : x ∈ L) : (L.map (plus x)).Perm L := by
  apply neqperm (ndmap a.nd (fun _ _ _ _ => injp _)) a.nd
  intro y
  rw [List.mem_map]
  exact ⟨by rintro ⟨b,h,rfl⟩; exact a.add hx h,fun h => ⟨_,a.add hx h,cancel _ _⟩⟩
def sg (b : Bool) : Int := if b then -1 else 1
theorem sgx (a b : Bool) : sg (a ^^ b) = sg a * sg b := by cases a <;> cases b <;> decide
theorem sgval (a : Bool) : sg a = 1 ∨ sg a = -1 := by cases a <;> decide
theorem balance (a : Sub L) {f : Vec → Bool} (lin : ∀ x y, f (x ⊕ᵥ y) = (f x ^^ f y))
    (h : ∃ x ∈ L, f x = true) : total L (fun x => sg (f x)) = 0 := by
  obtain ⟨x,hx,h⟩ := h
  have e := tp (a.trans hx) (fun y => sg (f y))
  rw [tm] at e
  simp only [lin,h,sgx,tscale,show sg true = -1 from rfl] at e
  omega
theorem half (a : Sub L) {f : Vec → Bool} (lin : ∀ x y, f (x ⊕ᵥ y) = (f x ^^ f y))
    (h : ∃ x ∈ L, f x = true) : 2 * (L.filter (fun x => !(f x))).length = L.length := by
  have e := tconst (L.filter (fun x => !(f x))) 1
  have t := te (l:=L) (f:=fun x => 2 * (if !(f x) then (1:Int) else 0)) (g:=fun x => 1 + sg (f x))
    (fun x _ => by cases f x <;> decide)
  rw [tscale,← tf L (fun x => !(f x)) (fun _ => 1),e,tadd,tconst,balance a lin h] at t
  omega
theorem powSub {L : List Vec} (a : Sub L) : L.length = 2^L.length.log2 := by
  suffices ∃ m, L.length = 2^m by obtain ⟨m,h⟩ := this; rw [h,Nat.log2_two_pow]
  by_cases h : ∃ i, ∃ x ∈ L, x i = true
  · obtain ⟨i,h⟩ := h
    have e := half a (f:=fun x => x i) (fun _ _ => rfl) h
    have b : Sub (L.filter (fun x => !(x i))) := by
      refine ⟨ndf a.nd _,by simp [a.zero,z],?_⟩
      intro x y hx hy
      simp at hx hy
      simp [plus,hx.2,hy.2,a.add hx.1 hy.1]
    have pos : L.length > 0 := List.length_pos_of_mem a.zero
    have recu := powSub b
    exact ⟨(L.filter (fun x => !(x i))).length.log2 + 1, by rw [Nat.pow_succ,← recu,Nat.mul_comm,e]⟩
  have e : L.Perm [z] := by
    apply neqperm a.nd (by simp)
    intro x
    rw [List.mem_singleton]
    refine ⟨fun hx => funext fun i => ?_,by rintro rfl; exact a.zero⟩
    exact Bool.eq_false_iff.mpr (fun b => h ⟨i,x,hx,b⟩)
  exact ⟨0,e.length_eq⟩
termination_by L.length
decreasing_by omega
theorem dc (l : Ids) (x y : Vec) : dot l x y = dot l y x := by
  induction l <;> simp [dot, *,Bool.and_comm]
theorem dp (l : Ids) (x y w : Vec) :
    dot l (x ⊕ᵥ y) w = (dot l x w ^^ dot l y w) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dot,plus,ih]
    cases x i <;> cases y i <;> cases w i <;> simp
theorem dp' (l : Ids) (x y w : Vec) :
    dot l w (x ⊕ᵥ y) = (dot l w x ^^ dot l w y) := by
  rw [dc,dp,dc l x,dc l y]
theorem dz {l : Ids} {x y : Vec} (h : ∀ i ∈ l, (x i && y i) = false) : dot l x y = false := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [dot,h i (by simp),ih (fun j hj => h j (by simp [hj]))]
theorem du (d : l.Nodup) (hi : i ∈ l) (x : Vec) : dot l (unitV i) x = x i := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    obtain ⟨e,d⟩ := List.nodup_cons.mp d
    rcases List.mem_cons.mp hi with rfl|h
    · rw [dot,dz (x:=unitV i) (y:=x) (l:=l) (by
        intro k hk; simp [unitV,show i ≠ k by rintro rfl; contradiction])]
      simp [unitV]
    have ne : i ≠ j := by rintro rfl; contradiction
    rw [dot,ih d h]; simp [unitV,beq_eq_false_iff_ne.mpr ne]
theorem fourier (d : l.Nodup) (x : Vec) :
    total (cube l) (fun y => sg (dot l y x)) =
    if l.all (fun i => !(x i)) then ((cube l).length : Int) else 0 := by
  split
  next h =>
    simp at h
    rw [te (g:=fun _ => 1) (fun y _ => by rw [dz (by intro i hi; simp [h i hi])]; rfl),tconst,Int.mul_one]
  next h =>
    simp at h
    obtain ⟨i,hi,e⟩ := h
    exact balance (subC d) (fun _ _ => dp _ _ _ _) ⟨unitV i,(memC d).mpr (su hi),by rw [du d hi,e]⟩
variable (G : Graph)
@[simp] theorem az : G.A z = z := by simpa using G.linear z z
theorem symmA (hx : Supported G.V x) (hy : Supported G.V y) :
    dot G.V x (G.A y) = dot G.V y (G.A x) := by
  have h := G.alt _ (hx.add hy)
  simp only [G.linear,dp,dp',G.alt x hx,G.alt y hy] at h
  symm; simpa using h
theorem elin (s x y : Vec) : err G s (x ⊕ᵥ y) = err G s x ⊕ᵥ err G s y := by
  funext i; cases h : s i <;> simp [err,h,G.linear,plus]
theorem plin (s x y : Vec) : phi G s (x ⊕ᵥ y) = phi G s x ⊕ᵥ phi G s y := by
  funext i; cases h : s i <;> simp [phi,h,G.linear,plus]
@[simp] theorem ez (s : Vec) : err G s z = z := by funext i; simp [err]
@[simp] theorem pz (s : Vec) : phi G s z = z := by funext i; simp [phi]
theorem mk (s x : Vec) : x ∈ ker G s ↔ Supported G.V x ∧ ∀ i ∈ G.V, err G s x i = false := by
  simp [ker,memC G.nd]
theorem sk (s : Vec) : Sub (ker G s) := by
  refine ⟨ndf (ndC G.nd) _,(mk G s z).mpr ⟨sz _,by simp [z,err]⟩,?_⟩
  intro x y hx hy
  obtain ⟨a,b⟩ := (mk G s x).mp hx
  obtain ⟨c,d⟩ := (mk G s y).mp hy
  exact (mk G s _).mpr ⟨a.add c,fun i hi => by rw [elin]; simp [plus,b i hi,d i hi]⟩
theorem ksize (s : Vec) : (ker G s).length = 2^nul G s := powSub (sk G s)
theorem palt (s : Vec) (hx : Supported G.V x) : dot G.V (phi G s x) (err G s x) = false := by
  rw [← G.alt x hx]
  generalize G.V = l
  induction l with
  | nil => rfl
  | cons i l ih => simp only [dot,ih]; cases h : s i <;> simp [phi,err,h,Bool.and_comm]
theorem psym (s : Vec) (hx : Supported G.V x) (hy : Supported G.V y) :
    dot G.V (phi G s x) (err G s y) = dot G.V (phi G s y) (err G s x) := by
  have e := palt G s (hx.add hy)
  simp only [plin,elin,dp,dp',palt G s hx,palt G s hy] at e
  symm; simpa using e
end InterlaceDesert
