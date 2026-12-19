module
public import StabilizerRigidity.Triad
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1600000
variable (F : Frame) (s : Basis) {D : Ids}
def parallelAt (i j : Nat) := ∀ x ∈ checks F s, P F s x i = P F s x j
structure Distinct (D : Ids) : Prop where
  live : ∀ i ∈ D, active F s i
  diff : ∀ i ∈ D, ∀ j ∈ D, i ≠ j → ¬parallelAt F s i j
def score (D : Ids) (x : Vec) := 1 + traceV D (P F s x)
theorem energy (a : D.Nodup) (b : Distinct F s D) :
    total (checks F s) (fun x => score F s D x * score F s D x) =
      (1 + (D.length : Int)) * (checks F s).length := by
  let f (i : Nat) (x : Vec) := sg (P F s x i)
  let L := checks F s
  have zero (i : Nat) (hi : i ∈ D) : total L (f i) = 0 :=
    balance (space F s) (f:=fun x => P F s x i) (by intro x y; rw [linP]; rfl) (b.live i hi)
  have cross (i : Nat) (hi : i ∈ D) (j : Nat) (hj : j ∈ D) (e : j ≠ i) :
      total L (fun x => f i x * f j x) = 0 := by
    simp only [f,← sgx]
    apply balance (space F s) (f:=fun x => P F s x i ^^ P F s x j)
    · intro x y; rw [linP]; simp [plus,Bool.xor_left_comm]
    apply Classical.byContradiction
    intro h
    apply b.diff i hi j hj (Ne.symm e)
    intro x hx
    have t := Bool.eq_false_iff.mpr (show (P F s x i ^^ P F s x j) ≠ true from fun r => h ⟨x,hx,r⟩)
    simpa using t
  have q (i : Nat) (hi : i ∈ D) :
      total L (fun x => f i x * score F s D x) = L.length := by
    unfold score traceV
    simp only [Int.mul_add,Int.mul_one,← tscale,tadd,zero i hi,Int.zero_add]
    rw [swapS L D (fun x j => f i x * f j x), single a hi _ (cross i hi)]
    rw [te (g:=fun _ => 1) (by intro x _; unfold f; cases P F s x i <;> decide),tconst,Int.mul_one]
  have q0 : total L (score F s D) = L.length := by
    unfold score traceV
    rw [tadd,tconst,swapS L D (fun x i => f i x),te zero,tconst]; omega
  have ee (x : Vec) : score F s D x * score F s D x =
      score F s D x + total D (fun i => f i x * score F s D x) := by
    rw [trscale]; unfold score; rw [Int.add_mul,Int.one_mul]; rfl
  rw [te (fun x _ => ee x),tadd,q0,swapS L D (fun x i => f i x * score F s D x),te q,tconst]
  simp [L,Int.add_mul]
theorem oneTerm {α : Type} {L : List α} (_d : L.Nodup) {x : α} (hx : x ∈ L) (f : α → Int)
    (h : ∀ y ∈ L, 0 ≤ f y) : f x ≤ total L f := by
  classical
  rw [tp (List.perm_cons_erase hx),tc]
  have e := tle (l:=L.erase x) (f:=fun _ => 0) (g:=f) (fun y hy => h y (List.erase_subset hy))
  rw [tconst] at e; omega
theorem sq (a : Int) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  simpa [Int.neg_mul,Int.mul_neg] using Int.mul_nonneg (show 0 ≤ -a by omega) (show 0 ≤ -a by omega)
theorem score0 (D : Ids) : score F s D z = 1 + D.length := by
  unfold score traceV
  simp [z,sg,tconst]
theorem boundSep (a : D.Nodup) (b : Distinct F s D) : D.length + 1 ≤ 2^h F s := by
  have e := oneTerm (space F s).nd (space F s).zero (fun x => score F s D x * score F s D x) (fun _ _ => sq _)
  rw [energy F s a b,score0,dim] at e
  have t := Int.le_of_mul_le_mul_left e (by omega)
  omega
theorem higher {i : Nat} (hi : i ∈ F.V) (g : ¬active F s i) :
    ∃ a, h F (put s i a) = h F s + 1 := by
  obtain ⟨a,t⟩ := winner F s hi
  have e : s i ≠ a := by rintro rfl; rw [putSelf] at t; contradiction
  have q := drops F _ hi t (s i) (by simpa [put] using e)
  rw [overwrite,putSelf] at q
  exact ⟨_,q.symm⟩
theorem near {i : Nat} (hi : i ∈ F.V) (a : Axis) : h F s ≤ h F (put s i a) + 1 := by
  obtain ⟨u,k,t⟩ := triad F s hi
  have e := t (s i); rw [putSelf] at e
  rw [t]; split at e <;> split <;> omega
