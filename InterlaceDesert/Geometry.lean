module
public import InterlaceDesert.Colors
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1500000
variable {D : Ids} (G : Graph) (s : Vec)
theorem tailEnergy (a : Valid G D) (b : Sep G s D) {x : Vec} (h : x ∈ ker G s) (ne : x ≠ z)
    (k : nul G s = 3) :
    score G s D x * score G s D x ≤ (1 + D.length : Int)*8 - (1+D.length)*(1+D.length) := by
  classical
  let f := fun y => score G s D y * score G s D y
  have e := energy G s a b
  rw [tp (List.perm_cons_erase (sk G s).zero),tc,score0,ksize,k] at e
  have t := oneTerm ((sk G s).nd.erase z) ((List.mem_erase_of_ne ne).mpr h) f (fun _ _ => sq _)
  unfold f at t
  omega
theorem noOnes (a : Valid G D) (b : Sep G s D) (k : nul G s = 3)
    (d : D.length = 6 ∨ D.length = 7) {x : Vec} (hx : x ∈ ker G s) :
    ¬∀ i ∈ D, phi G s x i = true := by
  intro h
  have t : score G s D x = 1 - D.length := by
    unfold score traceV
    rw [te (g:=fun _ => -1) (fun i hi => by rw [h i hi]; rfl),tconst]; omega
  have ne : x ≠ z := by rintro rfl; rw [score0] at t; omega
  have r := tailEnergy G s a b hx ne k
  rw [t] at r
  rcases d with d|d <;> rw [d] at r <;> revert r <;> decide
theorem trace7 (a : Valid G D) (b : Sep G s D) (k : nul G s = 3) (d : D.length = 7)
    {x : Vec} (hx : x ∈ ker G s) (ne : x ≠ z) : traceV D (phi G s x) = -1 := by
  have r := tailEnergy G s a b hx ne k
  rw [d] at r
  have t := sq (score G s D x)
  have e : score G s D x * score G s D x = 0 := by omega
  unfold score at e
  rcases Int.mul_eq_zero.mp e with h|h <;> omega
theorem traceDot (D : Ids) (x y : Vec) :
    (D.length - traceV D x - traceV D y + traceV D (x ⊕ᵥ y) : Int)%8 =
      if dot D x y then 4 else 0 := by
  induction D with
  | nil => rfl
  | cons i D ih =>
    unfold traceV at *
    rw [List.length_cons,Int.natCast_add,tc,tc,tc,dot]
    simp only [plus] at *
    cases e : dot D x y <;> rw [e] at ih <;> cases x i <;> cases y i <;> simp [sg] at * <;> omega
theorem self7 (a : Valid G D) (b : Sep G s D) (k : nul G s = 3) (d : D.length = 7)
    {x y : Vec} (hx : x ∈ ker G s) (hy : y ∈ ker G s) :
    dot D (phi G s x) (phi G s y) = false := by
  have w (u : Vec) (hu : u ∈ ker G s) : traceV D (phi G s u) = -1 ∨ traceV D (phi G s u) = 7 := by
    by_cases e : u=z
    · subst u; right; simp [traceV,z,sg,tconst,d]
    exact .inl (trace7 G s a b k d hu e)
  have h := traceDot D (phi G s x) (phi G s y)
  rw [← plin,d] at h
  have u := w x hx
  have v := w y hy
  have t := w _ ((sk G s).add hx hy)
  split at h <;> first | omega | exact Bool.eq_false_iff.mpr (by assumption)
theorem onD {x y : Vec} (h : ∀ i ∈ D, x i = y i) (w : Vec) : dot D x w = dot D y w := by
  induction D with
  | nil => rfl
  | cons i D ih => rw [dot,dot,h i (by simp),ih (fun j hj => h j (by simp [hj]))]
