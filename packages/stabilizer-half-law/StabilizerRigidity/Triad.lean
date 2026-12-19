module
public import StabilizerRigidity.Axes
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1500000
variable (F : Frame) (b : Basis) {x y : Vec} {i : Nat}
def active (i : Nat) := ∃ x ∈ checks F b, P F b x i = true
theorem ortho (hx : x ∈ checks F b) (hy : Supported F.V y) :
    dot F.V (P F b x) (E F b y) = false := by
  obtain ⟨a,d⟩ := (ck F b _).mp hx
  rw [isotropic F b a hy]
  exact dz (fun i hi => by simp [d i hi])
theorem dualT (y : Vec) (hy : Supported F.V y)
    (u : ∀ x ∈ cube F.V, dot F.V y (E F b x) = false) :
    ∃ w ∈ checks F b, ∀ i ∈ F.V, P F b w i = y i := by
  classical
  let L := (cube F.V).filter fun v => (cube F.V).all fun x => !(dot F.V v (E F b x))
  have eq (v : Vec) : v ∈ L ↔ Supported F.V v ∧ ∀ x ∈ cube F.V, dot F.V v (E F b x) = false := by
    simp [L,memC F.nd]
  let f := fun x => tailV F.V (P F b x)
  have nd := ndmap (space F b).nd (f:=f) (by
    intro x hx t ht e
    obtain ⟨q,r⟩ := (ck F b _).mp ((space F b).add hx ht)
    have p := F.full _ q (by
      intro i hi; apply (iff0 F b _ i).mp
      have l : P F b x i = P F b t i := by simpa [f,tailV,hi] using congrFun e i
      exact ⟨r i hi,by rw [linP]; simp [plus,l]⟩)
    exact (injp x (p.trans (xx _).symm)).symm)
  have sub : (checks F b).map f ⊆ L := by
    intro v hv; obtain ⟨t,ht,rfl⟩ := List.mem_map.mp hv
    exact (eq _).mpr ⟨rs _ _,fun w hw => by unfold f; rw [tailD]; exact ortho F b ht ((memC F.nd).mp hw)⟩
  let g := fun x v => sg (dot F.V v (E F b x))
  have t := swapS (cube F.V) (cube F.V) g
  have a (v : Vec) : total (cube F.V) (fun x => g x v) =
      if (cube F.V).all (fun x => !(dot F.V v (E F b x))) then ((cube F.V).length:Int) else 0 := by
    split
    next h =>
      simp at h
      rw [te (g:=fun _ => 1) (by intro x hx; unfold g; rw [h x hx]; rfl),tconst,Int.mul_one]
    next h =>
      simp at h
      exact balance (subC F.nd) (f:=fun x => dot F.V v (E F b x))
        (fun x y => by rw [linE,dp']) h
  rw [te (f:=fun v => total (cube F.V) (fun x => g x v)) (fun v _ => a v),
    ← tf _ _ (fun _ => ((cube F.V).length:Int)),tconst] at t
  unfold g at t
  simp only [fourier F.nd] at t
  rw [← tf _ _ (fun _ => ((cube F.V).length:Int)),tconst] at t
  have m : (checks F b).length = L.length := by
    have nz : ((cube F.V).length:Int) ≠ 0 := by have := List.length_pos_of_mem (subC F.nd).zero; omega
    exact Int.ofNat_inj.mp (Int.eq_of_mul_eq_mul_right nz t)
  have p := perml nd (ndf (ndC F.nd) _) sub (by rw [List.length_map,m])
  have ly := p.mem_iff.mpr ((eq _).mpr ⟨hy,u⟩)
  obtain ⟨w,hw,rfl⟩ := List.mem_map.mp ly
  exact ⟨w,hw,by intro i hi; simp [f,tailV,hi]⟩
theorem quiet (q : ¬active F b i) {x : Vec} (hx : x ∈ checks F b) : P F b x i = false :=
  Bool.eq_false_iff.mpr (fun e => q ⟨_,hx,e⟩)
theorem liftT (bb : Basis) (hi : i ∈ F.V) (h : ¬active F bb i) :
    ∃ x, Supported F.V x ∧ ∀ j ∈ F.V, E F bb x j = unitV i j := by
  apply Classical.byContradiction
  intro bad
  let fn := fun (x y : Vec) => sg (dot F.V y (E F bb x ⊕ᵥ unitV i))
  have a : total (cube F.V) (fun x => total (cube F.V) (fn x)) = 0 := by
    rw [te (g:=fun _ => 0) ?_,tconst,Int.mul_zero]
    intro x hx
    unfold fn
    rw [fourier F.nd,ite_eq_right]
    intro e
    simp at e
    apply bad
    refine ⟨x,(memC F.nd).mp hx,fun j hj => ?_⟩
    simpa [plus] using e j hj
  rw [swapS] at a
  have b (y : Vec) (hy : y ∈ cube F.V) : total (cube F.V) (fun x => fn x y) =
      total (cube F.V) (fun x => sg (dot F.V y (E F bb x))) := by
    simp only [fn,dp',sgx,trscale]
    by_cases t : ∃ x ∈ cube F.V, dot F.V y (E F bb x) = true
    · rw [balance (subC F.nd) (f:=fun x => dot F.V y (E F bb x))
        (by intro x z; rw [linE,dp']) t,Int.zero_mul]
    obtain ⟨w,hw,he⟩ := dualT F bb y ((memC F.nd).mp hy) (fun x hx =>
      Bool.eq_false_iff.mpr (fun e => t ⟨x,hx,e⟩))
    rw [dc F.V y (unitV i),du F.nd hi,← he i hi,quiet F bb h hw]
    exact Int.mul_one _
  rw [te b,swapS (cube F.V) (cube F.V) (fun y x => sg (dot F.V y (E F bb x)))] at a
  simp only [fourier F.nd] at a
  rw [← tf _ _ (fun _ => ((cube F.V).length : Int)),tconst] at a
  have hp := List.length_pos_of_mem (space F bb).zero
  change ((checks F bb).length : Int) * _ = 0 at a
  have hp' := List.length_pos_of_mem (subC F.nd).zero
  rcases Int.mul_eq_zero.mp a with e|e <;> omega
theorem stay (a : Axis) {j : Nat} (e : j ≠ i) (x : Vec) :
    E F (put b i a) x j = E F b x j ∧ P F (put b i a) x j = P F b x j := by
  simp [E,P,put,e]
theorem winner (hi : i ∈ F.V) : ∃ a, active F (put b i a) i := by
  by_cases g : active F b i
  · exact ⟨b i,by rwa [show put b i (b i)=b by funext j; by_cases u : j=i <;> simp [put,u]]⟩
  obtain ⟨x,hx,t⟩ := liftT F b hi g
  have d : E F b x i = true := by rw [t i hi]; simp [unitV]
  have e : ∃ a, row a (F.X x i) (F.Z x i) = false ∧ other a (F.X x i) (F.Z x i) = true := by
    unfold E at d
    revert d
    cases b i <;> cases F.X x i <;> cases F.Z x i <;> intro d <;>
      first | contradiction | exact ⟨.Z,rfl,rfl⟩ | exact ⟨.Y,rfl,rfl⟩ | exact ⟨.X,rfl,rfl⟩
  obtain ⟨a,r,u⟩ := e
  refine ⟨a,x,(ck F _ _).mpr ⟨hx,?_⟩,by simpa [P,put] using u⟩
  intro j hj
  by_cases n : j=i
  · subst j; simpa [E,put] using r
  rw [(stay F b a n x).1,t j hj]; exact beq_eq_false_iff_ne.mpr (Ne.symm n)
theorem changes (hi : i ∈ F.V) (g : active F b i) (a : Axis) (d : a ≠ b i) :
    x ∈ checks F (put b i a) ↔ x ∈ checks F b ∧ P F b x i = false := by
  constructor
  · intro u
    obtain ⟨y,hy,t⟩ := g
    obtain ⟨hx,e⟩ := (ck F _ _).mp u
    have z1 := ortho F b hy hx
    have r : dot F.V (P F b y) (E F b x) = dot F.V (unitV i) (E F b x) := by
      have ax (j : Nat) (hj : j ∈ F.V) : (P F b y j && E F b x j) = (unitV i j && E F b x j) := by
        by_cases p : j=i
        · subst j; simp [unitV,t]
        rw [← (stay F b a p x).1,e j hj]; simp
      generalize F.V = l at ax ⊢
      induction l with
      | nil => rfl
      | cons j l ih => rw [dot,dot,ax j (by simp),ih (fun _ h => ax _ (by simp [h]))]
    rw [r,du F.nd hi] at z1
    refine ⟨(ck F b x).mpr ⟨hx,fun j hj => ?_⟩,?_⟩
    · by_cases p : j=i
      · subst j; exact z1
      rw [← (stay F b a p x).1,e j hj]
    have z2 := e i hi
    simp only [E,put,↓reduceIte] at z1 z2
    unfold P
    revert z1 z2 d
    cases b i <;> cases a <;> cases F.X x i <;> cases F.Z x i <;> decide
  rintro ⟨u,g⟩
  obtain ⟨t,r⟩ := (ck F b x).mp u
  apply (ck F _ x).mpr
  refine ⟨t,fun j hj => ?_⟩
  by_cases e : j=i
  · subst j
    obtain ⟨l,m⟩ := (iff0 F b x i).mp ⟨r i hi,g⟩
    cases a <;> simp [E,put,row,l,m]
  exact (stay F b a e x).1.trans (r j hj)
theorem drops (hi : i ∈ F.V) (g : active F b i) (a : Axis) (d : a ≠ b i) :
    h F (put b i a) + 1 = h F b := by
  have u := half (space F b) (f:=fun x => P F b x i) (fun x y => by rw [linP]; rfl) g
  have w := neqperm (space F (put b i a)).nd (ndf (space F b).nd (fun x => !(P F b x i))) (by
    intro x; simp [changes F b hi g a d])
  rw [← w.length_eq,dim,dim,Nat.mul_comm,← Nat.pow_succ] at u
  simpa only [Nat.log2_two_pow] using congrArg Nat.log2 u
theorem overwrite (a c : Axis) (i : Nat) : put (put b i a) i c = put b i c := by
  funext j; by_cases k : j=i <;> simp [put,k]
theorem putSelf (i : Nat) : put b i (b i) = b := by
  funext j; by_cases k : j=i <;> simp [put,k]
theorem triad (hi : i ∈ F.V) :
    ∃ a k, ∀ t, h F (put b i t) = if t=a then k+1 else k := by
  obtain ⟨a,u⟩ := winner F b hi
  have v (t : Axis) (d : t ≠ a) : h F (put b i t)+1 = h F (put b i a) := by
    have e := drops F _ hi u t (by simp [put,d])
    rwa [overwrite] at e
  obtain ⟨t,d⟩ : ∃ t, t ≠ a := by cases a <;> first | exact ⟨.X,by decide⟩ | exact ⟨.Y,by decide⟩
  refine ⟨a,h F (put b i t),fun c => ?_⟩
  split
  next g => subst c; exact (v _ d).symm
  next g => have := v c g; have := v t d; omega
end StabilizerRigidity
