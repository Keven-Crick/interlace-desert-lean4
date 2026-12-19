module
public import GraphStateRigidity.Parity
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert Classical
set_option maxHeartbeats 1200000

def diff (f : Vec → Bool) (s : Vec) (i : Nat) : Bool := f s ^^ f (unitV i ⊕ᵥ s)

variable {G : Graph} {s x y : Vec} {i j : Nat}
theorem dot_same {D : Ids} (x : Vec) {a b : Vec} (h : ∀ i ∈ D, a i = b i) :
    dot D x a = dot D x b := by rw [dc,onD h,dc]

/-- In characteristic two the off-diagonal summands cancel in symmetric forms. -/
theorem diagonal_sum (D : Ids) (u : Vec) (F : Nat → Vec)
    (hs : ∀ i ∈ D, ∀ j ∈ D, F i j = F j i) :
    dot D u (fun i => dot D u (F i)) = dot D u (fun i => F i i) := by
  induction D with
  | nil => rfl
  | cons i D ih =>
    have h (j : Nat) (hj : j ∈ D) := hs j (by simp [hj]) i (by simp)
    specialize ih (fun j hj k hk => hs j (by simp [hj]) k (by simp [hk]))
    change ((u i && ((u i && F i i) ^^ dot D u (F i))) ^^ dot D u (fun j => dot (i::D) u (F j))) =
      ((u i && F i i) ^^ dot D u (fun j => F j j))
    have e : (fun j => dot (i::D) u (F j)) =
        (fun j => u i && F j i) ⊕ᵥ (fun j => dot D u (F j)) := rfl
    rw [e,dp',ih,dot_same u (a:=fun j => u i && F j i) (b:=fun j => u i && F i j)
      (fun j hj => by rw [h j hj])]
    cases u i <;> simp [show (fun _ : Nat => false) = z from rfl,Bool.xor_left_comm]
    <;> rw [dz (y:=z) (by intro j _; simp [z])] <;> simp

theorem cl_symm (G : Graph) (s : Vec) (hx : Supported G.V x) (hy : Supported G.V y) :
    dot G.V (closedRow G s x) (G.A y) = dot G.V (closedRow G s y) (G.A x) := by
  have aux (D : Ids) : dot D (fun i => s i && G.A x i) (G.A y) =
      dot D (fun i => s i && G.A y i) (G.A x) := by
    induction D with
    | nil => rfl
    | cons i D ih => rw [dot,dot,ih]; simp [Bool.and_assoc,Bool.and_comm,Bool.and_left_comm]
  change dot G.V (x ⊕ᵥ (fun i => s i && G.A x i)) (G.A y) =
    dot G.V (y ⊕ᵥ (fun i => s i && G.A y i)) (G.A x)
  rw [dp,dp,symmA G hx hy,aux]

theorem rad_orth (r : Radical G G.V y) (hx : Supported G.V x) :
    dot G.V y (G.A x) = false := by
  rw [symmA G r.1 hx]
  exact dz fun i hi => by simp [r.2 i hi]

theorem changed (G : Graph) (s x : Vec) (i : Nat) :
    closedRow G (unitV i ⊕ᵥ s) x =
    if G.A x i then unitV i ⊕ᵥ closedRow G s x else closedRow G s x := by
  funext j
  by_cases h : i=j
  · subst j; cases e : G.A x i <;> simp [closedRow,plus,unitV,e]
  cases e : G.A x i <;> simp [closedRow,plus,unitV,beq_eq_false_iff_ne.mpr h]
theorem changed_ker (G : Graph) (s x : Vec) (i : Nat) :
    closedRow G (unitV i ⊕ᵥ s) x = z ↔
    closedRow G s x = (if G.A x i then unitV i else z) := by
  rw [changed]; cases G.A x i <;> simp
  exact ⟨fun h => injp _ (h.trans (xx _).symm),by intro h; rw [h,xx]⟩

theorem regular_diff (h : ClosedNS G s) (_hi : i ∈ G.V) (hx : Supported G.V x)
    (he : closedRow G s x = unitV i) : diff (fn G) s i = G.A x i := by
  have hn : x ≠ z := by
    intro hx; rw [hx,cl_zero] at he
    have := congrFun he i; simp [unitV,z] at this
  cases e : G.A x i
  · have good : ClosedNS G (unitV i ⊕ᵥ s) := by
      intro y hy b
      rw [changed_ker] at b
      cases p : G.A y i <;> rw [p] at b
      · exact h y hy b
      have eq := inj_zero (cl_add G s) h hy hx (b.trans he.symm)
      rw [eq,e] at p; contradiction
    simp [diff,fn,h,good]
  · have bad : ¬ ClosedNS G (unitV i ⊕ᵥ s) :=
      fun f => hn (f x hx ((changed_ker G s x i).mpr (by rw [he,e]; rfl)))
    simp [diff,fn,h,bad]

