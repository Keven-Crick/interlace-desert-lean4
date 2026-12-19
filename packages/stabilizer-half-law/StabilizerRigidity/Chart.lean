module
public import StabilizerRigidity.Local
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1600000
variable (F : Frame) (b : Basis) {x y : Vec}
theorem freeBasis (F : Frame) (b : Basis) : ∃ c, h F c = 0 := by
  by_cases u : h F b = 0
  · exact ⟨b,u⟩
  obtain ⟨i,hi,v⟩ : ∃ i ∈ F.V, active F b i := by
    apply Classical.byContradiction; intro w
    apply u; rw [triv]
    intro x hx
    obtain ⟨a,d⟩ := (ck F b _).mp hx
    exact F.full _ a fun i hi => (iff0 F b _ i).mp ⟨d i hi,quiet F b (fun g => w ⟨i,hi,g⟩) hx⟩
  obtain ⟨a,t⟩ : ∃ a, a ≠ b i := by cases b i <;> first | exact ⟨Axis.X,by decide⟩ | exact ⟨Axis.Y,by decide⟩
  have w := drops F b hi v a t
  exact freeBasis F (put b i a)
termination_by h F b
decreasing_by omega
theorem injectE (u : h F b = 0) (hx : Supported F.V x) (hy : Supported F.V y)
    (g : ∀ i ∈ F.V, E F b x i = E F b y i) : x = y := by
  have t := (triv F b).mp u _ ((ck F b _).mpr ⟨hx.add hy,fun i hi => by rw [linE]; simp [plus,g i hi]⟩)
  exact (injp x (t.trans (xx _).symm)).symm
theorem invertE (u : h F b = 0) :
    ∃ f : Vec → Vec, ((cube F.V).map f).Perm (cube F.V) ∧
    (∀ x, Supported F.V (f x)) ∧ (∀ x y, f (x ⊕ᵥ y) = f x ⊕ᵥ f y) ∧
    ∀ x, ∀ i ∈ F.V, E F b (f x) i = x i := by
  let w := fun x => tailV F.V (E F b x)
  have p := perml (ndmap (ndC F.nd) (f:=w) (by
    intro x hx y hy e
    apply injectE F b u ((memC F.nd).mp hx) ((memC F.nd).mp hy)
    intro i hi; simpa [w,tailV,hi] using congrFun e i)) (ndC F.nd) (by
      intro t ht; obtain ⟨a,_,rfl⟩ := List.mem_map.mp ht; exact (memC F.nd).mpr (rs _ _)) (by simp)
  have ex (x : Vec) : ∃ y, Supported F.V y ∧ ∀ i ∈ F.V, E F b y i = x i := by
    obtain ⟨y,hy,t⟩ := List.mem_map.mp (p.mem_iff.mpr ((memC F.nd).mpr (rs _ x)))
    exact ⟨y,(memC F.nd).mp hy,fun i hi => by simpa [w,tailV,hi,restricted] using congrFun t i⟩
  let f := fun x => Classical.choose (ex x)
  have m (x : Vec) : Supported F.V (f x) := (Classical.choose_spec (ex x)).1
  have g (x : Vec) (i : Nat) (hi : i ∈ F.V) : E F b (f x) i = x i := (Classical.choose_spec (ex x)).2 i hi
  refine ⟨f,perml (ndmap (ndC F.nd) ?_) (ndC F.nd) ?_ (by simp),m,?_,g⟩
  · intro x hx y hy t; funext i
    by_cases hi : i ∈ F.V
    · rw [← g x i hi,t,g y i hi]
    rw [((memC F.nd).mp hx) _ hi,((memC F.nd).mp hy) _ hi]
  · intro t ht; obtain ⟨a,_,rfl⟩ := List.mem_map.mp ht; exact (memC F.nd).mpr (m _)
  intro x y
  apply injectE F b u (m _) ((m _).add (m _))
  intro i hi; rw [linE,g _ i hi]; simp [plus,g _ i hi]
def flatten (M : Loop) (x : Vec) : Vec := fun i => M.A x i ^^ (x i && diag M i)
def simple (M : Loop) : Graph where
  V := M.V
  nd := M.nd
  A := flatten M
  linear := by
    intro x y; funext i
    simp only [flatten,M.lin,plus]; cases diag M i <;> simp [Bool.xor_left_comm]
  alt := by
    intro x hx
    have e (l : Ids) : dot l x (fun i => x i && diag M i) = dot l x (diag M) := by
      induction l with
      | nil => rfl
      | cons i l ih => simp [dot,ih]
    change dot M.V x (M.A x ⊕ᵥ fun i => x i && diag M i) = false
    rw [dp',diagEq M hx,e]; simp
def remap (d : Bool) (a t : Axis) :=
  let q := match a with | .Z => Axis.X | _ => Axis.Z
  let r := match a with | .Y => Axis.X | _ => Axis.Y
  match t with | .Z => a | .X => if d then r else q | .Y => if d then q else r
theorem remapInj (d : Bool) (a t u : Axis) : remap d a t = remap d a u → t=u := by
  cases a <;> cases d <;> cases t <;> cases u <;> decide
theorem remapE (d x y : Bool) (a t : Axis) :
    row t (row a x y) (other a x y ^^ (row a x y && d)) = row (remap d a t) x y := by
  cases a <;> cases t <;> cases x <;> cases y <;> cases d <;> decide
theorem canonical (u : h F b = 0) :
    ∃ (G : Graph) (f : Vec → Vec) (p : Nat → Axis → Axis),
      G.V = F.V ∧ ((cube F.V).map f).Perm (cube F.V) ∧ (∀ i, p i .Z = b i) ∧
      (∀ i a c, p i a = p i c → a=c) ∧
      ∀ x, ∀ i ∈ F.V, ∀ a, row a (x i) (G.A x i) = row (p i a) (F.X (f x) i) (F.Z (f x) i) := by
  obtain ⟨f,v,m,l,g⟩ := invertE F b u
  let M : Loop := ⟨F.V,F.nd,fun x => P F b (f x),fun x y => by rw [l,linP],by
    intro x y _ _
    have e := isotropic F b (m x) (m y)
    rw [dc,dc F.V (P F b (f y)),onD (g y),onD (g x)] at e
    exact e.symm⟩
  refine ⟨simple M,f,fun i => remap (diag M i) (b i),rfl,v,fun _ => rfl,
    fun _ => remapInj _ _,?_⟩
  intro x i hi t
  change row t (x i) (P F b (f x) i ^^ (x i && diag M i)) = _
  have a := remapE (diag M i) (F.X (f x) i) (F.Z (f x) i) (b i) t
  change row t (E F b (f x) i) (P F b (f x) i ^^ (E F b (f x) i && diag M i)) = _ at a
  rwa [g x i hi] at a
end StabilizerRigidity
