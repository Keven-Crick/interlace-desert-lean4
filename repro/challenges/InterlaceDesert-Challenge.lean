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
namespace InterlaceDesert
set_option warn.sorry false

theorem nullity_counts (G : Graph) (s : Vec) :
    (ker G s).length = 2^nul G s ∧ (rad G).length = 2^r G ∧ q G 1 = c G 0 := by sorry

theorem signed_evaluation (G : Graph) (hn : 1 ≤ n G) :
    q G (-1) = (-1)^n G * (-2)^r G ∧
    q G (-1) = total (List.range (n G + 1)) (fun k => (-2)^k * c G k) := by sorry

theorem parity_balance (G : Graph) (hn : 1 ≤ n G) :
    spectrum G (fun k => if k%2=0 then 1 else 0) = 2^(n G-1) ∧
    spectrum G (fun k => if k%2=1 then 1 else 0) = 2^(n G-1) := by sorry

theorem master_identity (G : Graph) (hn : 1 ≤ n G) :
    c G 0 = B (n G) (r G) -
      total (List.range (n G+1)) (fun k => alpha k * c G k) := by sorry

theorem parity_nullity (G : Graph) (hn : 1 ≤ n G) :
    q G 1 % 2 = J (n G) % 2 ↔ r G = 0 := by sorry

theorem kernel_functionals (G : Graph) (s : Vec) (p : Peak G s) :
    (∀ i ∈ G.V, ∃ x ∈ ker G s, phi G s x i = true) ∧
    (∀ E : Ids, E.Nodup → E ⊆ G.V → E.length % 2 = 0 →
      (∀ i ∈ E, ∀ j ∈ E, Same G s i j) → nul G (mask E ⊕ᵥ s) = nul G s) := by sorry

theorem even_count (C : Ids) (d : C.Nodup) (ne : C ≠ []) :
    ((cube C).filter (fun x => !(dot C x x))).length = 2^(C.length-1) := by sorry

theorem kernel_mult (G : Graph) (s : Vec) (p : Peak G s) (k : 1 ≤ nul G s) :
    2^(n G+1-2^nul G s) ≤ c G (nul G s) ∧
    2^((n G-1)/(2^nul G s-1)) ≤ c G (nul G s) := by sorry

theorem true_twin_double (G : Graph) (u v : Nat) (hu : u ∈ G.V) (hv : v ∉ G.V) :
    ∃ H : Graph, H.V = v::G.V ∧ H.A = twinMap G u v ∧
    (∀ s, nul H s = nul G (foldV u v s)) ∧
    (∀ k, c H k = 2 * c G k) ∧ (∀ x, q H x = 2 * q G x) := by sorry

theorem seven_vertex (G : Graph) (v : G.V = [0,1,2,3,4,5,6]) (a : G.A = sevenA) :
    q G 1 = 41 ∧ c G 3 = 1 ∧ ¬High G 4 := by sorry

theorem sharp_41_128 (d : Nat) (h : 7 ≤ d) :
    ∃ G : Graph, n G = d ∧ q G 1 = 41*2^(d-7) ∧ c G 3 = 2^(d-7) ∧ ¬High G 4 := by sorry

theorem exact_multiplicity (G : Graph) (h : 0 < c G 3) (t : ¬High G 4) :
    2^(n G-7) ≤ c G 3 := by sorry

theorem four_triples (G : Graph) (hn : 9 ≤ n G) (h : 0 < c G 3) (t : ¬High G 4) :
    4 ≤ c G 3 := by sorry

theorem exponential_deficit (G : Graph) (hn : 1 ≤ n G) (h : High G 3) :
    2^n G ≤ 64 * delta G := by sorry

theorem second_hole_unconditional (G : Graph) (hn : 9 ≤ n G) (h : High G 4) :
    8 ≤ delta G := by sorry

theorem three_holes (G : Graph) (hn : 9 ≤ n G) :
    q G 1 ≠ J (n G)-2 ∧ q G 1 ≠ J (n G)-4 ∧ q G 1 ≠ J (n G)-6 := by sorry

theorem spectral_desert_41_128 (G : Graph) (h : 0 < c G 3) :
    128 * q G 1 ≤ 41 * 2^n G := by sorry

theorem desert_candidates (G : Graph) (hn : 7 ≤ n G)
    (l : 41 * 2^n G < 128 * q G 1) (u : 3 * q G 1 < 2^n G) :
    ¬High G 3 ∧ q G 1 = B (n G) (r G) ∧ r G % 2 = n G % 2 ∧ r G + 6 ≤ n G := by sorry

theorem desert_attainment (d t : Nat) (a : t%2 = d%2) (b : t+6 ≤ d) :
    ∃ G : Graph, n G = d ∧ r G = t ∧ q G 1 = B d t ∧
      41 * 2^d < 128 * q G 1 ∧ 3 * q G 1 < 2^d := by sorry

end InterlaceDesert
