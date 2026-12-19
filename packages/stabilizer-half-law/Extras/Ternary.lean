module
public import Init
@[expose] public section
namespace StabilizerHalfLaw
/-- Upper triangle in lexicographic order, with the diagonal set to zero. -/
def adj5 (a : List Nat) (i j : Nat) : Nat :=
  let u := min i j
  let v := max i j
  if i = j then 0 else a.getD (u*(9-u)/2+v-u-1) 0
/-- Laplace expansion in the first row modulo 3. Negative signs use 2. -/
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


set_option maxRecDepth 8192
set_option maxHeartbeats 4000000
theorem signed_examples :
    [ [2,1,1,1,1,1,1,1,0,0], [1,2,1,1,1,1,1,1,0,0],
      [1,2,2,1,1,1,1,1,0,0], [1,1,2,1,1,1,1,1,1,0],
      [2,1,1,1,1,1,1,1,1,1], [2,1,2,1,2,1,1,1,1,1] ].map ternaryCount =
        [18,19,20,21,25,26] := by decide +kernel


def gate : Nat → List Nat → Bool
  | 0, a => (a == List.replicate 10 1) || decide (ternaryCount a ≤ 17)
  | k+1, a => gate k (0::a) && gate k (1::a)
theorem gate_imp (a b : List Nat) (p : ∀ i ∈ a, i < 2)
    (c : gate a.length b = true) :
    ternaryCount (a.reverse ++ b) ≤ 17 ∨ a.reverse ++ b = List.replicate 10 1 := by
  induction a generalizing b with
  | nil =>
    simp only [List.length_nil,gate,Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at c
    simpa using c.symm
  | cons i t ih =>
    have e := p i (by simp)
    simp only [List.length_cons,gate,Bool.and_eq_true] at c
    simp only [List.reverse_cons,List.append_assoc,List.singleton_append]
    apply ih (i::b) (fun j hj => p j (by simp [hj]))
    rcases (show i = 0 ∨ i = 1 by omega) with rfl|rfl
    · exact c.1
    exact c.2
theorem combine (k : Nat) (a : List Nat)
    (x : gate k (0::a) = true) (y : gate k (1::a) = true) : gate (k+1) a = true := by
  rw [gate,x,y];rfl
theorem leaf0000000 : gate 3 [0, 0, 0, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf1000000 : gate 3 [1, 0, 0, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf0100000 : gate 3 [0, 1, 0, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf1100000 : gate 3 [1, 1, 0, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf0010000 : gate 3 [0, 0, 1, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf1010000 : gate 3 [1, 0, 1, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf0110000 : gate 3 [0, 1, 1, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf1110000 : gate 3 [1, 1, 1, 0, 0, 0, 0] = true := by decide +kernel
theorem leaf0001000 : gate 3 [0, 0, 0, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf1001000 : gate 3 [1, 0, 0, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf0101000 : gate 3 [0, 1, 0, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf1101000 : gate 3 [1, 1, 0, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf0011000 : gate 3 [0, 0, 1, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf1011000 : gate 3 [1, 0, 1, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf0111000 : gate 3 [0, 1, 1, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf1111000 : gate 3 [1, 1, 1, 1, 0, 0, 0] = true := by decide +kernel
theorem leaf0000100 : gate 3 [0, 0, 0, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf1000100 : gate 3 [1, 0, 0, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf0100100 : gate 3 [0, 1, 0, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf1100100 : gate 3 [1, 1, 0, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf0010100 : gate 3 [0, 0, 1, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf1010100 : gate 3 [1, 0, 1, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf0110100 : gate 3 [0, 1, 1, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf1110100 : gate 3 [1, 1, 1, 0, 1, 0, 0] = true := by decide +kernel
theorem leaf0001100 : gate 3 [0, 0, 0, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf1001100 : gate 3 [1, 0, 0, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf0101100 : gate 3 [0, 1, 0, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf1101100 : gate 3 [1, 1, 0, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf0011100 : gate 3 [0, 0, 1, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf1011100 : gate 3 [1, 0, 1, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf0111100 : gate 3 [0, 1, 1, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf1111100 : gate 3 [1, 1, 1, 1, 1, 0, 0] = true := by decide +kernel
theorem leaf0000010 : gate 3 [0, 0, 0, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf1000010 : gate 3 [1, 0, 0, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf0100010 : gate 3 [0, 1, 0, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf1100010 : gate 3 [1, 1, 0, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf0010010 : gate 3 [0, 0, 1, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf1010010 : gate 3 [1, 0, 1, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf0110010 : gate 3 [0, 1, 1, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf1110010 : gate 3 [1, 1, 1, 0, 0, 1, 0] = true := by decide +kernel
theorem leaf0001010 : gate 3 [0, 0, 0, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf1001010 : gate 3 [1, 0, 0, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf0101010 : gate 3 [0, 1, 0, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf1101010 : gate 3 [1, 1, 0, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf0011010 : gate 3 [0, 0, 1, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf1011010 : gate 3 [1, 0, 1, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf0111010 : gate 3 [0, 1, 1, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf1111010 : gate 3 [1, 1, 1, 1, 0, 1, 0] = true := by decide +kernel
theorem leaf0000110 : gate 3 [0, 0, 0, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf1000110 : gate 3 [1, 0, 0, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf0100110 : gate 3 [0, 1, 0, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf1100110 : gate 3 [1, 1, 0, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf0010110 : gate 3 [0, 0, 1, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf1010110 : gate 3 [1, 0, 1, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf0110110 : gate 3 [0, 1, 1, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf1110110 : gate 3 [1, 1, 1, 0, 1, 1, 0] = true := by decide +kernel
theorem leaf0001110 : gate 3 [0, 0, 0, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf1001110 : gate 3 [1, 0, 0, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf0101110 : gate 3 [0, 1, 0, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf1101110 : gate 3 [1, 1, 0, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf0011110 : gate 3 [0, 0, 1, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf1011110 : gate 3 [1, 0, 1, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf0111110 : gate 3 [0, 1, 1, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf1111110 : gate 3 [1, 1, 1, 1, 1, 1, 0] = true := by decide +kernel
theorem leaf0000001 : gate 3 [0, 0, 0, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf1000001 : gate 3 [1, 0, 0, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf0100001 : gate 3 [0, 1, 0, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf1100001 : gate 3 [1, 1, 0, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf0010001 : gate 3 [0, 0, 1, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf1010001 : gate 3 [1, 0, 1, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf0110001 : gate 3 [0, 1, 1, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf1110001 : gate 3 [1, 1, 1, 0, 0, 0, 1] = true := by decide +kernel
theorem leaf0001001 : gate 3 [0, 0, 0, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf1001001 : gate 3 [1, 0, 0, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf0101001 : gate 3 [0, 1, 0, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf1101001 : gate 3 [1, 1, 0, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf0011001 : gate 3 [0, 0, 1, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf1011001 : gate 3 [1, 0, 1, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf0111001 : gate 3 [0, 1, 1, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf1111001 : gate 3 [1, 1, 1, 1, 0, 0, 1] = true := by decide +kernel
theorem leaf0000101 : gate 3 [0, 0, 0, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf1000101 : gate 3 [1, 0, 0, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf0100101 : gate 3 [0, 1, 0, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf1100101 : gate 3 [1, 1, 0, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf0010101 : gate 3 [0, 0, 1, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf1010101 : gate 3 [1, 0, 1, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf0110101 : gate 3 [0, 1, 1, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf1110101 : gate 3 [1, 1, 1, 0, 1, 0, 1] = true := by decide +kernel
theorem leaf0001101 : gate 3 [0, 0, 0, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf1001101 : gate 3 [1, 0, 0, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf0101101 : gate 3 [0, 1, 0, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf1101101 : gate 3 [1, 1, 0, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf0011101 : gate 3 [0, 0, 1, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf1011101 : gate 3 [1, 0, 1, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf0111101 : gate 3 [0, 1, 1, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf1111101 : gate 3 [1, 1, 1, 1, 1, 0, 1] = true := by decide +kernel
theorem leaf0000011 : gate 3 [0, 0, 0, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf1000011 : gate 3 [1, 0, 0, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf0100011 : gate 3 [0, 1, 0, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf1100011 : gate 3 [1, 1, 0, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf0010011 : gate 3 [0, 0, 1, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf1010011 : gate 3 [1, 0, 1, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf0110011 : gate 3 [0, 1, 1, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf1110011 : gate 3 [1, 1, 1, 0, 0, 1, 1] = true := by decide +kernel
theorem leaf0001011 : gate 3 [0, 0, 0, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf1001011 : gate 3 [1, 0, 0, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf0101011 : gate 3 [0, 1, 0, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf1101011 : gate 3 [1, 1, 0, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf0011011 : gate 3 [0, 0, 1, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf1011011 : gate 3 [1, 0, 1, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf0111011 : gate 3 [0, 1, 1, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf1111011 : gate 3 [1, 1, 1, 1, 0, 1, 1] = true := by decide +kernel
theorem leaf0000111 : gate 3 [0, 0, 0, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf1000111 : gate 3 [1, 0, 0, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf0100111 : gate 3 [0, 1, 0, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf1100111 : gate 3 [1, 1, 0, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf0010111 : gate 3 [0, 0, 1, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf1010111 : gate 3 [1, 0, 1, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf0110111 : gate 3 [0, 1, 1, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf1110111 : gate 3 [1, 1, 1, 0, 1, 1, 1] = true := by decide +kernel
theorem leaf0001111 : gate 3 [0, 0, 0, 1, 1, 1, 1] = true := by decide +kernel
theorem leaf1001111 : gate 3 [1, 0, 0, 1, 1, 1, 1] = true := by decide +kernel
theorem leaf0101111 : gate 3 [0, 1, 0, 1, 1, 1, 1] = true := by decide +kernel
theorem leaf1101111 : gate 3 [1, 1, 0, 1, 1, 1, 1] = true := by decide +kernel
theorem leaf0011111 : gate 3 [0, 0, 1, 1, 1, 1, 1] = true := by decide +kernel
theorem leaf1011111 : gate 3 [1, 0, 1, 1, 1, 1, 1] = true := by decide +kernel
theorem leaf0111111 : gate 3 [0, 1, 1, 1, 1, 1, 1] = true := by decide +kernel
theorem leaf1111111 : gate 3 [1, 1, 1, 1, 1, 1, 1] = true := by decide +kernel
theorem allWords : gate 10 [] = true :=
  (combine 9 [] (combine 8 [0] (combine 7 [0, 0] (combine 6 [0, 0, 0] (combine 5 [0, 0, 0, 0] (combine 4 [0, 0, 0, 0, 0] (combine 3 [0, 0, 0, 0, 0, 0] leaf0000000 leaf1000000) (combine 3 [1, 0, 0, 0, 0, 0] leaf0100000 leaf1100000)) (combine 4 [1, 0, 0, 0, 0] (combine 3 [0, 1, 0, 0, 0, 0] leaf0010000 leaf1010000) (combine 3 [1, 1, 0, 0, 0, 0] leaf0110000 leaf1110000))) (combine 5 [1, 0, 0, 0] (combine 4 [0, 1, 0, 0, 0] (combine 3 [0, 0, 1, 0, 0, 0] leaf0001000 leaf1001000) (combine 3 [1, 0, 1, 0, 0, 0] leaf0101000 leaf1101000)) (combine 4 [1, 1, 0, 0, 0] (combine 3 [0, 1, 1, 0, 0, 0] leaf0011000 leaf1011000) (combine 3 [1, 1, 1, 0, 0, 0] leaf0111000 leaf1111000)))) (combine 6 [1, 0, 0] (combine 5 [0, 1, 0, 0] (combine 4 [0, 0, 1, 0, 0] (combine 3 [0, 0, 0, 1, 0, 0] leaf0000100 leaf1000100) (combine 3 [1, 0, 0, 1, 0, 0] leaf0100100 leaf1100100)) (combine 4 [1, 0, 1, 0, 0] (combine 3 [0, 1, 0, 1, 0, 0] leaf0010100 leaf1010100) (combine 3 [1, 1, 0, 1, 0, 0] leaf0110100 leaf1110100))) (combine 5 [1, 1, 0, 0] (combine 4 [0, 1, 1, 0, 0] (combine 3 [0, 0, 1, 1, 0, 0] leaf0001100 leaf1001100) (combine 3 [1, 0, 1, 1, 0, 0] leaf0101100 leaf1101100)) (combine 4 [1, 1, 1, 0, 0] (combine 3 [0, 1, 1, 1, 0, 0] leaf0011100 leaf1011100) (combine 3 [1, 1, 1, 1, 0, 0] leaf0111100 leaf1111100))))) (combine 7 [1, 0] (combine 6 [0, 1, 0] (combine 5 [0, 0, 1, 0] (combine 4 [0, 0, 0, 1, 0] (combine 3 [0, 0, 0, 0, 1, 0] leaf0000010 leaf1000010) (combine 3 [1, 0, 0, 0, 1, 0] leaf0100010 leaf1100010)) (combine 4 [1, 0, 0, 1, 0] (combine 3 [0, 1, 0, 0, 1, 0] leaf0010010 leaf1010010) (combine 3 [1, 1, 0, 0, 1, 0] leaf0110010 leaf1110010))) (combine 5 [1, 0, 1, 0] (combine 4 [0, 1, 0, 1, 0] (combine 3 [0, 0, 1, 0, 1, 0] leaf0001010 leaf1001010) (combine 3 [1, 0, 1, 0, 1, 0] leaf0101010 leaf1101010)) (combine 4 [1, 1, 0, 1, 0] (combine 3 [0, 1, 1, 0, 1, 0] leaf0011010 leaf1011010) (combine 3 [1, 1, 1, 0, 1, 0] leaf0111010 leaf1111010)))) (combine 6 [1, 1, 0] (combine 5 [0, 1, 1, 0] (combine 4 [0, 0, 1, 1, 0] (combine 3 [0, 0, 0, 1, 1, 0] leaf0000110 leaf1000110) (combine 3 [1, 0, 0, 1, 1, 0] leaf0100110 leaf1100110)) (combine 4 [1, 0, 1, 1, 0] (combine 3 [0, 1, 0, 1, 1, 0] leaf0010110 leaf1010110) (combine 3 [1, 1, 0, 1, 1, 0] leaf0110110 leaf1110110))) (combine 5 [1, 1, 1, 0] (combine 4 [0, 1, 1, 1, 0] (combine 3 [0, 0, 1, 1, 1, 0] leaf0001110 leaf1001110) (combine 3 [1, 0, 1, 1, 1, 0] leaf0101110 leaf1101110)) (combine 4 [1, 1, 1, 1, 0] (combine 3 [0, 1, 1, 1, 1, 0] leaf0011110 leaf1011110) (combine 3 [1, 1, 1, 1, 1, 0] leaf0111110 leaf1111110)))))) (combine 8 [1] (combine 7 [0, 1] (combine 6 [0, 0, 1] (combine 5 [0, 0, 0, 1] (combine 4 [0, 0, 0, 0, 1] (combine 3 [0, 0, 0, 0, 0, 1] leaf0000001 leaf1000001) (combine 3 [1, 0, 0, 0, 0, 1] leaf0100001 leaf1100001)) (combine 4 [1, 0, 0, 0, 1] (combine 3 [0, 1, 0, 0, 0, 1] leaf0010001 leaf1010001) (combine 3 [1, 1, 0, 0, 0, 1] leaf0110001 leaf1110001))) (combine 5 [1, 0, 0, 1] (combine 4 [0, 1, 0, 0, 1] (combine 3 [0, 0, 1, 0, 0, 1] leaf0001001 leaf1001001) (combine 3 [1, 0, 1, 0, 0, 1] leaf0101001 leaf1101001)) (combine 4 [1, 1, 0, 0, 1] (combine 3 [0, 1, 1, 0, 0, 1] leaf0011001 leaf1011001) (combine 3 [1, 1, 1, 0, 0, 1] leaf0111001 leaf1111001)))) (combine 6 [1, 0, 1] (combine 5 [0, 1, 0, 1] (combine 4 [0, 0, 1, 0, 1] (combine 3 [0, 0, 0, 1, 0, 1] leaf0000101 leaf1000101) (combine 3 [1, 0, 0, 1, 0, 1] leaf0100101 leaf1100101)) (combine 4 [1, 0, 1, 0, 1] (combine 3 [0, 1, 0, 1, 0, 1] leaf0010101 leaf1010101) (combine 3 [1, 1, 0, 1, 0, 1] leaf0110101 leaf1110101))) (combine 5 [1, 1, 0, 1] (combine 4 [0, 1, 1, 0, 1] (combine 3 [0, 0, 1, 1, 0, 1] leaf0001101 leaf1001101) (combine 3 [1, 0, 1, 1, 0, 1] leaf0101101 leaf1101101)) (combine 4 [1, 1, 1, 0, 1] (combine 3 [0, 1, 1, 1, 0, 1] leaf0011101 leaf1011101) (combine 3 [1, 1, 1, 1, 0, 1] leaf0111101 leaf1111101))))) (combine 7 [1, 1] (combine 6 [0, 1, 1] (combine 5 [0, 0, 1, 1] (combine 4 [0, 0, 0, 1, 1] (combine 3 [0, 0, 0, 0, 1, 1] leaf0000011 leaf1000011) (combine 3 [1, 0, 0, 0, 1, 1] leaf0100011 leaf1100011)) (combine 4 [1, 0, 0, 1, 1] (combine 3 [0, 1, 0, 0, 1, 1] leaf0010011 leaf1010011) (combine 3 [1, 1, 0, 0, 1, 1] leaf0110011 leaf1110011))) (combine 5 [1, 0, 1, 1] (combine 4 [0, 1, 0, 1, 1] (combine 3 [0, 0, 1, 0, 1, 1] leaf0001011 leaf1001011) (combine 3 [1, 0, 1, 0, 1, 1] leaf0101011 leaf1101011)) (combine 4 [1, 1, 0, 1, 1] (combine 3 [0, 1, 1, 0, 1, 1] leaf0011011 leaf1011011) (combine 3 [1, 1, 1, 0, 1, 1] leaf0111011 leaf1111011)))) (combine 6 [1, 1, 1] (combine 5 [0, 1, 1, 1] (combine 4 [0, 0, 1, 1, 1] (combine 3 [0, 0, 0, 1, 1, 1] leaf0000111 leaf1000111) (combine 3 [1, 0, 0, 1, 1, 1] leaf0100111 leaf1100111)) (combine 4 [1, 0, 1, 1, 1] (combine 3 [0, 1, 0, 1, 1, 1] leaf0010111 leaf1010111) (combine 3 [1, 1, 0, 1, 1, 1] leaf0110111 leaf1110111))) (combine 5 [1, 1, 1, 1] (combine 4 [0, 1, 1, 1, 1] (combine 3 [0, 0, 1, 1, 1, 1] leaf0001111 leaf1001111) (combine 3 [1, 0, 1, 1, 1, 1] leaf0101111 leaf1101111)) (combine 4 [1, 1, 1, 1, 1] (combine 3 [0, 1, 1, 1, 1, 1] leaf0011111 leaf1011111) (combine 3 [1, 1, 1, 1, 1, 1] leaf0111111 leaf1111111)))))))
theorem binary_gap (a : List Nat) (l : a.length = 10) (p : ∀ i ∈ a, i < 2) :
    (ternaryCount a ≤ 17 ∨ a = List.replicate 10 1) ∧
    ternaryCount (List.replicate 10 1) = 22 := by
  have h := gate_imp a.reverse [] (by simpa using p) (by rw [List.length_reverse,l];exact allWords)
  exact ⟨by simpa using h,by decide +kernel⟩

/-- The parameter-one weighted local complementation at 0, restricted to
    distinct vertices other than 0. -/
def weightedLC (A : Nat → Nat → Nat) (i j : Nat) :=
  if i=0 ∨ j=0 ∨ i=j then A i j else (A i j + A i 0 * A 0 j)%3

theorem lc_changes_two_axes :
    ∃ a b : List Nat, a.length = 10 ∧ b.length = 10 ∧
      (∀ t ∈ a, t < 2) ∧ (∀ t ∈ b, t < 2) ∧
      (∀ i < 5, ∀ j < 5, adj5 b i j = weightedLC (adj5 a) i j) ∧
      ternaryCount a = 3 ∧ ternaryCount b = 5 := by
  let a : List Nat := [1,1,0,0,0,0,0,0,0,0]
  let b : List Nat := [1,1,0,0,1,0,0,0,0,0]
  have e : (List.range 5).all (fun i => (List.range 5).all
      fun j => adj5 b i j == weightedLC (adj5 a) i j) = true := by
    unfold a b; decide +kernel
  simp only [List.all_eq_true,List.mem_range,beq_iff_eq] at e
  exact ⟨a,b,rfl,rfl,by simp [a],by simp [b],e,by unfold a; decide +kernel,
    by unfold b; decide +kernel⟩
end StabilizerHalfLaw
