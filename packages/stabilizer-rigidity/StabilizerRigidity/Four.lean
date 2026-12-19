module
public import StabilizerRigidity.Three
public import StabilizerRigidity.Eleven
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 2400000
variable (F : Frame) {D : Ids} {b s : Basis}
def Reaches (D : Ids) (b : Basis) (k : Nat) := ∃ t ∈ axes D b, k ≤ h F t
theorem sliceIn (d : D.Nodup) (m : s ∈ axes D b) {i : Nat} {a : Axis} (e : s i = a) :
    s ∈ axes (D.erase i) (put b i a) := by
  apply (fixed _ (d.erase i)).mpr
  intro j hj
  by_cases l : j=i
  · subst j; simp [put,e]
  rw [List.mem_erase_of_ne l] at hj
  simp [put,l,(fixed _ d).mp m _ hj]
theorem positiveSpike {k : Nat} (d : D.Nodup) :
    0 < weightT F D b (spike k) ↔ Reaches F D b k := by
  constructor
  · intro g
    apply Classical.byContradiction; intro e
    unfold weightT at g
    rw [te (f:=fun x => spike k (h F x)) (g:=fun _ => 0)
      (fun x hx => ite_eq_right (fun t => e ⟨_,hx,t⟩)),tconst] at g; omega
  rintro ⟨t,m,u⟩
  have e := oneTerm (ndT _ d) m (fun x => spike k (h F x)) (by intro _ _; unfold spike; split <;> omega)
  rw [spike,ite_eq_left u] at e
  exact e
theorem collide (d : D.Nodup) (sub : D ⊆ F.V) (l : D.length = 4)
    (cap : ¬Reaches F D b 3) (e : Reaches F D b 2) :
    ∃ i ∈ D, ∃ a, 2 ≤ weightT F (D.erase i) (put b i a) (spike 2) := by
  obtain ⟨u,hu,g⟩ := e
  have ku : h F u = 2 := by have t : ¬3 ≤ h F u := fun f => cap ⟨_,hu,f⟩;omega
  have live (i : Nat) (hi : i ∈ D) : active F u i := by
    apply Classical.byContradiction; intro w
    obtain ⟨a,ha⟩ := higher F u (sub hi) w
    exact cap ⟨_,withinT u d hu hi a,by omega⟩
  obtain ⟨i,hi,j,hj,ne,pa⟩ : ∃ i ∈ D, ∃ j ∈ D, i ≠ j ∧ parallelAt F u i j := by
    apply Classical.byContradiction; intro p
    have t := boundSep F u d ⟨live,fun i hi j hj ne g => p ⟨_,hi,_,hj,ne,g⟩⟩
    rw [ku] at t; omega
  obtain ⟨k,hk,ki,kj⟩ : ∃ k ∈ D, k ≠ i ∧ k ≠ j := by
    apply Classical.byContradiction; intro p
    have q : D ⊆ [i,j] := by
      intro a ha; by_cases r : a=i
      · simp [r]
      have y : a=j := Classical.byContradiction (fun t => p ⟨_,ha,r,t⟩)
      simp [y]
    have := d.length_le_of_subset q; simp [l] at this
  obtain ⟨a,r⟩ : ∃ a, a ≠ u i := by cases u i <;> first | exact ⟨.X,by decide⟩ | exact ⟨.Z,by decide⟩
  have q : ¬active F (put u i a) j := by
    rintro ⟨x,hx,z⟩
    obtain ⟨p,w⟩ := (changes F u (sub hi) (live i hi) a r).mp hx
    rw [(stay F u a (Ne.symm ne) x).2,← pa x p,w] at z
    contradiction
  obtain ⟨t,ht⟩ := higher F _ (sub hj) q
  have y := drops F u (sub hi) (live i hi) a r
  let v := put (put u i a) j t
  have m : v ∈ axes D b := withinT _ d (withinT _ d hu hi a) hj t
  have p : v ≠ u := by intro e; apply r; simpa [v,put,ne] using congrFun e i
  refine ⟨k,hk,u k,?_⟩
  let L := axes (D.erase k) (put b k (u k))
  let f := fun w => spike 2 (h F w)
  have uL : u ∈ L := sliceIn d hu rfl
  have vL : v ∈ L := sliceIn d m (by simp [v,put,ki,kj])
  classical
  have hv : v ∈ L.erase u := (List.mem_erase_of_ne p).mpr vL
  have z := oneTerm ((ndT _ (d.erase k)).erase u) hv f (by intro _ _; unfold f spike; split <;> omega)
  have v2 : h F v = 2 := by unfold v;omega
  change 2 ≤ total L f
  rw [tp (List.perm_cons_erase uL),tc]
  have uu : f u = 1 := by simp [f,spike,ku]
  have vv : f v = 1 := by simp [f,spike,v2]
  change f v ≤ total (L.erase u) f at z
  omega
theorem special (d : D.Nodup) (sub : D ⊆ F.V) (l : D.length = 4) {i : Nat} (hi : i ∈ D)
    (a : Axis) :
    weightT F D b (hit 0) ≤ weightT F (D.erase i) (put b i a) (hit 0) + 32 ∧
    (0 < weightT F (D.erase i) (put b i a) (spike 3) → weightT F D b (hit 0) ≤ 40) ∧
    (44 < weightT F D b (hit 0) → weightT F (D.erase i) (put b i a) (spike 2) = 1) := by
  have f (u : Axis) := three F (put b i u) (d.erase i) (fun _ g => sub (List.erase_subset g))
      (by rw [List.length_erase_of_mem hi,l])
  have := f .X; have := f .Y; have := f .Z
  rw [splitT _ _ d hi]
  cases a <;> omega
theorem fourBound (d : D.Nodup) (sub : D ⊆ F.V) (l : D.length = 4) :
    weightT F D b (hit 0) ≤ 44 ∧ (Reaches F D b 3 → weightT F D b (hit 0) ≤ 40) := by
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil (l:=D) (by rintro rfl; simp at l)
  have strong : Reaches F D b 3 → weightT F D b (hit 0) ≤ 40 := by
    rintro ⟨u,hu,g⟩
    exact (special F d sub l hi (u i)).2.1 ((positiveSpike F (d.erase i)).mpr ⟨_,sliceIn d hu rfl,g⟩)
  refine ⟨?_,strong⟩
  apply Int.le_of_not_gt; intro c
  have t := (special F (b:=b) d sub l hi .X).2.2 c
  have e : Reaches F D b 2 := by
    apply (positiveSpike F d).mp
    rw [splitT _ _ d hi,t]
    have h1 (a : Axis) := (special F (b:=b) d sub l hi a).2.2 c
    rw [h1 .Y,h1 .Z];decide
  obtain ⟨j,hj,a,r⟩ := collide F d sub l (fun t => by have := strong t;omega) e
  rw [(special F d sub l hj a).2.2 c] at r;omega
def pathA (x : Vec) : Vec
| 0 => x 1
| 1 => x 0 ^^ x 2
| 2 => x 1 ^^ x 3
| 3 => x 2
| _ => false
theorem plin (x y : Vec) : pathA (x ⊕ᵥ y) = pathA x ⊕ᵥ pathA y := by
  funext i
  match i with
  | 0 | 1 | 2 | 3 | _+4 => simp [pathA,plus,Bool.xor_left_comm]
def pathG : Graph where
  V := four
  nd := by decide
  A := pathA
  linear := plin
  alt := alternating _ (by decide) _ plin (by decide +kernel) (by decide +kernel)
theorem pathQ : Q0 (graphF pathG) = 44 := by decide +kernel
end StabilizerRigidity