theorem trim (d : D.Nodup) (l : Ids) (u : l.Nodup) (sub : D ⊆ l)
    (x y : Vec) (h : ∀ i ∈ l, i ∉ D → y i = false) : dot l x y = dot D x y := by
  have aux (l : Ids) (x y : Vec) : sg (dot l x y) =
      (if (total l (fun i => if x i && y i then 1 else 0))%2 = 0 then 1 else -1) := by
    induction l with
    | nil => rfl
    | cons i l ih =>
      rw [dot,sgx,ih,tc]
      cases (x i && y i) <;> simp [sg] <;> split <;> split <;> omega
  have p := neqperm (ndf u (fun i => decide (i ∈ D))) d (by
    intro i; simp; exact fun e => sub e)
  have q := tp p (fun i => if x i && y i then 1 else 0)
  rw [tf,te (g:=fun i => if x i && y i then 1 else 0) (by
    intro i hi; by_cases t : i ∈ D
    · simp [t]
    simp [t,h i hi t])] at q
  have t : sg (dot l x y) = sg (dot D x y) := by rw [aux,aux,q]
  revert t; cases dot l x y <;> cases dot D x y <;> decide
def HasZero (D : Ids) := ∃ y, Supported D y ∧ nul G (s ⊕ᵥ y) = 0
theorem detect (_a : Valid G D) (h : HasZero G s D) {x : Vec} (hx : Supported G.V x)
    (o : ∀ i ∈ G.V, i ∉ D → err G s x i = false)
    (t : ∀ i ∈ D, err G s x i = false ∧ phi G s x i = false) : x = z := by
  obtain ⟨y,hy,k⟩ := h
  have b : x ∈ ker G (s ⊕ᵥ y) := by
    refine (mk G _ _).mpr ⟨hx,fun i hi => ?_⟩
    rw [xorErr]
    by_cases e : i ∈ D
    · simp [(t i e).1,(t i e).2]
    rw [hy i e]; exact o i hi e
  have u := ksize G (s ⊕ᵥ y)
  rw [k] at u
  have p := (sk G (s ⊕ᵥ y)).zero
  cases e : ker G (s ⊕ᵥ y) with
  | nil => simp [e] at p
  | cons a l =>
    rw [e] at u p b
    have f : l = [] := by simpa using u
    simp [f] at p b
    exact b.trans p.symm
theorem injK (a : Valid G D) (h : HasZero G s D) {x y : Vec} (hx : x ∈ ker G s)
    (hy : y ∈ ker G s) (t : ∀ i ∈ D, phi G s x i = phi G s y i) : x = y := by
  obtain ⟨p,q⟩ := (mk G s _).mp ((sk G s).add hx hy)
  have u := detect G s a h p (fun i hi _ => q i hi) (fun i hi =>
    ⟨q i (a.sub hi),by rw [plin]; simp [plus,t i hi]⟩)
  exact injp x (u.trans (xx _).symm) |>.symm
theorem rr {x : Vec} (hx : x ∈ slice G s D false) :
    (∀ i ∈ G.V, i ∉ D → err G s x i = false) ∧ (∀ i ∈ D, i ∈ G.V → err G s x i = phi G s x i) := by
  have t := ((ms G s _ _).mp hx).2
  exact ⟨fun i hi e => by simpa [e] using t i hi,fun i hi e => by simpa [hi] using t i e⟩
theorem injR (a : Valid G D) (h : HasZero G s D) {x y : Vec} (hx : x ∈ slice G s D false)
    (hy : y ∈ slice G s D false) (t : ∀ i ∈ D, err G s x i = err G s y i) : x = y := by
  have p := (subR G s D).add hx hy
  obtain ⟨u,v⟩ := rr G s p
  have w := detect G s a h ((ms G s _ _).mp p).1 u (fun i hi => by
    rw [← v i hi (a.sub hi),elin]; simp [plus,t i hi])
  exact (injp x (w.trans (xx _).symm)).symm
def Good (D : Ids) (y : Vec) := (∀ x ∈ ker G s, dot D y (phi G s x) = false) ∧ dot D y y = false
theorem goodR (a : Valid G D) {x : Vec} (hx : x ∈ slice G s D false) :
    Good G s D (restricted D (err G s x)) := by
  obtain ⟨u,v⟩ := rr G s hx
  have b := ((ms G s _ _).mp hx).1
  have e (i : Nat) (hi : i ∈ D) : restricted D (err G s x) i = err G s x i := by simp [restricted,hi]
  constructor
  · intro y hy
    rw [onD e,dc,← trim a.nd G.V G.nd a.sub _ _ u,orth G s hy b]
  rw [onD e,dc,onD (y:=phi G s x) (fun i hi => (e i hi).trans (v i hi (a.sub hi))),
    ← trim a.nd G.V G.nd a.sub _ _ u,palt G s b]
end InterlaceDesert