theorem lift_regular (h : ClosedNS G s) (hs : Supported G.V s) :
    ∃ v : Nat → Vec, ∀ i ∈ G.V, Supported G.V (v i) ∧ closedRow G s (v i) = unitV i := by
  have p (i : Nat) : ∃ x, i ∈ G.V → Supported G.V x ∧ closedRow G s x = unitV i := by
    by_cases hi : i ∈ G.V
    · obtain ⟨x,hx,e⟩ := finiteOnto G.nd (F:=closedRow G s) (fun _ => cl_supp G hs)
        (fun _ a _ b => inj_zero (cl_add G s) h a b) (su hi)
      exact ⟨x,fun _ => ⟨hx,e⟩⟩
    exact ⟨z,fun e => False.elim (hi e)⟩
  exact ⟨fun i => choose (p i),fun i => choose_spec (p i)⟩

/-- With a singular base and a regular neighbor, the first difference vector
    is exactly Au for any nonzero base kernel vector u. -/
theorem singular_diff (h : ¬ClosedNS G s) (good : ClosedNS G (unitV i ⊕ᵥ s))
    {u : Vec} (hu : Supported G.V u) (ne : u ≠ z) (e : closedRow G s u = z)
    (hj : j ∈ G.V) : diff (fn G) s j = G.A u j := by
  have nz (v : Vec) (hv : Supported G.V v) (ev : closedRow G s v = z)
      (a : G.A v i = false) : v=z :=
    good v hv ((changed_ker G s v i).mpr (by rw [ev,a]; rfl))
  have b : G.A u i = true := by
    cases h' : G.A u i
    · exact False.elim (ne (nz _ hu e h'))
    rfl
  cases a : G.A u j
  · have bad : ¬ClosedNS G (unitV j ⊕ᵥ s) :=
      fun t => ne (t u hu ((changed_ker G s u j).mpr (by rw [e,a]; rfl)))
    simp [diff,fn,h,bad]
  have ok : ClosedNS G (unitV j ⊕ᵥ s) := by
    intro v hv ev
    rw [changed_ker] at ev
    have q := cl_symm G s hv hu
    rw [e,dz (x:=z) (by intro k _; simp [z])] at q
    cases m : G.A v j <;> simp [m] at ev
    · cases p : G.A v i
      · exact nz _ hv ev p
      have r := nz (v ⊕ᵥ u) (hv.add hu) (by rw [cl_add,e,ev,xx])
        (by simp [G.linear,plus,p,b])
      have eq : v=u := injp v (by rw [r,xx])
      rw [eq,a] at m; contradiction
    rw [ev,du G.nd hj,a] at q
    contradiction
  simp [diff,fn,h,ok]

/-- The mod-two gradient of closed nonsingularity annihilates the open radical. -/
theorem annihilator (G : Graph) (s y : Vec) (hs : Supported G.V s) (r : Radical G G.V y) :
    dot G.V y (diff (fn G) s) = false := by
  by_cases h : ClosedNS G s
  · obtain ⟨v,hv⟩ := lift_regular h hs
    let F := fun i => G.A (v i)
    have sym (i : Nat) (hi : i ∈ G.V) (j : Nat) (hj : j ∈ G.V) : F i j = F j i := by
      have p := cl_symm G s (hv j hj).1 (hv i hi).1
      rw [(hv j hj).2,(hv i hi).2,du G.nd hj,du G.nd hi] at p
      exact p
    rw [dot_same y (b:=fun i => F i i) (fun i hi => regular_diff h hi (hv i hi).1 (hv i hi).2),
        ← diagonal_sum _ _ F sym]
    exact dz fun i hi => by simp [F,rad_orth r (hv i hi).1]
  by_cases p : ∃ i ∈ G.V, ClosedNS G (unitV i ⊕ᵥ s)
  · obtain ⟨_,_,hi⟩ := p
    obtain ⟨u,hu,ne,e⟩ := closed_neg h
    rw [dot_same y (b:=G.A u) (fun _ hj => singular_diff h hi hu ne e hj),rad_orth r hu]
  exact dz fun i hi => by
    have bad : ¬ClosedNS G (unitV i ⊕ᵥ s) := fun t => p ⟨i,hi,t⟩
    simp [diff,fn,h,bad]
end GraphStateRigidity
