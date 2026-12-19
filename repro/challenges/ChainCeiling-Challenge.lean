import StabilizerRigidity.Solution
import InterlaceDesert.Solution
/-! Statement file for the companion project chain-ceiling (six declarations); the definition `b` is copied verbatim
from `ChainCeiling/Basic.lean`. -/
open InterlaceDesert StabilizerRigidity
namespace ChainCeiling
/-- The bound sequence started at order `n0` with value `M`: it equals `M` up to order `n0`,
then grows by `41 * 2^(k-7)` from order `k` to order `k+1` up to order `15`, then doubles. -/
def b (n0 : Nat) (M : Int) : Nat → Int
  | 0 => M
  | k+1 => if k + 1 ≤ n0 then M else if k + 1 ≤ 15 then b n0 M k + 41 * 2^(k-7) else 2 * b n0 M k
theorem chain_ceiling (n0 : Nat) (M : Int) (h7 : 7 ≤ n0) (h15 : n0 ≤ 15) (hM : 0 ≤ M)
    (hr : 128 * M ≤ 41 * 2^n0)
    (base : ∀ G : Graph, n G = n0 → High G 4 → c G 0 ≤ M) :
    ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ b n0 M 15 * 2^(n G) := by sorry
theorem ceiling_from_seven : ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ 10487 * 2^(n G) := by sorry
theorem ceiling_from_eleven (base : ∀ G : Graph, n G = 11 → High G 4 → c G 0 ≤ 604) :
    ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ 10444 * 2^(n G) := by sorry
theorem ceiling_from_twelve (base : ∀ G : Graph, n G = 12 → High G 4 → c G 0 ≤ 1208) :
    ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ 10392 * 2^(n G) := by sorry
theorem base_eleven_tight : ¬ (∀ G : Graph, n G = 11 → High G 4 → c G 0 ≤ 603) := by sorry
theorem witness_in_bracket : ∃ G : Graph, n G = 11 ∧ High G 4 ∧
    9664 * 2^(n G) ≤ 32768 * c G 0 ∧ 32768 * c G 0 ≤ 10444 * 2^(n G) := by sorry
end ChainCeiling
