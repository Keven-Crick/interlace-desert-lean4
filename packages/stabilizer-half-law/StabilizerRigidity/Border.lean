module
public import InterlaceDesert.Defs
public import InterlaceDesert.Solution
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1400000
variable {D : Ids} {v i : Nat} {x y : Vec} {G : Graph} {M : Loop}
theorem tailE (h : Supported D x) : tailV D x = x := by
  funext i; by_cases b : i ∈ D <;> simp [tailV,b]
  exact h _ b
theorem tailA (l : Ids) (x y : Vec) : tailV l (x ⊕ᵥ y) = tailV l x ⊕ᵥ tailV l y := by
  funext i; by_cases b : i ∈ l <;> simp [tailV,b,plus]
theorem tailD (l : Ids) (x y : Vec) : dot l (tailV l x) y = dot l x y :=
  onD (by intro i hi; simp [tailV,hi]) y
theorem diagEq (M : Loop) (hx : Supported M.V x) :
    dot M.V x (M.A x) = dot M.V x (diag M) := by
  suffices ∀ l : Ids, l.Nodup → l ⊆ M.V → ∀ y ∈ cube l, dot M.V y (M.A y) = dot M.V y (diag M) from
    this _ M.nd (fun _ h => h) x ((memC M.nd).mpr hx)
  intro l
  induction l with
  | nil => simp [cube,show ∀ t, dot M.V z t = false from fun t => dz (by simp [z])]
  | cons j l ih =>
    intro d h y hy
    have a := (List.nodup_cons.mp d).2
    have b : l ⊆ M.V := fun _ u => h (by simp [u])
    have c : j ∈ M.V := h (by simp)
    rw [cube,List.mem_append,List.mem_map] at hy
    rcases hy with e|⟨u,e,rfl⟩
    · exact ih a b y e
    rw [M.lin,dp,dp',dp',dp,M.symm _ _ (su c) (((memC a).mp e).mono b),ih a b u e,du M.nd c,du M.nd c]
    simp [diag,Bool.xor_left_comm]
theorem gateD (D : Ids) (x y : Vec) (b : Bool) :
    dot D x (fun i => b && y i) = (b && dot D x y) := by
  cases b
  · exact dz (by simp)
  simp
theorem liftLin (M : Loop) (v : Nat) (x y : Vec) :
    lifted M v (x ⊕ᵥ y) = lifted M v x ⊕ᵥ lifted M v y := by
  funext i
  simp only [lifted,tailA,dp,M.lin,plus]
  split <;> cases diag M i <;> simp [Bool.xor_left_comm,Bool.xor_comm]
