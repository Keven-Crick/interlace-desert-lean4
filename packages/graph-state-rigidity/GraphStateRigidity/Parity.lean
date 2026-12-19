module
public import GraphStateRigidity.Model
public import InterlaceDesert.Solution
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert Classical
set_option maxHeartbeats 1000000

def bit (b : Bool) : Int := if b then 1 else 0
def wt (D : Ids) (f : Vec → Bool) := total (cube D) fun s => bit (f s)
noncomputable def fn (G : Graph) (s : Vec) := decide (ClosedNS G s)
theorem ns_eq (G : Graph) : ns G = wt G.V (fn G) := by simp [ns,wt,bit,fn]

variable {D : Ids} {x y s : Vec} {G : Graph}
theorem congr2 {T : Type} {L : List T} {f g : T → Int}
    (h : ∀ i ∈ L, f i % 2 = g i % 2) : total L f % 2 = total L g % 2 := by
  induction L with
  | nil => rfl
  | cons i L ih =>
    rw [tc,tc]
    have p := h i (by simp)
    have q := ih fun j hj => h j (by simp [hj])
    omega

theorem evenPair (d : D.Nodup) (hy : Supported D y) (ne : y ≠ z)
    (f : Vec → Int) (inv : ∀ x ∈ cube D, f (y ⊕ᵥ x) = f x) :
    total (cube D) f % 2 = 0 := by
  have ex : ∃ i, y i = true := by
    apply Classical.byContradiction
    intro h
    exact ne (funext fun i => Bool.eq_false_iff.mpr fun e => h ⟨i,e⟩)
  obtain ⟨i,hi⟩ := ex
  let g := fun x : Vec => if x i then f x else 0
  have h := tp ((subC d).trans ((memC d).mpr hy)) g
  rw [tm] at h
  have e := te (l:=cube D) (f:=f) (g:=fun x => g (y ⊕ᵥ x) + g x) (by
    intro x hx; unfold g; rw [inv x hx]; cases p : x i <;> simp [plus,hi,p])
  rw [tadd,h] at e
  omega

theorem finiteOnto (d : D.Nodup) {F : Vec → Vec} (hs : ∀ x, Supported D x → Supported D (F x))
    (inj : ∀ x, Supported D x → ∀ y, Supported D y → F x = F y → x=y)
    (hy : Supported D y) : ∃ x, Supported D x ∧ F x = y := by
  have nd := ndmap (ndC d) (f:=F) (fun x hx y hy => inj x ((memC d).mp hx) y ((memC d).mp hy))
  have sub : (cube D).map F ⊆ cube D := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hv
    exact (memC d).mpr (hs x ((memC d).mp hx))
  by_cases h : y ∈ (cube D).map F
  · obtain ⟨x,hx,e⟩ := List.mem_map.mp h
    exact ⟨x,(memC d).mp hx,e⟩
  have b := (List.nodup_cons.mpr ⟨h,nd⟩).length_le_of_subset
    (l₂:=cube D) (by
      intro v hv
      rcases List.mem_cons.mp hv with rfl|hv
      · exact (memC d).mpr hy
      exact sub hv)
  simp at b; omega

theorem cl_add (G : Graph) (s x y : Vec) :
    closedRow G s (x ⊕ᵥ y) = closedRow G s x ⊕ᵥ closedRow G s y := by
  funext i
  simp only [closedRow,G.linear,plus]
  cases s i <;> simp [Bool.xor_left_comm]
theorem cl_supp (G : Graph) (hs : Supported D s) (hx : Supported D x) :
    Supported D (closedRow G s x) := by intro i hi; simp [closedRow,hs i hi,hx i hi]
theorem cl_zero (G : Graph) (s : Vec) : closedRow G s z = z := by
  funext i; simp [closedRow,z]
theorem inj_zero {F : Vec → Vec} (lin : ∀ x y, F (x ⊕ᵥ y) = F x ⊕ᵥ F y)
    (triv : ∀ v, Supported D v → F v = z → v = z) (hx : Supported D x) (hy : Supported D y)
    (he : F x = F y) : x=y := by
  have e := triv _ (hx.add hy) (by rw [lin,he,xx])
  exact injp x (by rw [xx,e])
theorem closed_neg (h : ¬ClosedNS G s) :
    ∃ x, Supported G.V x ∧ x ≠ z ∧ closedRow G s x = z := by
  apply Classical.byContradiction
  intro no
  exact h fun x hx he => Classical.byContradiction fun ne => no ⟨x,hx,ne,he⟩

/-- Parity of a kernel counts its nonsingularity. -/
theorem cl_par (a : Valid G D) (hs : Supported D s) :
    bit (fn G s) % 2 = total (cube D) (fun x => if closedRow G s x = z then 1 else 0) % 2 := by
  by_cases h : ClosedNS G s
  · rw [single (ndC a.nd) (subC a.nd).zero _ (by
      intro x hx ne
      exact ite_eq_right fun e => ne (h _ (((memC a.nd).mp hx).mono a.sub) e))]
    simp [fn,h,bit,cl_zero]
  obtain ⟨y,hy,ne,e⟩ := closed_neg h
  have sy : Supported D y := by
    intro i hi
    have p := congrFun e i
    simpa [closedRow,hs i hi,z] using p
  rw [evenPair a.nd sy ne _ (by intro x _; rw [cl_add,e,zz])]
  simp [bit,fn,h]

