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
end InterlaceDesert
open InterlaceDesert
namespace StabilizerRigidity
inductive Axis where | X | Y | Z deriving DecidableEq
abbrev Basis := Nat → Axis
def standard : Basis := fun _ => .Z
def put (b : Basis) (i : Nat) (a : Axis) : Basis := fun j => if j=i then a else b j
def axes : Ids → Basis → List Basis
  | [], b => [b]
  | i::l, b => axes l (put b i .X) ++ axes l (put b i .Y) ++ axes l (put b i .Z)
def row : Axis → Bool → Bool → Bool
  | .Z, x, _ => x | .X, _, z => z | .Y, x, z => x ^^ z
def other : Axis → Bool → Bool → Bool
  | .Z, _, z => z | _, x, _ => x
structure Frame where
  V : Ids
  nd : V.Nodup
  X : Vec → Vec
  Z : Vec → Vec
  lx : ∀ x y, X (x ⊕ᵥ y) = X x ⊕ᵥ X y
  lz : ∀ x y, Z (x ⊕ᵥ y) = Z x ⊕ᵥ Z y
  iso : ∀ x y, Supported V x → Supported V y → dot V (X x) (Z y) = dot V (X y) (Z x)
  full : ∀ x, Supported V x → (∀ i ∈ V, X x i = false ∧ Z x i = false) → x = z
variable (F : Frame)
def E (b : Basis) (x : Vec) : Vec := fun i => row (b i) (F.X x i) (F.Z x i)
def P (b : Basis) (x : Vec) : Vec := fun i => other (b i) (F.X x i) (F.Z x i)
def checks (b : Basis) := (cube F.V).filter fun x => F.V.all fun i => !(E F b x i)
def h (b : Basis) := (checks F b).length.log2
def Independent (b : Basis) (k : Nat) := ∃ f : Vec → Vec,
  (∀ x, Supported (List.range k) x → f x ∈ checks F b) ∧
  (∀ x y, Supported (List.range k) x → Supported (List.range k) y → f x = f y → x = y) ∧
  (∀ x y, f (x ⊕ᵥ y) = f x ⊕ᵥ f y)
def hist (w : Nat → Int) := total (axes F.V standard) fun b => w (h F b)
def Q0 := hist F (hit 0)
def Q (t : Int) := hist F (fun k => (t-1)^k)
def OfGraph (G : Graph) := F.V = G.V ∧ F.X = id ∧ F.Z = G.A
end StabilizerRigidity
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
def wt (F : Frame) (x : Vec) := (F.V.filter fun i => F.X x i || F.Z x i).length
def weights (F : Frame) := (cube F.V).map (wt F)
def enumerator (F : Frame) (k : Nat) := ((weights F).filter (· == k)).length
def distanceFour (F : Frame) := 4 ∈ weights F ∧ ∀ k ∈ weights F, k ≠ 0 → 4 ≤ k
theorem settings (F : Frame) :
    (axes F.V standard).Nodup ∧ (axes F.V standard).length = 3^F.V.length ∧
    ∀ a, a ∈ axes F.V standard ↔ ∀ j, j ∉ F.V → a j = Axis.Z := by sorry
theorem correlation_free (F : Frame) (a : Basis) :
    h F a = 0 ↔ ∀ x, Supported F.V x →
      (∀ i ∈ F.V, row (a i) (F.X x i) (F.Z x i) = false) → x = z := by sorry
theorem graph_bound (F : Frame) (G : Graph) (hg : OfGraph F G) (hn : n G = 8) :
    Q0 F ≤ 3256 := by sorry
theorem scaled (F : Frame) (h : 8 ≤ F.V.length) :
    Q0 F ≤ 3256*3^(F.V.length-8) := by sorry
theorem half_law (F : Frame) (h : 8 ≤ F.V.length) :
    6561*Q0 F ≤ 3256*3^F.V.length ∧ 2*Q0 F < 3^F.V.length := by sorry
theorem zero_iff (F : Frame) (x : Vec) (hx : Supported F.V x) : wt F x = 0 ↔ x = z := by sorry
theorem optimal_distance (F : Frame) (n8 : F.V.length = 8) :
    ∃ x, Supported F.V x ∧ x ≠ z ∧ 1 ≤ wt F x ∧ wt F x ≤ 4 := by sorry
theorem pair :
    ∃ (G H : Graph) (F R : Frame), OfGraph F G ∧ OfGraph R H ∧
      F.V.length = 8 ∧ R.V.length = 8 ∧ Q0 F = 3248 ∧ Q0 R = 3256 ∧
      distanceFour F ∧ distanceFour R ∧ enumerator F = enumerator R ∧
      (List.range 9).map (enumerator F) = [1,0,0,0,26,64,72,64,29] := by sorry
theorem sharp : (∀ F : Frame, F.V.length = 8 → Q0 F ≤ 3256) ∧
    ∃ F : Frame, F.V.length = 8 ∧ Q0 F = 3256 := by sorry
end StabilizerHalfLaw
