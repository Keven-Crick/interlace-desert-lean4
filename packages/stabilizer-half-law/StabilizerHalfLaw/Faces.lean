module
public import StabilizerRigidity.Projection
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
set_option maxHeartbeats 1400000
def free (G : Graph) (D : Ids) := weightT (graphF G) D standard (hit 0)
def edge (G : Graph) (i j : Nat) := G.A (unitV i) j
def action (G : Graph) (v i : Nat) := axesLC (i==v) (edge G v i)
variable {G : Graph} {D : Ids} {v j : Nat}
theorem locData (G : Graph) {v : Nat} (hv : v ∈ G.V) :
    ((cube G.V).map (loc G v)).Perm (cube G.V) ∧
    ∀ x : Vec, ∀ i ∈ G.V, ∀ a, row a (x i) (G.A x i) =
      row (action G v i a) (loc G v x i) (complemented G v (loc G v x) i) := by
  constructor
  · change ((cube G.V).map _).Perm (cube G.V)
    apply perml (ndmap (ndC G.nd) ?_) (ndC G.nd)
    · intro y hy
      obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
      exact (memC G.nd).mpr (locSupp G hv ((memC G.nd).mp hx))
    · simp
    intro x _ y _ e; simpa [locInv G hv] using congrArg (loc G v) e
  intro x i _ a
  change row a (x i) (G.A x i) = row _ (loc G v x i) (complemented G v (loc G v x) i)
  simp only [action,edge,complemented,applyLoc G hv,azero G hv,Bool.and_false,Bool.xor_false]
  by_cases h : i=v
  · subst i
    simp only [azero G hv,loc,plus,beq_self_eq_true]
    cases a <;> cases x v <;> cases G.A x v <;> simp [unitV,z,axesLC,row]
  have eq : loc G v x i = x i := by
    unfold loc; split <;> simp [z,plus,unitV,beq_eq_false_iff_ne.mpr (Ne.symm h)]
  rw [eq,beq_eq_false_iff_ne.mpr h]
  cases a <;> cases x i <;> cases G.A (unitV v) i <;> cases G.A x i <;> cases G.A x v <;> decide

theorem transfer (hv : v ∈ G.V) (d : D.Nodup) (b c : Basis)
    (outside : ∀ i, i ∉ D → c i = action G v i (b i)) :
    weightT (graphF G) D b (hit 0) = weightT (graphF (LC G v hv)) D c (hit 0) := by
  have r := reperm b d c (action G v) (fun i => permLC _ _)
  obtain ⟨p,q⟩ := locData G hv
  unfold weightT
  rw [← tp r,tm]
  apply te
  intro a ha
  let f := reindex D c (action G v) a
  have ea (i : Nat) : f i = action G v i (a i) := by
    by_cases h : i ∈ D
    · simp [f,reindex,h]
    simp [f,reindex,h,outside i h,(fixed _ d).mp ha i h]
  have u := p.filter (fun y => G.V.all fun i => !(E (graphF (LC G v hv)) f y i))
  have eq : (fun y => G.V.all fun i => !(E (graphF (LC G v hv)) f y i)) ∘ loc G v =
      (fun y => G.V.all fun i => !(E (graphF G) a y i)) := by
    funext y
    simp only [Function.comp_apply]
    rw [Bool.eq_iff_iff,List.all_eq_true,List.all_eq_true]
    apply forall_congr'; intro i; apply forall_congr'; intro hi
    simp only [E,ea,graphF,id_eq,LC]
    have h := q y i hi (a i)
    rw [h]
  rw [List.filter_map,eq] at u
  have t := u.length_eq
  rw [List.length_map] at t
  exact congrArg (hit 0) (congrArg Nat.log2 t)

theorem restZ (i : Nat) (e : i ≠ v) : action G v i .Z = .Z := by
  simp [action,axesLC,beq_eq_false_iff_ne.mpr e]
theorem freeLC (hv : v ∈ G.V) (d : D.Nodup) (a : v ∈ D) :
    free G D = free (LC G v hv) D := by
  apply transfer hv d
  intro i hi
  exact (restZ i (by rintro rfl; contradiction)).symm

def branch (G : Graph) (D : Ids) (v : Nat) (a : Axis) :=
  weightT (graphF G) D (put standard v a) (hit 0)

theorem splitFree (hv : v ∈ G.V) (d : D.Nodup) (_nv : v ∉ D) :
    free G (v::D) = free G D + free (LC G v hv) D + branch G D v .X := by
  have y : branch G D v .Y = free (LC G v hv) D := by
    apply transfer hv d
    intro i _
    by_cases e : i=v
    · subst i; simp [standard,put,action,axesLC]
    rw [put,ite_eq_right e]; exact (restZ i e).symm
  have z : put standard v .Z = standard := by funext i; simp [standard,put]
  unfold free at *
  rw [weightT,axes,ta,ta,z]
  unfold branch weightT at *
  omega

theorem pivot (hv : v ∈ G.V) (hj : j ∈ G.V) (d : D.Nodup) (h : j ∈ D)
    (_nv : v ∉ D) (e : edge G v j = true) :
    branch G D v .X = free (LC (LC G j hj) v hv) D := by
  have step : branch G D v .X = branch (LC G j hj) D v .Y := by
    apply transfer hj d
    intro i hi
    have ne : i ≠ j := by rintro rfl; contradiction
    by_cases a : i=v
    · subst i
      have k : edge G j v = true := (col hj hv).trans e
      simp [put,action,k,axesLC,beq_eq_false_iff_ne.mpr ne]
    simp only [put,ite_eq_right a]
    exact (restZ i ne).symm
  rw [step]
  apply transfer (G:=LC G j hj) hv d
  intro i _
  by_cases a : i=v
  · subst i; simp [standard,put,action,axesLC]
  rw [put,ite_eq_right a]; exact (restZ i a).symm

theorem isolated (hv : v ∈ G.V) (d : D.Nodup) (nv : v ∉ D)
    (no : ∀ j ∈ D, edge G v j = false) : branch G D v .X = 0 := by
  apply nonzeroQ _ _ d
  rintro ⟨b,hb,u⟩
  have m : unitV v ∈ checks (graphF G) b := by
    rw [ck]
    refine ⟨su hv,?_⟩
    intro i hi
    change row (b i) (unitV v i) (edge G v i) = false
    by_cases e : i=v
    · subst i; rw [(fixed _ d).mp hb v nv]; simp [put,row,edge,azero G hv]
    by_cases h : i ∈ D
    · rw [no i h]; cases b i <;> simp [row,unitV,Ne.symm e]
    rw [(fixed _ d).mp hb i h]; simp [put,e,standard,row,unitV,Ne.symm e]
  have b := congrFun ((triv _ _).mp u _ m) v
  simp [unitV,z] at b
end StabilizerHalfLaw
