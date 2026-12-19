module
public import StabilizerRigidity.ProofBits
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
theorem alternating (D : Ids) (d : D.Nodup) (A : Vec → Vec) (lin : ∀ x y, A (x ⊕ᵥ y) = A x ⊕ᵥ A y)
    (a : D.all (fun i => !(A (unitV i) i)) = true)
    (b : D.all (fun i => D.all (fun j => A (unitV i) j == A (unitV j) i)) = true)
    (x : Vec) (h : Supported D x) : dot D x (A x) = false := by
  simp at a b
  have e (i : Nat) (hi : i ∈ D) (y : Vec) (hy : Supported D y) : A y i = dot D y (A (unitV i)) := by
    suffices ∀ t : Ids, t ⊆ D → ∀ z ∈ cube t, A z i = dot D z (A (unitV i)) from this D (fun _ u => u) _ ((memC d).mpr hy)
    intro t
    induction t with
    | nil =>
      have az : A z = z := by simpa using lin z z
      simp [cube,az,show dot D z (A (unitV i)) = false from dz (by simp [z]),z]
    | cons j t ih =>
      intro u w hw
      specialize ih (fun _ g => u (by simp [g]))
      rw [cube,List.mem_append,List.mem_map] at hw
      rcases hw with g|⟨r,g,rfl⟩
      · exact ih _ g
      have hj := u (show j ∈ j::t by simp)
      simp [lin,plus,dp,du d hj,b j hj i hi,ih _ g]
  suffices ∀ t : Ids, t ⊆ D → ∀ y ∈ cube t, dot D y (A y) = false from this D (fun _ g => g) _ ((memC d).mpr h)
  intro t
  induction t with
  | nil => simp [cube,show dot D z (A z) = false from dz (by simp [z])]
  | cons i t ih =>
    intro u y hy
    have sub : t ⊆ D := fun _ g => u (by simp [g])
    rw [cube,List.mem_append,List.mem_map] at hy
    rcases hy with g|⟨w,g,rfl⟩
    · exact ih sub _ g
    have hi := u (show i ∈ i::t by simp)
    have hs (l : Ids) (y : Vec) (t : y ∈ cube l) : Supported l y := by
      induction l generalizing y with
      | nil => simp [cube] at t; rw [t]; exact sz _
      | cons j l ih =>
        rw [cube,List.mem_append,List.mem_map] at t
        rcases t with t|⟨w,t,rfl⟩
        · exact (ih _ t).mono (by simp)
        exact (su (by simp)).add ((ih _ t).mono (by simp))
    simp [lin,dp,dp',du d hi,a i hi,ih sub w g,e i hi w ((hs t w g).mono sub)]
def A11 (x : Vec) : Vec
| 0 => x 4 ^^ x 5 ^^ x 6 ^^ x 7 ^^ x 10
| 1 => x 5 ^^ x 6 ^^ x 8 ^^ x 9 ^^ x 10
| 2 => x 6 ^^ x 7 ^^ x 8 ^^ x 9
| 3 => x 4 ^^ x 5 ^^ x 6 ^^ x 8
| 4 => x 0 ^^ x 3 ^^ x 7 ^^ x 8 ^^ x 10
| 5 => x 0 ^^ x 1 ^^ x 3 ^^ x 6 ^^ x 8
| 6 => x 0 ^^ x 1 ^^ x 2 ^^ x 3 ^^ x 5 ^^ x 7 ^^ x 9
| 7 => x 0 ^^ x 2 ^^ x 4 ^^ x 6 ^^ x 10
| 8 => x 1 ^^ x 2 ^^ x 3 ^^ x 4 ^^ x 5 ^^ x 9 ^^ x 10
| 9 => x 1 ^^ x 2 ^^ x 6 ^^ x 8 ^^ x 10
| 10 => x 0 ^^ x 1 ^^ x 4 ^^ x 7 ^^ x 8 ^^ x 9
| _ => false
set_option maxRecDepth 16000
set_option maxHeartbeats 8000000

theorem linMix {u v x y a b : Bool} (p : u = (x ^^ y)) (q : v = (a ^^ b)) :
    (u ^^ v) = ((x ^^ a) ^^ (y ^^ b)) := by rw [p,q]; simp [Bool.xor_left_comm]
theorem linear11 (x y : Vec) : A11 (x ⊕ᵥ y) = A11 x ⊕ᵥ A11 y := by
  funext i
  match i with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | _+11 =>
    simp only [A11,plus]
    all_goals repeat' first | rfl | apply linMix
def eleven : Graph where
  V := [0,1,2,3,4,5,6,7,8,9,10]
  nd := by decide
  A := A11
  linear := linear11
  alt := alternating _ (by decide) _ linear11 (by decide +kernel) (by decide +kernel)
def four : Ids := [0,1,2,3]
theorem four11 : nul eleven (mask four) = 4 := by
  have a : four.Nodup := by decide
  have d : four ⊆ eleven.V := by intro i h; simp [four] at h; simp [eleven]; omega
  have e (x : Vec) : x ∈ ker eleven (mask four) ↔ Supported four x := by
    rw [mk]
    constructor
    · rintro ⟨h,t⟩ i hi
      by_cases u : i ∈ eleven.V
      · simpa [err,diagMask a,hi] using t i u
      exact h i u
    intro h
    refine ⟨h.mono d,fun i _ => ?_⟩
    by_cases u : i ∈ four
    · simp only [err,diagMask a,decide_eq_true u,↓reduceIte]
      simp [four] at u
      rcases u with rfl|rfl|rfl|rfl <;> simp [eleven,A11,h _ (by decide : 4 ∉ four),
        h _ (by decide : 5 ∉ four),h _ (by decide : 6 ∉ four),h _ (by decide : 7 ∉ four),
        h _ (by decide : 8 ∉ four),h _ (by decide : 9 ∉ four),h _ (by decide : 10 ∉ four)]
    simp [err,diagMask a,u,h i u]
  have p := neqperm (sk eleven (mask four)).nd (ndC a) (by intro x; rw [e,memC a])
  rw [nul,p.length_eq,lenC,Nat.log2_two_pow]
  rfl
end StabilizerRigidity