def allOne (G : Graph) (D : Ids) (x : Vec) : Prop := ∀ i ∈ D, G.A x i = true
theorem fiber_par (G : Graph) (d : D.Nodup) (hx : Supported D x) :
    total (cube D) (fun s => if closedRow G s x = z then 1 else 0) % 2 =
      (if allOne G D x then (1:Int) else 0) % 2 := by
  by_cases h : allOne G D x
  · have row (s : Vec) (hs : Supported D s) : closedRow G s x = x ⊕ᵥ s := by
      funext i
      by_cases hi : i ∈ D
      · simp [closedRow,h i hi,plus]
      simp [closedRow,hs i hi,plus]
    rw [single (ndC d) ((memC d).mpr hx) _ (by
      intro s hs ne
      rw [row s ((memC d).mp hs)]
      exact ite_eq_right (fun e => ne (injp x (by rw [e,xx]))))]
    simp [h,row x hx]
  have ex : ∃ i ∈ D, G.A x i = false := by
    apply Classical.byContradiction
    intro no; exact h fun i hi => (by cases e : G.A x i; exact False.elim (no ⟨i,hi,e⟩); rfl)
  obtain ⟨i,hi,b⟩ := ex
  rw [ite_eq_right h]
  apply evenPair d (su hi) (by intro e; have := congrFun e i; simp [unitV,z] at this)
  intro s _
  have e : closedRow G (unitV i ⊕ᵥ s) x = closedRow G s x := by
    funext j
    by_cases a : i=j
    · subst j; simp [closedRow,b]
    simp [closedRow,plus,unitV,beq_eq_false_iff_ne.mpr a]
  rw [e]

def Radical (G : Graph) (D : Ids) (x : Vec) : Prop :=
  Supported D x ∧ ∀ i ∈ D, G.A x i = false

theorem parity_face (a : Valid G D) :
    wt D (fn G) % 2 = 0 ↔ ∃ y, Radical G D y ∧ y ≠ z := by
  have p := congr2 (L:=cube D) (f:=fun s => bit (fn G s))
    (g:=fun s => total (cube D) (fun x => if closedRow G s x = z then 1 else 0))
    (fun s hs => cl_par a ((memC a.nd).mp hs))
  rw [swapS] at p
  have t := congr2 (L:=cube D) (f:=fun x => total (cube D)
    (fun s => if closedRow G s x = z then 1 else 0))
    (g:=fun x => if allOne G D x then 1 else 0)
    (fun x hx => fiber_par G a.nd ((memC a.nd).mp hx))
  rw [wt,p,t]
  constructor
  · intro zero
    apply Classical.byContradiction
    intro no
    let F := fun x => restricted D (G.A x)
    have lin (x y : Vec) : F (x ⊕ᵥ y) = F x ⊕ᵥ F y := by
      funext i; by_cases hi : i ∈ D <;> simp [F,restricted,G.linear,plus,hi]
    have inj (x : Vec) (hx : Supported D x) (y : Vec) (hy : Supported D y) :
        F x = F y → x = y :=
      inj_zero lin (fun u hu h => Classical.byContradiction fun ne =>
        no ⟨u,⟨hu,fun i hi => by simpa [F,restricted,hi,z] using congrFun h i⟩,ne⟩) hx hy
    have e (x : Vec) : F x = mask D ↔ allOne G D x := by
      refine ⟨fun he i hi => ?_,fun h => ?_⟩
      · simpa [F,restricted,diagMask a.nd,hi] using congrFun he i
      funext i
      by_cases hi : i ∈ D
      · simp [F,restricted,diagMask a.nd,hi,h i hi]
      simp [F,restricted,diagMask a.nd,hi]
    obtain ⟨x,hx,he⟩ := finiteOnto a.nd (F:=F) (fun _ _ => rs _ _) inj
      (y:=mask D) (by intro i hi; simp [diagMask a.nd,hi])
    rw [single (ndC a.nd) ((memC a.nd).mpr hx) _ (by
      intro y hy ne
      exact ite_eq_right fun ey => ne (inj y ((memC a.nd).mp hy) x hx (((e y).mpr ey).trans he.symm))),
      ite_eq_left ((e x).mp he)] at zero
    contradiction
  · rintro ⟨y,⟨hy,rad⟩,ne⟩
    apply evenPair a.nd hy ne
    intro x _
    have e : allOne G D (y ⊕ᵥ x) ↔ allOne G D x := by
      unfold allOne
      simp +contextual [G.linear,plus,rad]
    simp [e]

theorem odd_rad (a : Valid G D) (h : D.length % 2 = 1) :
    ∃ y, Radical G D y ∧ y ≠ z := by
  have ms : Supported D (mask D) := by intro i hi; simp [diagMask a.nd,hi]
  have p := signDot G z a (mask D) ms
  rw [zz,zeroN,diagonal a.nd,pm,pm,pm,h] at p
  have b : nul G (mask D) ≠ 0 := by intro e; rw [e] at p; contradiction
  apply Classical.byContradiction
  intro no
  apply b
  have l := single (sk G (mask D)).nd (sk G (mask D)).zero (fun _ => 1) (by
    intro x hx ne
    obtain ⟨u,v⟩ := (mk G (mask D) x).mp hx
    apply False.elim
    apply no
    refine ⟨x,⟨?_,?_⟩,ne⟩
    · intro i hi
      by_cases hv : i ∈ G.V
      · simpa [err,diagMask a.nd,hi] using v i hv
      exact u _ hv
    · intro i hi; simpa [err,diagMask a.nd,hi] using v i (a.sub hi))
  rw [tconst,Int.mul_one] at l
  have len : (ker G (mask D)).length = 1 := by omega
  unfold nul; rw [len]; rfl
end GraphStateRigidity