theorem withinT (d : D.Nodup) {b : Basis} (m : s ∈ axes D b) {i : Nat} (hi : i ∈ D) (a : Axis) :
    put s i a ∈ axes D b := by
  apply (fixed b d).mpr
  intro j hj
  have e : j ≠ i := by rintro rfl; contradiction
  simp [put,e,(fixed b d).mp m _ hj]
theorem tripleSplit (b : Basis) (k : Nat) (d : D.Nodup) (sub : D ⊆ F.V)
    (ex : ∃ t ∈ axes D b, k ≤ h F t) (pk : 0 < k) (big : 2^k ≤ D.length) :
    ∃ i ∈ D, ∀ a, ∃ t ∈ axes D b, t i = a ∧ k ≤ h F t := by
  obtain ⟨u,hu,g⟩ := ex
  have pos : 2 ≤ D.length := Nat.le_trans (Nat.pow_le_pow_right (n:=2) (i:=1) (by decide) pk) big
  by_cases e : ∃ t ∈ axes D b, k < h F t
  · obtain ⟨t,ht,z⟩ := e
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil (l:=D) (by rintro rfl; simp at pos)
    exact ⟨i,hi,fun a => ⟨_,withinT t d ht hi a,by simp [put],by have := near F t (sub hi) a; omega⟩⟩
  have cap (t : Basis) (ht : t ∈ axes D b) : h F t ≤ k := Nat.le_of_not_gt (fun p => e ⟨_,ht,p⟩)
  have ku : h F u = k := Nat.le_antisymm (cap _ hu) g
  have live (i : Nat) (hi : i ∈ D) : active F u i := by
    apply Classical.byContradiction; intro w
    obtain ⟨a,ha⟩ := higher F u (sub hi) w
    have := cap _ (withinT u d hu hi a); omega
  obtain ⟨i,hi,j,hj,ne,pa⟩ : ∃ i ∈ D, ∃ j ∈ D, i ≠ j ∧ parallelAt F u i j := by
    apply Classical.byContradiction
    intro p
    have t := boundSep F u d ⟨live,fun i hi j hj ne g => p ⟨_,hi,_,hj,ne,g⟩⟩
    rw [ku] at t; omega
  refine ⟨i,hi,fun a => ?_⟩
  by_cases l : a = u i
  · exact ⟨u,hu,l.symm,g⟩
  have q : ¬active F (put u i a) j := by
    rintro ⟨x,hx,z⟩
    obtain ⟨p,r⟩ := (changes F u (sub hi) (live i hi) a l).mp hx
    rw [(stay F u a (Ne.symm ne) x).2,← pa x p,r] at z
    contradiction
  obtain ⟨t,ht⟩ := higher F _ (sub hj) q
  have y := drops F u (sub hi) (live i hi) a l
  exact ⟨_,withinT _ d (withinT u d hu hi a) hj t,by simp [put,ne],by omega⟩
theorem manyFace (F : Frame) (b : Basis) (D : Ids) (k : Nat) (pk : 0 < k)
    (d : D.Nodup) (sub : D ⊆ F.V) (ex : ∃ t ∈ axes D b, k ≤ h F t) :
    (3:Int)^(D.length+1-2^k) ≤ weightT F D b (fun j => if k ≤ j then 1 else 0) := by
  by_cases c : 2^k ≤ D.length
  · obtain ⟨i,hi,t⟩ := tripleSplit F b k d sub ex pk c
    have e (a : Axis) : ∃ u ∈ axes (D.erase i) (put b i a), k ≤ h F u := by
      obtain ⟨u,hu,ha,g⟩ := t a
      refine ⟨u,(fixed _ (d.erase i)).mpr ?_,g⟩
      intro j hj
      by_cases l : j=i
      · subst j; simp [put,ha]
      rw [List.mem_erase_of_ne l] at hj
      simp [put,l,(fixed _ d).mp hu _ hj]
    have u (a : Axis) := manyFace F (put b i a) _ k pk (d.erase i)
      (fun _ g => sub (List.erase_subset g)) (e a)
    rw [splitT _ _ d hi,show D.length+1-2^k = ((D.erase i).length+1-2^k)+1 by
      have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega,Int.pow_succ]
    have := u .X; have := u .Y; have := u .Z; omega
  obtain ⟨t,ht,u⟩ := ex
  rw [Nat.sub_eq_zero_of_le (by omega : D.length + 1 ≤ 2^k),Int.pow_zero]
  have l := oneTerm (ndT b d) ht (fun x => if k ≤ h F x then 1 else 0)
    (by intro y _; split <;> omega)
  rw [ite_eq_left u] at l
  exact l
termination_by D.length
decreasing_by have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega
end StabilizerRigidity
