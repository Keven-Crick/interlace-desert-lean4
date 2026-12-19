module
public import NineCeiling.Nine.Values9_0
public import NineCeiling.Nine.Values9_1
public import StabilizerRigidity.Eleven
@[expose] public section
namespace NineCeiling
open InterlaceDesert StabilizerRigidity StabilizerHalfLaw
set_option maxHeartbeats 12000000
set_option maxRecDepth 16000
/-- A nine-vertex graph attaining 9432 free settings (rows [102, 381, 275, 146, 46, 83, 163, 328, 134]). -/
def A9 (x : Vec) : Vec
  | 0 => x 1 ^^ x 2 ^^ x 5 ^^ x 6
  | 1 => x 0 ^^ x 2 ^^ x 3 ^^ x 4 ^^ x 5 ^^ x 6 ^^ x 8
  | 2 => x 0 ^^ x 1 ^^ x 4 ^^ x 8
  | 3 => x 1 ^^ x 4 ^^ x 7
  | 4 => x 1 ^^ x 2 ^^ x 3 ^^ x 5
  | 5 => x 0 ^^ x 1 ^^ x 4 ^^ x 6
  | 6 => x 0 ^^ x 1 ^^ x 5 ^^ x 7
  | 7 => x 3 ^^ x 6 ^^ x 8
  | 8 => x 1 ^^ x 2 ^^ x 7
  | _ => false
theorem lin9 (x y : Vec) : A9 (x ⊕ᵥ y) = A9 x ⊕ᵥ A9 y := by
  funext i
  match i with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | _+9 =>
    simp only [A9,plus]
    all_goals repeat' first | rfl | apply linMix
def g9 : Graph where
  V := [0,1,2,3,4,5,6,7,8]
  nd := by decide
  A := A9
  linear := lin9
  alt := alternating _ (by decide) _ lin9 (by decide +kernel) (by decide +kernel)
theorem fits9 : Fits g9 g9.V (unpack9 635825314003061518039654) := by
  have e : (List.range 9).all (fun i => (List.range 9).all fun j =>
    edge g9 (ix g9.V i) (ix g9.V j) == unpack9 635825314003061518039654 i j) = true := by decide +kernel
  simp only [List.all_eq_true,List.mem_range,beq_iff_eq] at e
  exact fun i j hi hj => e i hi j hj
theorem nineValue : Q0 (graphF g9) = 9432 :=
  Nv9_635825314003061518039654 g9 g9.V ⟨g9.nd,fun _ h => h⟩ rfl fits9
end NineCeiling
