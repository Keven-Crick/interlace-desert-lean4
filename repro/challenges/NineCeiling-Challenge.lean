import StabilizerHalfLaw.Search
import StabilizerRigidity.Projection
import StabilizerRigidity.Eleven
/-! Statement file for the companion project nine-ceiling (seven declarations). The witness graph `g9` (with `A9`,
`lin9`) is copied verbatim from `NineCeiling/Witness.lean`. -/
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
theorem nineValue : Q0 (graphF g9) = 9432 := by sorry
theorem graph_nine (G : Graph) (hn : n G = 9) : Q0 (graphF G) ≤ 9432 := by sorry
theorem scaled_nine (F : Frame) (h : 9 ≤ F.V.length) :
    Q0 F ≤ 9432*3^(F.V.length-9) := by sorry
theorem nine_law (F : Frame) (h : 9 ≤ F.V.length) :
    19683*Q0 F ≤ 9432*3^F.V.length ∧ 2187*Q0 F ≤ 1048*3^F.V.length := by sorry
theorem nine_sharp : (∀ F : Frame, F.V.length = 9 → Q0 F ≤ 9432) ∧
    ∃ F : Frame, F.V.length = 9 ∧ Q0 F = 9432 := by sorry
theorem nine_not_lower : ¬ ∀ F : Frame, F.V.length = 9 → Q0 F ≤ 9431 := by sorry
theorem graph_eight_again (G : Graph) (hn : n G = 8) : Q0 (graphF G) ≤ 3256 := by sorry
end NineCeiling
