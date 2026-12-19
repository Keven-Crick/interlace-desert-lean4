module
public import InterlaceDesert.Solution
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1500000
def bits {α : Type} (p : α → Bool) : List α → Nat
  | [] => 0
  | a::l => 2*bits p l + (if p a then 1 else 0)
def meet {α : Type} (m : Nat) (p : α → Nat) : List α → Nat
  | [] => m
  | a::l => p a &&& meet m p l
def joinB {α : Type} (p : α → Nat) : List α → Nat
  | [] => 0
  | a::l => p a ||| joinB p l
def singles (G : Graph) (i : Nat) := bits (fun s : Vec => s i) (cube G.V)
def accepts (G : Graph) (x : Vec) (i : Nat) :=
  let m := 2^(2^n G)-1
  let u := singles G i
  (if x i then u else m) &&& (if G.A x i then m ^^^ u else m)
def colBad (G : Graph) (x : Vec) :=
  if G.V.any x then meet (2^(2^n G)-1) (accepts G x) G.V else 0
def bad (G : Graph) := joinB (colBad G) (cube G.V)
def pop (m b : Nat) := ((List.range m).filter (fun j => !(b.testBit j))).length
end StabilizerRigidity
