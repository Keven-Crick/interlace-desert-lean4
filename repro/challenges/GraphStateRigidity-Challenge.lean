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
def High (k : Nat) := ∃ s, Supported G.V s ∧ k ≤ nul G s
end InterlaceDesert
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
variable {G : Graph} {i : Nat} {x y : Vec} {w : List Endpt}
theorem mul_assoc (G : Graph) (p q r : Pauli) :
    mul G (mul G p q) r = mul G p (mul G q r) := by sorry
theorem pauli_group (G : Graph) (p q : Pauli) (hp : validP G p) (hq : validP G q) :
    validP G ident ∧ validP G (mul G p q) ∧ validP G (inv G p) ∧
    mul G ident p = p ∧ mul G p ident = p ∧ mul G (inv G p) p = ident ∧
    mul G p (inv G p) = ident := by sorry
theorem commutation (G : Graph) (p q : Pauli) :
    mul G p q = mul G q p ↔ symp G p q = false := by sorry
theorem gen_commute (hi : i ∈ G.V) {j : Nat} (hj : j ∈ G.V) :
    mul G (gen G i) (gen G j) = mul G (gen G j) (gen G i) := by sorry
theorem gen_square (hi : i ∈ G.V) : mul G (gen G i) (gen G i) = ident := by sorry
theorem K_form (G : Graph) (hx : Supported G.V x) :
    K G x = ⟨false,edges G G.V x,x,clip G.V (G.A x)⟩ := by sorry
theorem K_zero (G : Graph) : K G z = ident := by sorry
theorem K_add (G : Graph) (x y : Vec) : K G (x ⊕ᵥ y) = mul G (K G x) (K G y) := by sorry
theorem K_generator (G : Graph) (hi : i ∈ G.V) : K G (unitV i) = gen G i := by sorry
theorem amplitude (G : Graph) (hx : Supported G.V x) (hy : Supported G.V y) :
    edges G G.V (x ⊕ᵥ y) = (edges G G.V x ^^ dot G.V (clip G.V (G.A x)) y ^^ edges G G.V y) := by sorry
theorem K_stabilizes (G : Graph) (hx : Supported G.V x) : stabilizes G (K G x) := by sorry
theorem stabilizer (G : Graph) (p : Pauli) :
    stabilizes G p ↔ Supported G.V p.x ∧ p = K G p.x := by sorry
theorem faithful (G : Graph) (hx : Supported G.V x) (hy : Supported G.V y) :
    K G x = K G y ↔ x = y := by sorry
theorem principal (G : Graph) (s x : Vec) :
    x ∈ ker G s ↔ Supported G.V x ∧
    (∀ i ∈ G.V, s i = false → x i = false) ∧ (∀ i ∈ G.V, s i = true → G.A x i = false) := by sorry
theorem measurable_iff (G : Graph) (s x : Vec) (hx : Supported G.V x) :
    Check G s (K G x) ↔ x ∈ ker G s := by sorry
theorem check_bijection (G : Graph) (s : Vec) (p : Pauli) :
    Check G s p ↔ p.x ∈ ker G s ∧ p = K G p.x := by sorry
theorem y_free (G : Graph) (s : Vec) (p : Pauli) (h : Check G s p) :
    (∀ i, (p.x i && p.zz i) = false) ∧
    p = observable s (outcomeMask p) p.neg ∧ Supported G.V (outcomeMask p) := by sorry
theorem parity_check (G : Graph) (s : Vec) (x : Vec) (hx : Supported G.V x) :
    (∃ m, Supported G.V m ∧ K G x = observable s m (edges G G.V x)) ↔ x ∈ ker G s := by sorry
theorem outcome_faithful (G : Graph) (s : Vec) (p q : Pauli) (hp : Check G s p)
    (hq : Check G s q) (he : outcomeMask p = outcomeMask q) : p = q := by sorry
theorem check_closed (G : Graph) (s : Vec) (p q : Pauli) (hp : Check G s p)
    (hq : Check G s q) : Check G s (mul G p q) ∧
    outcomeMask (mul G p q) = outcomeMask p ⊕ᵥ outcomeMask q := by sorry
theorem had_twice (i : Nat) (f : Vec → Int) (b : Vec) : had i (had i f) b = 2*f b := by sorry
theorem measurement_iff (G : Graph) (s m : Vec) (a : Bool) (hm : Supported G.V m) :
    Deterministic G s m a ↔ Check G s (observable s m a) := by sorry
theorem outcome_exists (G : Graph) (s : Vec) :
    ∃ b, Supported G.V b ∧ measured G s b ≠ 0 := by sorry
