module
public import StabilizerRigidity.Many
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1500000
variable (G : Graph) {v : Nat}
def loc (v : Nat) (x : Vec) := x ⊕ᵥ if G.A x v then unitV v else z
theorem applyLoc (_hv : v ∈ G.V) (x : Vec) (i : Nat) :
    G.A (loc G v x) i = (G.A x i ^^ (G.A x v && G.A (unitV v) i)) := by
  unfold loc
  rw [G.linear]; cases h : G.A x v <;> simp [plus,z]
theorem locInv (hv : v ∈ G.V) (x : Vec) : loc G v (loc G v x) = x := by
  have e : G.A (loc G v x) v = G.A x v := by simp [applyLoc G hv,azero G hv]
  unfold loc at e ⊢
  rw [e,assoc,xx,z']
theorem locSupp (hv : v ∈ G.V) {x : Vec} (hx : Supported G.V x) : Supported G.V (loc G v x) :=
  hx.add (by split; exact su hv; exact sz _)
def axesLC (c d : Bool) (a : Axis) : Axis :=
  if c then match a with | .Z => .Y | .Y => .Z | .X => .X
  else if d then match a with | .X => .Y | .Y => .X | .Z => .Z
  else a
theorem permLC (c d : Bool) (a b : Axis) : axesLC c d a = axesLC c d b → a=b := by
  cases c <;> cases d <;> cases a <;> cases b <;> decide
theorem locLin (v : Nat) (x y : Vec) :
    complemented G v (x ⊕ᵥ y) = complemented G v x ⊕ᵥ complemented G v y := by
  funext i
  simp only [complemented,G.linear,plus]
  cases G.A (unitV v) i <;> simp [Bool.xor_left_comm,Bool.xor_comm]
def LC (v : Nat) (hv : v ∈ G.V) : Graph where
  V := G.V
  nd := G.nd
  A := complemented G v
  linear := locLin G v
  alt := by
    intro x hx
    let d := G.A (unitV v)
    have e : complemented G v x = G.A x ⊕ᵥ
        ((fun i => G.A x v && d i) ⊕ᵥ (fun i => x i && d i)) := by
      funext i; simp only [complemented,plus]
      change (G.A x i ^^ (d i && (G.A x v ^^ x i))) = _
      cases d i <;> simp
    have t : dot G.V x d = G.A x v := by unfold d; rw [symmA G hx (su hv),du G.nd hv]
    have u (l : Ids) : dot l x (fun i => x i && d i) = dot l x d := by
      induction l with
      | nil => rfl
      | cons i l ih => simp [dot,ih]
    rw [e,dp',dp',G.alt x hx,gateD,u,t]; simp
theorem locFrame (hv : v ∈ G.V) : Local (graphF G) (graphF (LC G v hv)) := by
  refine ⟨rfl,loc G v,fun i => axesLC (i==v) (G.A (unitV v) i),?_,fun i => permLC _ _,?_⟩
  · change ((cube G.V).map _).Perm (cube G.V)
    apply perml (ndmap (ndC G.nd) ?_) (ndC G.nd)
    · intro y hy
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
      exact (memC G.nd).mpr (locSupp G hv ((memC G.nd).mp hx))
    · simp
    intro x _ y _ e; simpa [locInv G hv] using congrArg (loc G v) e
  intro x _ i _ a
  change row a (x i) (G.A x i) = row _ (loc G v x i) (complemented G v (loc G v x) i)
  simp only [complemented,applyLoc G hv,azero G hv,Bool.and_false,Bool.xor_false]
  by_cases h : i=v
  · subst i
    simp only [azero G hv,loc,plus,beq_self_eq_true]
    cases a <;> cases x v <;> cases G.A x v <;> simp [unitV,z,axesLC,row]
  have eq : loc G v x i = x i := by
    unfold loc; split <;> simp [z,plus,unitV,beq_eq_false_iff_ne.mpr (Ne.symm h)]
  rw [eq,beq_eq_false_iff_ne.mpr h]
  cases a <;> cases x i <;> cases G.A (unitV v) i <;> cases G.A x i <;> cases G.A x v <;> decide
end StabilizerRigidity
