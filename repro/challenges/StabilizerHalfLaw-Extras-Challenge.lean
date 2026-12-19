module
public import Init
@[expose] public section
namespace StabilizerHalfLaw
/-- Upper triangle in lexicographic order, with the diagonal set to zero. -/
def adj5 (a : List Nat) (i j : Nat) : Nat :=
  let u := min i j
  let v := max i j
  if i = j then 0 else a.getD (u*(9-u)/2+v-u-1) 0
/-- Laplace expansion along the leading row modulo 3. Negative signs use 2. -/
def det3 (A : Nat → Nat → Nat) : List Nat → List Nat → Nat
  | [], _ => 1
  | i::r, c => (c.zipIdx.map (fun (j,k) =>
    if A i j = 0 then 0 else A i j * (if k%2 = 0 then 1 else 2) *
      det3 A r (c.erase j))).sum % 3
def subsets3 : List Nat → List (List Nat)
  | [] => [[]]
  | i::l => subsets3 l ++ (subsets3 l).map (i :: ·)
def ternaryCount (a : List Nat) :=
  ((subsets3 [0,1,2,3,4]).filter (fun s => det3 (adj5 a) s s != 0)).length
theorem signed_examples :
    [ [2,1,1,1,1,1,1,1,0,0], [1,2,1,1,1,1,1,1,0,0],
      [1,2,2,1,1,1,1,1,0,0], [1,1,2,1,1,1,1,1,1,0],
      [2,1,1,1,1,1,1,1,1,1], [2,1,2,1,2,1,1,1,1,1] ].map ternaryCount =
        [18,19,20,21,25,26] := by sorry
theorem binary_gap (a : List Nat) (l : a.length = 10) (p : ∀ i ∈ a, i < 2) :
    (ternaryCount a ≤ 17 ∨ a = List.replicate 10 1) ∧
    ternaryCount (List.replicate 10 1) = 22 := by sorry
/-- The parameter-one weighted local complementation at 0, restricted to
    distinct vertices other than 0. -/
def weightedLC (A : Nat → Nat → Nat) (i j : Nat) :=
  if i=0 ∨ j=0 ∨ i=j then A i j else (A i j + A i 0 * A 0 j)%3

theorem lc_changes_two_axes :
    ∃ a b : List Nat, a.length = 10 ∧ b.length = 10 ∧
      (∀ t ∈ a, t < 2) ∧ (∀ t ∈ b, t < 2) ∧
      (∀ i < 5, ∀ j < 5, adj5 b i j = weightedLC (adj5 a) i j) ∧
      ternaryCount a = 3 ∧ ternaryCount b = 5 := by sorry
end StabilizerHalfLaw