theorem deterministic_iff (G : Graph) (s m : Vec) (a : Bool) (hm : Supported G.V m) :
    Deterministic G s m a ↔
      ∃ x ∈ ker G s, m = outcomeMask (K G x) ∧ a = edges G G.V x := by sorry
theorem independent_iff (G : Graph) (s : Vec) (k : Nat) : Indep G s k ↔ k ≤ nul G s := by sorry
theorem expand_support (G : Graph) (S : Setting G) : Supported G.V (expand G S) := by sorry
theorem read_expand (G : Graph) (S : Setting G) : readSetting G (expand G S) = S := by sorry
theorem expand_read (G : Graph) (s : Vec) (hs : Supported G.V s) :
    expand G (readSetting G s) = s := by sorry
theorem settings_complete (G : Graph) :
    (settings G).Nodup ∧ (settings G).length = 2^n G ∧ ∀ S, S ∈ settings G := by sorry
theorem seen_iff (G : Graph) (k : Nat) : Seen G k ↔ High G k := by sorry
theorem multiplicity (G : Graph) (k : Nat) (h : Seen G k) :
    (2:Int)^(n G - (2^k - 1)) ≤ many G k := by sorry
theorem free_iff (G : Graph) (s : Vec) :
    (∀ p, Check G s p → p = ident) ↔ nul G s = 0 := by sorry
theorem free_eq (G : Graph) : free G = c G 0 := by sorry
theorem ceiling (G : Graph) (h : Seen G 3) : 128 * free G ≤ 41 * 2^n G := by sorry
theorem sharp (d : Nat) (h : 7 ≤ d) :
    ∃ G : Graph, n G = d ∧ Seen G 3 ∧ free G = 41 * 2^(d-7) := by sorry
theorem interval_rule (t : Tour G w) (a : Interlaces G w) (i : Nat) (b : Bool)
    (p m l : List Endpt) (h : w = p ++ (i,b) :: (m ++ (i,!b)::l))
    (x : Vec) (hx : Supported G.V x) : G.A x i = sweep m x := by sorry
theorem circle_separation (G : Graph) (hc : Circle G) (h : High G 3) :
    16 * c G 0 ≤ 5 * 2^n G := by sorry
theorem obstruction (G : Graph) (h : High G 3) (big : 5 * 2^n G < 16 * c G 0) :
    ¬Circle G := by sorry
theorem closed_odd (G : Graph) (h : n G % 2 = 1) : ns G % 2 = 0 := by sorry
theorem closed_even (G : Graph) (h : n G % 2 = 0) : ns G % 4 ≠ 2 := by sorry
theorem candidate_formula (d t : Nat) (h : t%2 = d%2) (b : t+6 ≤ d) :
    3 * B d t = 2^d - 2^t := by sorry
theorem exact_desert (d : Nat) (hd : 7 ≤ d) :
    (candidates d).Nodup ∧ (candidates d).length = d/2-2 ∧
    ∀ m : Int, m ∈ candidates d ↔ 41*2^d < 128*m ∧ 3*m < 2^d ∧
      ∃ G : Graph, n G = d ∧ free G = m := by sorry
theorem circle_state (G : Graph) (hd : 7 ≤ n G) (hc : Circle G) (h : Seen G 3) :
    free G ≤ 40 * 2^(n G-7) := by sorry
theorem sharp_non_circle (d : Nat) (h : 7 ≤ d) :
    ∃ G : Graph, n G = d ∧ Seen G 3 ∧ free G = 41 * 2^(d-7) ∧ ¬Circle G := by sorry
theorem closed_parity (G : Graph) : ns G % 2 = 0 ↔
    ∃ y, (Supported G.V y ∧ ∀ i ∈ G.V, G.A y i = false) ∧ y ≠ z := by sorry
theorem correlation_free (G : Graph) (s : Vec) :
    (∀ m a, Supported G.V m → Deterministic G s m a → m = z) ↔ nul G s = 0 := by sorry
theorem check_count (G : Graph) (s : Vec) :
    let L := (ker G s).map (K G)
    L.Nodup ∧ L.length = 2^nul G s ∧ ∀ p, p ∈ L ↔ Check G s p := by sorry
theorem closed_principal (G : Graph) (s : Vec) (hs : Supported G.V s) :
    ClosedNS G s ↔ ∀ x, Supported G.V x →
      (∀ i ∈ G.V, s i = false → x i = false) →
      (∀ i ∈ G.V, s i = true → G.A x i = x i) → x = z := by sorry
end GraphStateRigidity