theorem liftAlt (M : Loop) (hv : v ∉ M.V) (x : Vec) : dot (v::M.V) x (lifted M v x) = false := by
  let y := tailV M.V x
  let b := dot M.V y (diag M)
  have t : dot M.V x (lifted M v x) =
      dot M.V y (M.A y ⊕ᵥ fun i => (b ^^ x v) && diag M i) := by
    rw [show y = tailV M.V x from rfl,tailD,dc,dc M.V x]
    exact onD (by intro i hi; simp [lifted,show i ≠ v by rintro rfl; contradiction,y,b,plus]) _
  rw [dot,t,dp',gateD,diagEq M (x:=y) (rs M.V x)]
  rw [show lifted M v x v = b by simp [lifted,b,y]]
  change ((x v && b) ^^ (b ^^ ((b ^^ x v) && b))) = false
  cases x v <;> cases b <;> decide
def lift (M : Loop) (v : Nat) (hv : v ∉ M.V) : Graph :=
  ⟨v::M.V,List.nodup_cons.mpr ⟨hv,M.nd⟩,lifted M v,liftLin M v,fun x _ => liftAlt M hv x⟩
theorem decomp (hv : v ∉ D) (h : Supported (v::D) x) :
    x = tailV D x ⊕ᵥ (if x v then unitV v else z) := by
  funext i
  by_cases e : i = v
  · subst i; cases b : x v <;> simp [tailV,hv,b,unitV,z,plus]
  by_cases u : i ∈ D <;> cases b : x v <;> simp [tailV,u,plus,z,unitV,beq_eq_false_iff_ne.mpr (Ne.symm e)]
  all_goals exact h i (by simp [u,e])
theorem gd (g : G.V = v::D) : v ∉ D ∧ D.Nodup :=
  List.nodup_cons.mp (g ▸ G.nd : (v::D).Nodup)
theorem incl (g : G.V = v::D) : D ⊆ G.V := by rw [g]; simp
theorem top (g : G.V = v::D) : v ∈ G.V := by rw [g]; simp
theorem azero (G : Graph) (h : i ∈ G.V) : G.A (unitV i) i = false := by
  rw [← du G.nd h (G.A (unitV i))]; exact G.alt _ (su h)
theorem colD (g : G.V = v::D) (h : Supported D x) :
    dot D x (G.A (unitV v)) = G.A x v := by
  have t := symmA G (h.mono (incl g)) (su (top g))
  rw [du G.nd (top g),g,dot,h v (gd g).1] at t
  simpa using t
theorem dropSym (g : G.V = v::D) (hx : Supported D x) (hy : Supported D y) :
    dot D x (dropRow G v y) = dot D y (dropRow G v x) := by
  have t := symmA G (hx.mono (incl g)) (hy.mono (incl g))
  rw [g,dot,dot,hx v (gd g).1,hy v (gd g).1] at t
  change dot D x (G.A y ⊕ᵥ fun i => G.A y v && G.A (unitV v) i) =
    dot D y (G.A x ⊕ᵥ fun i => G.A x v && G.A (unitV v) i)
  rw [dp',dp',gateD,gateD,colD g hx,colD g hy,Bool.and_comm]
  simp at t; rw [t]
def contract (g : G.V = v::D) : Loop where
  V := D
  nd := (gd g).2
  A := dropRow G v
  lin := by
    intro x y; funext i
    simp only [dropRow,G.linear,plus]
    cases G.A (unitV v) i <;> simp [Bool.xor_left_comm]
  symm := fun _ _ => dropSym g
theorem diagC (g : G.V = v::D) (hi : i ∈ D) : diag (contract g) i = G.A (unitV v) i := by
  have p := colD g (su hi)
  rw [du (gd g).2 hi] at p
  simp [diag,contract,dropRow,azero G (incl g hi),← p]
theorem contractSpec (g : G.V = v::D) : Links G v (contract g) := by
  refine ⟨g,fun x hx i hi0 => ?_⟩
  let y := tailV D x
  have h : Supported D y := rs D x
  have b : dot D y (diag (contract g)) = G.A y v := by
    rw [dc,onD (fun j hj => diagC g hj),dc,colD g h]
  have e : G.A x i = (G.A y i ^^ (x v && G.A (unitV v) i)) := by
    have t := decomp (gd g).1 (show Supported (v::D) x by rwa [← g])
    conv => lhs; rw [t,G.linear]
    cases a : x v <;> simp [plus,z,y]
  change _ = if i=v then dot D y (diag (contract g)) else
    dropRow G v y i ^^ ((dot D y (diag (contract g)) ^^ x v) && diag (contract g) i)
  rw [b,e]
  split
  next hi => subst i; simp [azero G (top g)]
  next hi =>
    have u : i ∈ D := by have q := hi0
                         simpa [g,hi] using q
    rw [diagC g u,dropRow]; cases G.A (unitV v) i <;> simp
theorem unlift (a : Links G v M) (h : Supported M.V x) (hi : i ∈ M.V) :
    M.A x i = dropRow G v x i := by
  have t : i ≠ v := by rintro rfl; exact (gd a.1).1 hi
  have j := incl a.1 hi
  have k := top a.1
  have b := h.mono (incl a.1)
  have z0 : M.A z = z := by simpa using M.lin z z
  have zero : tailV M.V (unitV v) = z := by
    funext l
    by_cases e : l=v
    · subst l; simp [tailV,(gd a.1).1,z]
    simp [tailV,unitV,z,beq_eq_false_iff_ne.mpr (Ne.symm e)]
  have dz0 : dot M.V z (diag M) = false := dz (by simp [z])
  rw [dropRow,a.2 _ b _ j,a.2 _ b _ k,a.2 _ (su k) _ j]
  simp [lifted,t,tailE h,h v (gd a.1).1,zero,z0,dz0,z,unitV]
end StabilizerRigidity
