module
public import StabilizerHalfLaw.Search
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
def wt (F : Frame) (x : Vec) := (F.V.filter fun i => F.X x i || F.Z x i).length
def weights (F : Frame) := (cube F.V).map (wt F)
def enumerator (F : Frame) (k : Nat) := ((weights F).filter (· == k)).length
def distanceFour (F : Frame) := 4 ∈ weights F ∧ ∀ k ∈ weights F, k ≠ 0 → 4 ≤ k
set_option maxHeartbeats 12000000
set_option maxRecDepth 16000
def A0 (x : Vec) : Vec
  | 0 => x 1 ^^ x 2 ^^ x 3 ^^ x 5 ^^ x 7
  | 1 => x 0 ^^ x 2 ^^ x 6
  | 2 => x 0 ^^ x 1 ^^ x 3 ^^ x 4
  | 3 => x 0 ^^ x 2 ^^ x 4 ^^ x 7
  | 4 => x 2 ^^ x 3 ^^ x 5
  | 5 => x 0 ^^ x 4 ^^ x 6
  | 6 => x 1 ^^ x 5 ^^ x 7
  | 7 => x 0 ^^ x 3 ^^ x 6
  | _ => false
theorem lin0 (x y : Vec) : A0 (x ⊕ᵥ y) = A0 x ⊕ᵥ A0 y := by
  funext i
  match i with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | _+8 =>
    simp only [A0,plus]
    all_goals repeat' first | rfl | apply linMix
def g0 : Graph where
  V := [0,1,2,3,4,5,6,7]
  nd := by decide
  A := A0
  linear := lin0
  alt := alternating _ (by decide) _ lin0 (by decide +kernel) (by decide +kernel)
theorem fits0 : Fits g0 g0.V (unpack 5305892562917868974) := by
  have e : (List.range 8).all (fun i => (List.range 8).all fun j =>
    edge g0 (ix g0.V i) (ix g0.V j) == unpack 5305892562917868974 i j) = true := by decide +kernel
  simp only [List.all_eq_true,List.mem_range,beq_iff_eq] at e
  exact fun i j hi hj => e i hi j hj
def w0 : List Nat := [0, 4, 4, 6, 4, 4, 6, 6, 4, 6, 6, 6, 6, 4, 8, 6, 5, 5, 7, 7, 5, 5, 5, 7, 5, 5, 5, 5, 5, 5, 5, 7, 5, 5, 7, 5, 5, 5, 5, 5, 5, 7, 5, 5, 5, 7, 5, 7, 4, 6, 4, 6, 8, 6, 6, 6, 6, 8, 4, 6, 8, 6, 6, 6, 4, 4, 6, 6, 4, 8, 6, 8, 6, 4, 6, 4, 4, 6, 6, 6, 5, 5, 5, 7, 5, 5, 5, 5, 7, 7, 5, 7, 7, 7, 7, 7, 5, 5, 7, 7, 5, 5, 7, 5, 5, 7, 5, 7, 5, 7, 7, 7, 6, 4, 6, 6, 6, 8, 6, 8, 8, 6, 6, 6, 6, 8, 6, 8, 6, 6, 4, 4, 8, 6, 6, 6, 4, 6, 4, 6, 6, 6, 4, 6, 5, 7, 5, 5, 5, 5, 5, 5, 5, 7, 7, 7, 7, 7, 7, 7, 5, 7, 5, 7, 5, 5, 5, 7, 5, 5, 7, 7, 7, 5, 7, 7, 4, 6, 6, 6, 6, 6, 8, 8, 4, 6, 8, 8, 6, 6, 8, 8, 6, 4, 4, 4, 6, 6, 6, 6, 6, 6, 6, 8, 6, 8, 6, 8, 7, 7, 7, 7, 5, 7, 7, 7, 5, 5, 7, 7, 5, 7, 7, 7, 7, 7, 5, 7, 5, 7, 5, 7, 7, 5, 7, 7, 7, 7, 7, 7, 6, 6, 6, 6, 6, 8, 8, 8, 6, 6, 8, 8, 6, 8, 8, 8]
theorem calc0 : weights (graphF g0) = w0 := by decide +kernel
def A1 (x : Vec) : Vec
  | 0 => x 1 ^^ x 2 ^^ x 3 ^^ x 4 ^^ x 5 ^^ x 7
  | 1 => x 0 ^^ x 2 ^^ x 6
  | 2 => x 0 ^^ x 1 ^^ x 3 ^^ x 4
  | 3 => x 0 ^^ x 2 ^^ x 4 ^^ x 7
  | 4 => x 0 ^^ x 2 ^^ x 3 ^^ x 5
  | 5 => x 0 ^^ x 4 ^^ x 6
  | 6 => x 1 ^^ x 5 ^^ x 7
  | 7 => x 0 ^^ x 3 ^^ x 6
  | _ => false
theorem lin1 (x y : Vec) : A1 (x ⊕ᵥ y) = A1 x ⊕ᵥ A1 y := by
  funext i
  match i with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | _+8 =>
    simp only [A1,plus]
    all_goals repeat' first | rfl | apply linMix
def g1 : Graph where
  V := [0,1,2,3,4,5,6,7]
  nd := by decide
  A := A1
  linear := lin1
  alt := alternating _ (by decide) _ lin1 (by decide +kernel) (by decide +kernel)
theorem fits1 : Fits g1 g1.V (unpack 5305892567212836286) := by
  have e : (List.range 8).all (fun i => (List.range 8).all fun j =>
    edge g1 (ix g1.V i) (ix g1.V j) == unpack 5305892567212836286 i j) = true := by decide +kernel
  simp only [List.all_eq_true,List.mem_range,beq_iff_eq] at e
  exact fun i j hi hj => e i hi j hj
def w1 : List Nat := [0, 4, 4, 6, 4, 4, 6, 6, 5, 5, 7, 5, 5, 5, 7, 7, 5, 5, 7, 7, 5, 5, 5, 7, 4, 6, 4, 6, 6, 4, 6, 6, 5, 5, 7, 5, 5, 5, 5, 5, 4, 8, 4, 6, 6, 6, 6, 6, 4, 6, 4, 6, 8, 6, 6, 6, 7, 7, 5, 5, 7, 7, 5, 7, 4, 4, 6, 6, 4, 8, 6, 8, 5, 5, 5, 5, 5, 5, 7, 5, 5, 5, 5, 7, 5, 5, 5, 5, 8, 6, 6, 6, 6, 8, 6, 8, 5, 5, 7, 7, 5, 5, 7, 5, 6, 6, 6, 6, 4, 8, 6, 8, 6, 4, 6, 6, 6, 8, 6, 8, 7, 7, 5, 7, 7, 7, 7, 7, 7, 7, 5, 5, 7, 5, 5, 5, 4, 6, 4, 6, 6, 6, 4, 6, 4, 6, 4, 4, 6, 6, 6, 6, 5, 7, 7, 7, 7, 7, 7, 7, 4, 6, 4, 6, 6, 6, 6, 8, 5, 5, 7, 7, 7, 5, 7, 7, 5, 7, 7, 7, 5, 5, 7, 7, 4, 6, 8, 8, 6, 6, 8, 8, 7, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 8, 6, 8, 6, 8, 6, 6, 6, 6, 6, 8, 8, 8, 5, 5, 7, 7, 5, 7, 7, 7, 6, 6, 4, 6, 6, 8, 6, 8, 7, 5, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 5, 7, 7, 7, 6, 6, 8, 8, 6, 8, 8, 8]
theorem calc1 : weights (graphF g1) = w1 := by decide +kernel
end StabilizerHalfLaw
