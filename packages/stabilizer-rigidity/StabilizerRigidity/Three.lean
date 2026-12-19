module
public import StabilizerRigidity.Reduce
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 2400000
variable {D : Ids} {G : Graph} {b : Basis}
theorem restrictedChecks (sub : D ⊆ G.V) (d : D.Nodup) (m : b ∈ axes D standard) :
    (checks (graphF G) b).Perm ((cube D).filter (fun x => D.all fun i => !(E (graphF G) b x i))) := by
  apply neqperm (space _ _).nd (ndf (ndC d) _)
  intro x
  rw [ck,List.mem_filter,memC d]
  simp only [List.all_eq_true,Bool.not_eq_true']
  constructor
  · rintro ⟨a,t⟩
    refine ⟨fun i hi => ?_,fun i hi => t i (sub hi)⟩
    by_cases e : i ∈ G.V
    · have p := t i e
      rw [E,(fixed standard d).mp m _ hi] at p; exact p
    exact a _ e
  rintro ⟨a,t⟩
  refine ⟨a.mono sub,fun i _ => ?_⟩
  by_cases e : i ∈ D
  · exact t i e
  rw [E,(fixed standard d).mp m _ e]; exact a i e
def go (u v w : Bool) (a b c : Axis) (x y z : Bool) :=
  !(row a x ((u && y) ^^ (v && z))) &&
  (!(row b y ((u && x) ^^ (w && z))) && !(row c z ((v && x) ^^ (w && y))))
def twoWay (f : Bool → Nat) := f false + f true
def tab (u v w : Bool) (a b c : Axis) :=
  (twoWay fun x => twoWay fun y => twoWay fun z => if go u v w a b c x y z then 1 else 0).log2
def flip (i : Nat) (b : Bool) (x : Vec) := if b then unitV i ⊕ᵥ x else x
theorem cubeStep (i : Nat) (l : Ids) (f : Vec → Bool) :
    ((cube (i::l)).filter f).length =
      twoWay (fun b => ((cube l).filter (fun x => f (flip i b x))).length) := by
  rw [cube,List.filter_append,List.length_append,List.filter_map,List.length_map]; rfl
theorem col (hi : i ∈ G.V) (hj : j ∈ G.V) : G.A (unitV i) j = G.A (unitV j) i := by
  have e := symmA G (su hi) (su hj); rwa [du G.nd hi,du G.nd hj,eq_comm] at e
theorem ap (G : Graph) (i j : Nat) (b : Bool) (x : Vec) :
    G.A (flip i b x) j = ((G.A (unitV i) j && b) ^^ G.A x j) := by
  cases b <;> simp [flip,G.linear,plus]
theorem fp (i j : Nat) (b : Bool) (x : Vec) :
    flip i b x j = (((i==j) && b) ^^ x j) := by
  cases b <;> simp [flip,unitV,plus]
theorem read3 {i j k : Nat} (d : [i,j,k].Nodup) (sub : [i,j,k] ⊆ G.V) (m : b ∈ axes [i,j,k] standard) :
    h (graphF G) b =
      tab (G.A (unitV j) i) (G.A (unitV k) i) (G.A (unitV k) j) (b i) (b j) (b k) := by
  have hi := sub (show i ∈ [i,j,k] by simp)
  have hj := sub (show j ∈ [i,j,k] by simp)
  have hk := sub (show k ∈ [i,j,k] by simp)
  rw [h,(restrictedChecks sub d m).length_eq,tab]
  simp only [cubeStep]
  simp at d
  apply congrArg Nat.log2
  apply congrArg twoWay; funext x; apply congrArg twoWay; funext y; apply congrArg twoWay; funext r
  have ij := beq_eq_false_iff_ne.mpr d.1.1
  have ik := beq_eq_false_iff_ne.mpr d.1.2
  have jk := beq_eq_false_iff_ne.mpr d.2
  have ji := beq_eq_false_iff_ne.mpr (Ne.symm d.1.1)
  have ki := beq_eq_false_iff_ne.mpr (Ne.symm d.1.2)
  have kj := beq_eq_false_iff_ne.mpr (Ne.symm d.2)
  simp only [cube,List.filter_cons,List.all_cons,E,graphF,id_eq,ap,fp,ij,ik,jk,ji,ki,kj,
    azero G hi,azero G hj,azero G hk,col hi hj,col hi hk,col hj hk,az,go]
  simp [z]
  split <;> rfl
def sum3 (f : Axis → Int) := f .X + f .Y + f .Z
def tabSum (u v w : Bool) (f : Nat → Int) :=
  sum3 fun x => sum3 fun y => sum3 fun r => f (tab u v w x y r)
def spike (k j : Nat) : Int := if k ≤ j then 1 else 0
theorem enum3 (u v w : Bool) :
    tabSum u v w (hit 0) ≤ 16 ∧
    (0 < tabSum u v w (spike 3) → tabSum u v w (hit 0) ≤ 8) ∧
    (12 < tabSum u v w (hit 0) → tabSum u v w (spike 2) = 1) := by
  cases u <;> cases v <;> cases w <;> decide +kernel
theorem sumRead {i j k : Nat} (d : [i,j,k].Nodup) (sub : [i,j,k] ⊆ G.V) (f : Nat → Int) :
    weightT (graphF G) [i,j,k] standard f =
      tabSum (G.A (unitV j) i) (G.A (unitV k) i) (G.A (unitV k) j) f := by
  unfold weightT
  rw [te (fun _ ht => congrArg f (read3 d sub ht))]
  simp at d
  simp only [axes,ta,tc,tn,Int.add_zero]
  simp only [put,↓reduceIte,ite_eq_right d.1.1,ite_eq_right d.1.2,ite_eq_right d.2,tabSum,sum3]
theorem three (F : Frame) (b : Basis) (d : D.Nodup) (sub : D ⊆ F.V) (l : D.length = 3) :
    weightT F D b (hit 0) ≤ 16 ∧
    (0 < weightT F D b (spike 3) → weightT F D b (hit 0) ≤ 8) ∧
    (12 < weightT F D b (hit 0) → weightT F D b (spike 2) = 1) := by
  by_cases c : ∃ a ∈ axes D b, h F a = 0
  · obtain ⟨a,m,u⟩ := c
    obtain ⟨G,v,q⟩ := normalize F d b m u
    rw [← v] at sub
    match D with
    | [i,j,k] =>
      simp only [q,sumRead d sub]
      exact enum3 _ _ _
    | [] | [_] | [_,_] | _::_::_::_::_ => simp at l
  rw [nonzeroQ _ _ d _ c]; omega
end StabilizerRigidity
