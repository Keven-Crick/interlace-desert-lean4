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
open InterlaceDesert
namespace StabilizerRigidity
structure Loop where
  V : Ids
  nd : V.Nodup
  A : Vec → Vec
  lin : ∀ x y, A (x ⊕ᵥ y) = A x ⊕ᵥ A y
  symm : ∀ x y, Supported V x → Supported V y → dot V x (A y) = dot V y (A x)
def diag (M : Loop) : Vec := fun i => M.A (unitV i) i
def tailV (D : Ids) (x : Vec) : Vec := fun i => decide (i ∈ D) && x i
def lifted (M : Loop) (v : Nat) (x : Vec) : Vec :=
  let y := tailV M.V x
  let t := dot M.V y (diag M)
  fun i => if i = v then t else M.A y i ^^ ((t ^^ x v) && diag M i)
def Links (G : Graph) (v : Nat) (M : Loop) :=
  G.V = v::M.V ∧ ∀ x, Supported G.V x → ∀ i ∈ G.V, G.A x i = lifted M v x i
def dropRow (G : Graph) (v : Nat) (x : Vec) : Vec :=
  fun i => G.A x i ^^ (G.A x v && G.A (unitV v) i)
def lk (M : Loop) (s : Vec) := (cube M.V).filter fun x =>
  M.V.all fun i => !(if s i then M.A x i else x i)
def lnul (M : Loop) (s : Vec) := (lk M s).length.log2
def lspect (M : Loop) (w : Nat → Int) := total (cube M.V) fun s => w (lnul M s)
def lc0 (M : Loop) := lspect M (hit 0)
def lq (M : Loop) (x : Int) := lspect M fun j => (x-1)^j
def LHigh (M : Loop) (k : Nat) := ∃ s, Supported M.V s ∧ k ≤ lnul M s
def MaxN (G : Graph) := ((cube G.V).map (nul G)).foldl max 0
def MaxL (M : Loop) := ((cube M.V).map (lnul M)).foldl max 0
def band (m : Nat) (t : Int) := 41*2^m < 64*t ∧ 3*t < 2*2^m
end StabilizerRigidity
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
def complemented (G : Graph) (v : Nat) (x : Vec) : Vec :=
  fun i => G.A x i ^^ (G.A (unitV v) i && (G.A x v ^^ x i))
def Local (H : Frame) :=
  F.V = H.V ∧ ∃ (f : Vec → Vec) (p : Nat → Axis → Axis),
    ((cube F.V).map f).Perm (cube H.V) ∧ (∀ i a b, p i a = p i b → a=b) ∧
    ∀ x, Supported F.V x → ∀ i ∈ F.V, ∀ a, row a (F.X x i) (F.Z x i) =
      row (p i a) (H.X (f x) i) (H.Z (f x) i)
end StabilizerRigidity
namespace GraphStateRigidity
open InterlaceDesert StabilizerRigidity
/-- The normal form i^(lo+2*neg) X^x Z^z, with the two binary masks zero off V. -/
structure Pauli where
  lo : Bool
  neg : Bool
  x : Vec
  zz : Vec
def validP (G : Graph) (p : Pauli) := Supported G.V p.x ∧ Supported G.V p.zz
def ident : Pauli := ⟨false,false,z,z⟩
def mul (G : Graph) (p q : Pauli) : Pauli :=
  ⟨p.lo ^^ q.lo, p.neg ^^ q.neg ^^ (p.lo && q.lo) ^^ dot G.V p.zz q.x,
   p.x ⊕ᵥ q.x, p.zz ⊕ᵥ q.zz⟩
def inv (G : Graph) (p : Pauli) : Pauli :=
  ⟨p.lo,p.neg ^^ p.lo ^^ dot G.V p.zz p.x,p.x,p.zz⟩
def symp (G : Graph) (p q : Pauli) := dot G.V p.x q.zz ^^ dot G.V p.zz q.x
def clip (D : Ids) (x : Vec) : Vec := fun i => decide (i ∈ D) && x i
/-- Each generator has one X and the neighbor column as its Z mask. -/
def gen (G : Graph) (i : Nat) : Pauli := ⟨false,false,unitV i,clip G.V (G.A (unitV i))⟩
def word (G : Graph) (D : Ids) (x : Vec) : Pauli :=
  D.foldr (fun i p => if x i then mul G (gen G i) p else p) ident
def K (G : Graph) (x : Vec) := word G G.V x
/-- The sign bit of the computational-basis amplitude, omitting the common normalization. -/
def edges (G : Graph) : Ids → Vec → Bool
  | [], _ => false
  | i::l, x => (x i && dot l (G.A (unitV i)) x) ^^ edges G l x
def stabilizes (G : Graph) (p : Pauli) :=
  validP G p ∧ p.lo = false ∧ ∀ b, Supported G.V b →
    (p.neg ^^ dot G.V p.zz b ^^ edges G G.V b) = edges G G.V (p.x ⊕ᵥ b)
def TCheck (G : Graph) (b : Basis) (p : Pauli) :=
  stabilizes G p ∧ ∀ i ∈ G.V, row (b i) (p.x i) (p.zz i) = false
def TIndependent (G : Graph) (b : Basis) (k : Nat) :=
  ∃ f : Vec → Pauli, (∀ a, Supported (List.range k) a → TCheck G b (f a)) ∧
    (∀ a c, Supported (List.range k) a → Supported (List.range k) c → f a = f c → a = c) ∧
    (∀ a c, Supported (List.range k) a → Supported (List.range k) c →
      f (a ⊕ᵥ c) = mul G (f a) (f c))
end GraphStateRigidity
