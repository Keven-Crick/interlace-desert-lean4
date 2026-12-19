module
public import InterlaceDesert.Defs
public import StabilizerRigidity.Band
public import StabilizerRigidity.ProofBits
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1200000
variable (F : Frame) (b : Basis) {x y : Vec} {D : Ids} {i : Nat}
def graphF (G : Graph) : Frame :=
  ⟨G.V,G.nd,id,G.A,fun _ _ => rfl,G.linear,fun _ _ => InterlaceDesert.symmA G,
    fun _ hx g => funext fun i => if hi : i ∈ G.V then (g i hi).1 else hx i hi⟩
theorem linE (x y : Vec) : E F b (x ⊕ᵥ y) = E F b x ⊕ᵥ E F b y := by
  funext i; cases p : b i <;> simp [E,p,row,F.lx,F.lz,plus,Bool.xor_left_comm]
theorem linP (x y : Vec) : P F b (x ⊕ᵥ y) = P F b x ⊕ᵥ P F b y := by
  funext i; cases p : b i <;> simp [P,p,other,F.lx,F.lz,plus]
@[simp] theorem e0 : E F b z = z := by simpa using linE F b z z
@[simp] theorem p0 : P F b z = z := by simpa using linP F b z z
theorem iff0 (x : Vec) (i : Nat) :
    (E F b x i = false ∧ P F b x i = false) ↔ F.X x i = false ∧ F.Z x i = false := by
  unfold E P; cases b i <;> cases F.X x i <;> cases F.Z x i <;> decide
theorem isotropic (hx : Supported F.V x) (hy : Supported F.V y) :
    dot F.V (P F b x) (E F b y) = dot F.V (P F b y) (E F b x) := by
  have e (D : Ids) : (dot D (P F b x) (E F b y) ^^ dot D (P F b y) (E F b x)) =
      (dot D (F.X x) (F.Z y) ^^ dot D (F.X y) (F.Z x)) := by
    induction D with
    | nil => rfl
    | cons i l ih =>
      have u (a b c d : Bool) : (a ^^ b ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by simp [Bool.xor_left_comm]
      simp only [dot]
      rw [u,ih,u (F.X x i && F.Z y i)]
      congr 1
      unfold E P
      cases b i <;> cases F.X x i <;> cases F.Z x i <;> cases F.X y i <;> cases F.Z y i <;> rfl
  have t := e F.V
  simpa [F.iso x y hx hy] using t
theorem ck (x : Vec) : x ∈ checks F b ↔ Supported F.V x ∧ ∀ i ∈ F.V, E F b x i = false := by
  simp [checks,memC F.nd]
theorem space : InterlaceDesert.Sub (checks F b) := by
  refine ⟨ndf (ndC F.nd) _, (ck F b _).mpr ⟨sz _,by simp [z]⟩,?_⟩
  intro x y hx hy
  obtain ⟨a,d⟩ := (ck F b _).mp hx
  obtain ⟨c,e⟩ := (ck F b _).mp hy
  exact (ck F b _).mpr ⟨a.add c,fun i hi => by rw [linE]; simp [plus,d i hi,e i hi]⟩
theorem dim : (checks F b).length = 2^h F b := powSub (space F b)
theorem triv : h F b = 0 ↔ ∀ x ∈ checks F b, x = z := by
  rw [h,trivialSub (space F b)]; simp
theorem linear_injection (k : Nat) (L : List Vec) (a : Sub L) (c : 2^k ≤ L.length) :
    ∃ F : Vec → Vec, (∀ x, F x ∈ L) ∧
      (∀ x y, F x = F y → ∀ i, i < k → x i = y i) ∧
      (∀ x y, F (x ⊕ᵥ y) = F x ⊕ᵥ F y) := by
  induction k generalizing L with
  | zero => exact ⟨fun _ => z,fun _ => a.zero,by intro x y _ i hi; omega,fun _ _ => (xx z).symm⟩
  | succ k ih =>
    have ex : ∃ i, ∃ u ∈ L, u i = true := by
      apply Classical.byContradiction
      intro t
      have e := a.nd.length_le_of_subset (l₂:=[z]) (by
        intro x hx
        exact List.mem_singleton.mpr (funext fun i =>
          Bool.eq_false_iff.mpr (fun h => t ⟨i,x,hx,h⟩)))
      rw [Nat.pow_succ] at c
      have := Nat.two_pow_pos k
      simp only [List.length_singleton] at e; omega
    obtain ⟨i,u,hu,b⟩ := ex
    let H := L.filter (fun x => !(x i))
    have he : 2 * H.length = L.length := half a (f:=fun x => x i) (fun _ _ => rfl) ⟨u,hu,b⟩
    have hs : Sub H := by
      refine ⟨ndf a.nd _,by simp [H,a.zero,z],?_⟩
      intro v w hv hw
      simp [H] at hv hw
      simp [H,plus,hv.2,hw.2,a.add hv.1 hw.1]
    obtain ⟨F,hF,inj,lin⟩ := ih H hs (by rw [Nat.pow_succ] at c; omega)
    have m (x : Vec) : F x ∈ L ∧ F x i = false := by simpa [H] using hF x
    refine ⟨fun x => (if x k then u else z) ⊕ᵥ F x,?_,?_,?_⟩
    · intro x
      dsimp only
      split <;> exact a.add (by first | exact hu | exact a.zero) (m x).1
    · intro x y h j hj
      dsimp only at h
      have t : x k = y k := by
        have g := congrFun h i
        cases p : x k <;> cases q : y k <;> simp [plus,p,q,b,z,(m x).2,(m y).2] at g ⊢
      by_cases l : j=k
      · exact l.symm ▸ t
      rw [t] at h
      exact inj x y (injp _ h) j (by omega)
    · intro x y
      dsimp only; rw [lin]; funext j
      cases h : x k <;> cases e : y k <;>
        simp [plus,h,e,z,Bool.xor_left_comm,Bool.xor_comm]

theorem independent (k : Nat) : Independent F b k ↔ k ≤ h F b := by
  constructor
  · rintro ⟨f,u,t,_⟩
    have d := ndC (List.nodup_range (n:=k))
    have l := (ndmap d (f:=f) (fun x hx y hy => t _ _ ((memC List.nodup_range).mp hx)
      ((memC List.nodup_range).mp hy))).length_le_of_subset (l₂:=checks F b)
      (by intro x hx; obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hx; exact u _ ((memC List.nodup_range).mp hv))
    rw [List.length_map,lenC,List.length_range,dim] at l
    exact Nat.le_of_not_gt (fun e => Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1<2) e) l)
  intro t
  obtain ⟨f,u,d,l⟩ := linear_injection k _ (space F b) (by rw [dim]; exact Nat.pow_le_pow_right (by decide) t)
  refine ⟨f,fun x _ => u x,fun x y hx hy e => funext fun i => ?_,l⟩
  by_cases m : i < k
  · exact d x y e _ m
  rw [hx i (by simpa using m),hy i (by simpa using m)]
end StabilizerRigidity
