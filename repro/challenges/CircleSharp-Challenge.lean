import GraphStateRigidity.Solution
/-! Statement file for the companion project circle-sharp (two declarations). -/
open InterlaceDesert GraphStateRigidity
namespace CircleSharp
theorem circle_sharp_seven : ∃ G : Graph, n G = 7 ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G := by sorry
theorem circle_sharp_all (m : Nat) (hm : 7 ≤ m) :
    ∃ G : Graph, n G = m ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G := by sorry
end CircleSharp
