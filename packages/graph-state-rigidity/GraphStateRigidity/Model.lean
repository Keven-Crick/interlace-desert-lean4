module
public import InterlaceDesert.Defs
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert
/-- A cyclic ordering, cut anywhere, of two labelled endpoints per vertex. -/
abbrev Endpt := Nat × Bool
def Tour (G : Graph) (w : List Endpt) :=
  w.Nodup ∧ ∀ i b, (i,b) ∈ w ↔ i ∈ G.V
def sweep (p : List Endpt) (x : Vec) : Bool := p.foldr (fun e b => x e.1 ^^ b) false
def prior (w : List Endpt) (e : Endpt) := w.takeWhile (· != e)
/-- The XOR of the two prefix parities includes the first endpoint of i.
    Removing it leaves the parity strictly between the endpoints, hence crossings. -/
def Interlaces (G : Graph) (w : List Endpt) :=
  ∀ x, Supported G.V x → ∀ i ∈ G.V, G.A x i =
    (sweep (prior w (i,false)) x ^^ sweep (prior w (i,true)) x ^^ x i)
def Circle (G : Graph) := ∃ w, Tour G w ∧ Interlaces G w

/-- Row i of the closed system is (Ax)_i+x_i on S and x_i off S. -/
def closedRow (G : Graph) (s x : Vec) : Vec := fun i => x i ^^ (s i && G.A x i)
/-- Triviality of the zero-extended principal kernel of A+I. -/
def ClosedNS (G : Graph) (s : Vec) : Prop :=
  ∀ x, Supported G.V x → closedRow G s x = z → x = z
open Classical in
noncomputable def ns (G : Graph) := total (cube G.V) fun s => if ClosedNS G s then 1 else 0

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
/-- True selects X. False selects Z. The sign determines the parity eigenvalue. -/
def compatible (G : Graph) (s : Vec) (p : Pauli) :=
  ∀ i ∈ G.V, if s i then p.zz i = false else p.x i = false
def Check (G : Graph) (s : Vec) (p : Pauli) := stabilizes G p ∧ compatible G s p
/-- An independent family is encoded by its injective product map from the k-bit group. -/
def Indep (G : Graph) (s : Vec) (k : Nat) :=
  ∃ F : Vec → Pauli, (∀ a, Supported (List.range k) a → Check G s (F a)) ∧
    (∀ a b, Supported (List.range k) a → Supported (List.range k) b → F a = F b → a = b) ∧
    (∀ a b, Supported (List.range k) a → Supported (List.range k) b →
      F (a ⊕ᵥ b) = mul G (F a) (F b))
abbrev Setting (G : Graph) := Fin (n G) → Bool
def readSetting (G : Graph) (s : Vec) : Setting G := fun i => s (G.V.get i)
def expand (G : Graph) (S : Setting G) : Vec :=
  fun i => if h : G.V.idxOf i < G.V.length then S ⟨G.V.idxOf i,h⟩ else false
def settings (G : Graph) := (cube G.V).map (readSetting G)
def Seen (G : Graph) (k : Nat) := ∃ S : Setting G, Indep G (expand G S) k
open Classical in
noncomputable def many (G : Graph) (k : Nat) :=
  total (settings G) fun S => if Indep G (expand G S) k then 1 else 0
open Classical in
noncomputable def free (G : Graph) :=
  total (settings G) fun S => if ∀ p, Check G (expand G S) p → p = ident then 1 else 0
def candidates (d : Nat) := (List.range (d/2-2)).map (fun j => B d (2*j + d%2))
/-- A signed parity of selected local outcomes. True in m includes the site. -/
def observable (s m : Vec) (b : Bool) : Pauli :=
  ⟨false,b,fun i => m i && s i,fun i => m i && !s i⟩
def outcomeMask (p : Pauli) : Vec := p.x ⊕ᵥ p.zz
def signBit (a : Bool) : Int := if a then -1 else 1
/-- One unnormalized Hadamard on the amplitude table. -/
def had (i : Nat) (f : Vec → Int) (b : Vec) : Int :=
  if b i then f (unitV i ⊕ᵥ b) - f b else f b + f (unitV i ⊕ᵥ b)
def changeBasis (D : Ids) (f : Vec → Int) := D.foldl (fun g i => had i g) f
def measured (G : Graph) (s : Vec) : Vec → Int :=
  changeBasis (G.V.filter s) (fun b => signBit (edges G G.V b))
def Deterministic (G : Graph) (s m : Vec) (a : Bool) :=
  ∀ b, Supported G.V b → measured G s b ≠ 0 → dot G.V m b = a
end GraphStateRigidity
