module
public import StabilizerRigidity.Masks
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1200000
variable {α : Type} (G : Graph)
theorem readBits (p : α → Bool) (L : List α) (j : Nat) (h : j < L.length) :
    (bits p L).testBit j = p L[j] := by
  induction L generalizing j with
  | nil => simp at h
  | cons x l ih =>
    rw [bits]
    cases j with
    | zero =>
      rw [Nat.testBit_zero,List.getElem_cons_zero]
      cases p x <;> simp <;> omega
    | succ j =>
      rw [Nat.testBit_succ,List.getElem_cons_succ,show (2*bits p l + (if p x then 1 else 0))/2 = bits p l by split <;> omega]
      exact ih _ _
theorem readMeet (p : α → Nat) (L : List α) {m j : Nat} (h : m.testBit j = true) :
    (meet m p L).testBit j = true ↔ ∀ i ∈ L, (p i).testBit j = true := by
  induction L <;> simp [meet,Nat.testBit_and, *]
theorem readJoin (p : α → Nat) (L : List α) (j : Nat) :
    (joinB p L).testBit j = true ↔ ∃ i ∈ L, (p i).testBit j = true := by
  induction L <;> simp [joinB,Nat.testBit_or, *]
theorem readBad (j : Nat) (h : j < (cube G.V).length) :
    (bad G).testBit j = true ↔ ∃ x ∈ ker G (cube G.V)[j], x ≠ z := by
  let s := (cube G.V)[j]
  have b : (2^(2^n G)-1 : Nat).testBit j = true := by rw [Nat.testBit_two_pow_sub_one]; apply decide_eq_true; simpa [n] using h
  have eq (x : Vec) (i : Nat) : (accepts G x i).testBit j = true ↔ err G s x i = false := by
    have u : (singles G i).testBit j = s i := readBits _ _ _ h
    unfold accepts err
    cases g : s i <;> cases x i <;> cases G.A x i <;> simp [Nat.testBit_and,Nat.testBit_xor,b,u,g] <;> simpa [n] using h
  rw [bad,readJoin]
  constructor
  · rintro ⟨x,hx,e⟩
    unfold colBad at e
    split at e
    next m =>
      exact ⟨_,(mk G s x).mpr ⟨(memC G.nd).mp hx,
        fun i hi => (eq x i).mp ((readMeet _ _ b).mp e i hi)⟩,by rintro rfl; simp [z] at m⟩
    simp at e
  rintro ⟨x,t,ne⟩
  obtain ⟨hx,g⟩ := (mk G s x).mp t
  have a : G.V.any x = true := by
    apply Classical.byContradiction
    intro e
    simp at e
    exact ne (funext fun i => by by_cases hi : i ∈ G.V; exact e i hi; exact hx i hi)
  refine ⟨_,(memC G.nd).mpr hx,?_⟩
  rw [colBad,ite_eq_left a,readMeet _ _ b]
  exact fun i hi => (eq x i).mpr (g i hi)
theorem trivialSub {L : List Vec} (a : InterlaceDesert.Sub L) :
    L.length.log2 = 0 ↔ ¬ ∃ x ∈ L, x ≠ z := by
  constructor
  · rintro h ⟨x,hx,ne⟩
    have b : [x,z].Nodup := by simp [ne]
    have c := b.length_le_of_subset (l₂:=L) (by intro u hu; simp at hu; rcases hu with rfl|rfl; assumption; exact a.zero)
    have w := powSub a
    rw [h] at w; simp at c; omega
  intro h
  have t := neqperm a.nd (m:=[z]) (by simp) (by
    intro x
    rw [List.mem_singleton]
    exact ⟨fun g => Classical.byContradiction fun u => h ⟨_,g,u⟩,by rintro rfl; exact a.zero⟩)
  rw [t.length_eq]; rfl
theorem fast (G : Graph) : c G 0 = pop (2^n G) (bad G) := by
  have e : 2^n G = (cube G.V).length := (lenC _).symm
  have a := tconst ((List.range (2^n G)).filter (fun j => !(bad G).testBit j)) 1
  rw [tf,Int.mul_one] at a
  unfold pop; rw [← a]
  apply congrArg List.sum
  apply List.ext_getElem (by simp [e])
  intro j hj h
  have u : j < (cube G.V).length := by simpa using hj
  rw [List.getElem_map,List.getElem_map,List.getElem_range]
  have t : nul G (cube G.V)[j] = 0 ↔ (bad G).testBit j ≠ true :=
    (trivialSub (sk G _)).trans (not_congr (readBad G j u).symm)
  simp [hit,t]
end StabilizerRigidity
