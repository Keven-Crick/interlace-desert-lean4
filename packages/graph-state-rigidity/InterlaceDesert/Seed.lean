module
public import InterlaceDesert.Basic
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000
def g7 : Graph where
  V := [0,1,2,3,4,5,6]
  nd := by decide
  A := sevenA
  linear := by
    intro x y; funext i
    match i with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 | _+7 => simp [sevenA,plus,Bool.xor_left_comm,Bool.xor_comm]
  alt := by
    intro x _
    simp only [dot,sevenA]
    generalize x 0 = a, x 1 = b, x 2 = c, x 3 = d, x 4 = e, x 5 = f, x 6 = g
    revert a b c d e f g
    decide +kernel
def table7 : List Nat := [0, 1, 1, 0, 1, 2, 0, 1, 1, 0, 0, 1, 0, 1, 1, 2, 1, 2, 0, 1, 0, 1, 1, 0, 2, 1, 1, 0, 1, 0, 2, 1, 1, 2, 0, 1, 0, 1, 1, 0, 0, 1, 1, 2, 1, 0, 0, 1, 0, 1, 1, 0, 1, 2, 0, 1, 1, 0, 2, 1, 2, 1, 1, 0, 1, 0, 0, 1, 2, 1, 1, 0, 2, 1, 1, 2, 1, 0, 0, 1, 0, 1, 1, 2, 1, 0, 2, 1, 1, 0, 0, 1, 0, 1, 1, 0, 0, 1, 1, 2, 1, 0, 2, 1, 1, 2, 2, 3, 0, 1, 1, 2, 1, 0, 0, 1, 2, 1, 1, 0, 0, 1, 1, 2, 1, 2, 0, 1]
theorem compute7 : (cube g7.V).map (nul g7) = table7 := by decide +kernel
end InterlaceDesert
namespace InterlaceDesert
theorem base : c g7 0 = 41 ∧ c g7 3 = 1 ∧ ¬High g7 4 := by
  have t (i : Nat) : c g7 i = total table7 (hit i) := by
    rw [← compute7,tm]; rfl
  rw [t,t]
  refine ⟨by decide +kernel,by decide +kernel,?_⟩
  rintro ⟨x,hx,e⟩
  have b := List.mem_map_of_mem (f:=nul g7) ((memC g7.nd).mpr hx)
  rw [compute7] at b
  have u : table7.all (fun i => i < 4) = true := by decide +kernel
  have a := List.all_eq_true.mp u _ b
  simp at a; omega
end InterlaceDesert
