module
public import Init
@[expose] public section
namespace InterlaceDesert
abbrev Vec := Nat → Bool
abbrev Ids := List Nat
def z : Vec := fun _ => false
def plus (x y : Vec) : Vec := fun i => x i ^^ y i
infixl:65 " ⊕ᵥ " => plus
def unitV (i : Nat) : Vec := fun j => i == j
def mask : Ids → Vec
| [] => z
| i::l => unitV i ⊕ᵥ mask l
def cube : Ids → List Vec
| [] => [z]
| i::l => cube l ++ (cube l).map (plus (unitV i))
def Supported (l : Ids) (x : Vec) := ∀ i, i ∉ l → x i = false
def dot : Ids → Vec → Vec → Bool
| [], _, _ => false
| i::l, x, y => (x i && y i) ^^ dot l x y
/-- A finite simple binary graph in matrix-vector form. Alternation of
the bilinear form is equivalent to symmetry and zero diagonal. -/
structure Graph where
  V : Ids
  nd : V.Nodup
  A : Vec → Vec
  linear : ∀ x y, A (x ⊕ᵥ y) = A x ⊕ᵥ A y
  alt : ∀ x, Supported V x → dot V x (A x) = false

variable (G : Graph)
def err (s x : Vec) : Vec := fun i => if s i then G.A x i else x i
def phi (s x : Vec) : Vec := fun i => if s i then x i else G.A x i
def ker (s : Vec) := (cube G.V).filter (fun x => G.V.all fun i => !(err G s x i))
def rad := (cube G.V).filter (fun x => G.V.all fun i => x i == G.A x i)
def nul (s : Vec) := (ker G s).length.log2
def r := (rad G).length.log2
def total {α : Type} (l : List α) (f : α → Int) := (l.map f).sum
def hit (k j : Nat) : Int := if j = k then 1 else 0
def spectrum (w : Nat → Int) := total (cube G.V) fun s => w (nul G s)
def c (k : Nat) := spectrum G (hit k)
def q (x : Int) := spectrum G fun k => (x - 1)^k
def n := G.V.length
def J (d : Nat) := ((2:Int)^d - (-1)^d)/3
def B (d t : Nat) := ((2:Int)^d - (-1)^d * (-2)^t)/3
def alpha (k : Nat) : Int :=
  if k < 3 then 0 else if k%2 = 1 then (2^k - 2)/3 else -((2^k - 4)/3)
def delta := B (n G) (r G) - c G 0
def Peak (s : Vec) := Supported G.V s ∧ ∀ t, Supported G.V t → nul G t ≤ nul G s
def High (k : Nat) := ∃ s, Supported G.V s ∧ k ≤ nul G s
def Same (s : Vec) (i j : Nat) := ∀ x ∈ ker G s, phi G s x i = phi G s x j
def foldV (u v : Nat) (x : Vec) : Vec := fun i => if i == v then false else if i == u then x u ^^ x v else x i
def twinMap (u v : Nat) (x : Vec) : Vec :=
  let y := foldV u v x
  fun i => if i == v then G.A y u ^^ x u else
           if i == u then G.A y u ^^ x v else G.A y i
end InterlaceDesert
namespace InterlaceDesert
def sevenA (x : Vec) : Vec
| 0 => x 1 ^^ x 2 ^^ x 5 ^^ x 6
| 1 => x 0 ^^ x 2 ^^ x 3 ^^ x 4 ^^ x 5
| 2 => x 0 ^^ x 1 ^^ x 4 ^^ x 5
| 3 => x 1 ^^ x 4 ^^ x 5 ^^ x 6
| 4 => x 1 ^^ x 2 ^^ x 3 ^^ x 5
| 5 => x 0 ^^ x 1 ^^ x 2 ^^ x 3 ^^ x 4 ^^ x 6
| 6 => x 0 ^^ x 3 ^^ x 5
| _ => false
end InterlaceDesert
