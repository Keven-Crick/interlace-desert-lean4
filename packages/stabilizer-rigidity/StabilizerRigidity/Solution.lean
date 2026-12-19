module
public import StabilizerRigidity.Projection
public import StabilizerRigidity.Run
@[expose] public section
open InterlaceDesert GraphStateRigidity
namespace StabilizerRigidity
theorem border_bijection (v : Nat) :
    (∀ M : Loop, v ∉ M.V → ∃ G, Links G v M) ∧
    (∀ G : Graph, ∀ D, G.V = v::D → ∃ M, M.V = D ∧ Links G v M) ∧
    (∀ G M, Links G v M → ∀ x, Supported M.V x → ∀ i ∈ M.V, M.A x i = dropRow G v x i) := by
  exact ⟨fun M e => ⟨lift M v e,rfl,fun _ _ _ _ => rfl⟩,
    fun _ _ g => ⟨contract g,rfl,contractSpec g⟩,fun _ _ a _ h _ j => unlift a h j⟩
theorem border_pair (G : Graph) (v : Nat) (M : Loop) (a : Links G v M) (s : Vec) (m : Supported M.V s) :
    (lk M s).length = 2^lnul M s ∧
    ((nul G s = lnul M s ∧ nul G (unitV v ⊕ᵥ s) = lnul M s + 1) ∨
     (nul G (unitV v ⊕ᵥ s) = lnul M s ∧ nul G s = lnul M s + 1)) := by
  exact ⟨sizeE a s m,pairN a m⟩
theorem border_polynomial (G : Graph) (v : Nat) (M : Loop) (a : Links G v M) :
    (∀ w, spectrum G w = lspect M (fun j => w j + w (j+1))) ∧
    (∀ x, q G x = x*lq M x) ∧ c G 0 = lc0 M ∧ MaxN G = MaxL M + 1 := by
  exact ⟨splitSpec a,polynomial a,countE a,maxE a⟩
theorem delta_matroid_41_64 (M : Loop) (a : LHigh M 2) : 64*lc0 M ≤ 41*2^M.V.length := by
  exact upperL M a
theorem delta_sharp (m : Nat) (e : 6 ≤ m) :
    ∃ M : Loop, M.V.length = m ∧ LHigh M 2 ∧ lc0 M = 41*2^(m-6) := by
  exact sharpL m e
theorem delta_open_band (m : Nat) (e : 6 ≤ m) (y : Int) :
    (band m y ∧ ∃ M : Loop, M.V.length = m ∧ lc0 M = y) ↔
    ∃ t, t%2 = (m+1)%2 ∧ t+6 ≤ m+1 ∧ y = B (m+1) t := by
  exact classL m e y
theorem seven_maximum :
    (∀ G : Graph, n G = 7 → High G 4 → c G 0 ≤ 32) ∧
    (∃ G : Graph, n G = 7 ∧ High G 4 ∧ c G 0 = 32) := by
  refine ⟨?_,capG,capWitness⟩
  intro G l a
  have t := (global4 G a).2 (by omega);rw [l] at t;omega
theorem one_step_four (G : Graph) (a : High G 4) (U : Int) (u : 0 ≤ U)
    (cut : ∀ H : Graph, n H + 1 = n G → High H 4 → c H 0 ≤ U) :
    128*c G 0 ≤ 128*U + 41*2^(n G-1) := by
  exact recur G a U u cut
theorem split_above_fifteen (G : Graph) (a : High G 4) (l : 15 < n G) :
    ∃ H : Graph, n H + 1 = n G ∧ High H 4 ∧ c G 0 ≤ 2*c H 0 := by
  exact reduce4 G a l
theorem seven_deficit (G : Graph) (a : High G 4) (l : 7 ≤ n G) :
    c G 0 + 9 ≤ 41*2^(n G-7) := by
  exact profile G a l
theorem second_cliff_c4 (G : Graph) (a : High G 4) (l : 15 ≤ n G) :
    32768*c G 0 ≤ 10487*2^n G := by
  exact fromSeven G a l
theorem empty_face_cliff (G : Graph) (a : High G 4) : 32768*c G 0 ≤ 10455*2^n G := by
  exact (global4 G a).1
theorem witness_604 : ∃ G : Graph, n G = 11 ∧ c G 0 = 604 ∧ High G 4 := by
  exact ⟨eleven,witness⟩
theorem ternary_settings (F : Frame) :
    (axes F.V standard).Nodup ∧ (axes F.V standard).length = 3^F.V.length ∧
    (∀ b, b ∈ axes F.V standard ↔ ∀ i, i ∉ F.V → b i = Axis.Z) ∧ Q F 1 = Q0 F ∧ 0 < Q0 F := by
  exact ⟨ndT _ F.nd,lenT _ _,fun _ => fixed _ F.nd,valOne F,anyPos F⟩
theorem graph_state_pauli (G : Graph) : ∃ F : Frame, OfGraph F G ∧
    (∀ b p, TCheck G b p ↔ p.x ∈ checks F b ∧ p = K G p.x) ∧
    (∀ b k, TIndependent G b k ↔ k ≤ h F b) ∧
    (∀ s, h F (fun i => if s i then Axis.X else Axis.Z) = nul G s) := by
  exact ⟨graphF G,⟨rfl,rfl,rfl⟩,signedChecks G,signedRank G,xzH G⟩
theorem frame_rank (F : Frame) (b : Basis) :
    (checks F b).length = 2^h F b ∧ ∀ k, Independent F b k ↔ k ≤ h F b := by
  exact ⟨dim F b,independent F b⟩
theorem local_invariance (F H : Frame) (a : Local F H) (w : Nat → Int) : hist F w = hist H w := by
  exact wtLocal a w
theorem local_complementation (G : Graph) (v : Nat) (a : v ∈ G.V) :
    ∃ (H : Graph) (F J : Frame), H.V = G.V ∧ H.A = complemented G v ∧
      OfGraph F G ∧ OfGraph J H ∧ Local F J ∧ ∀ w, hist F w = hist J w := by
  exact ⟨LC G v a,graphF G,graphF (LC G v a),rfl,rfl,⟨rfl,rfl,rfl⟩,⟨rfl,rfl,rfl⟩,
    locFrame G a,wtLocal (locFrame G a)⟩
theorem graph_normal_form (F : Frame) :
    ∃ (G : Graph) (H : Frame), OfGraph H G ∧ Local H F ∧ ∀ w, hist H w = hist F w := by
  obtain ⟨G,q⟩ := equivalent F
  exact ⟨G,graphF G,⟨rfl,rfl,rfl⟩,q,wtLocal q⟩
theorem three_axis_law (F : Frame) (b : Basis) (i : Nat) (a : i ∈ F.V) :
    ∃ t k, ∀ r, h F (put b i r) = if r=t then k+1 else k := by
  exact triad F b a
theorem signed_cancellation (F : Frame) (a : F.V ≠ []) : hist F (fun j => (-2)^j) = 0 := by
  exact cancelT F standard _ (fun _ u => u) a
theorem check_multiplicity (F : Frame) (k : Nat) (pk : 0 < k)
    (a : ∃ t ∈ axes F.V standard, k ≤ h F t) :
    (3:Int)^(F.V.length+1-2^k) ≤ hist F (fun j => if k ≤ j then 1 else 0) := by
  exact manyFace F standard _ k pk F.nd (fun _ u => u) a
theorem ternary_ceiling (F : Frame) (l : 4 ≤ F.V.length) : 81*Q0 F ≤ 44*3^F.V.length := by
  exact (capT F standard _ F.nd (fun _ u => u) l).1
theorem ceiling_sharp : ∃ (G : Graph) (F : Frame), OfGraph F G ∧ n G = 4 ∧ Q0 F = 44 := by
  exact ⟨pathG,graphF pathG,⟨rfl,rfl,rfl⟩,rfl,pathQ⟩
theorem three_check_cliff (F : Frame) (l : 4 ≤ F.V.length)
    (a : ∃ t ∈ axes F.V standard, 3 ≤ h F t) : 2187*Q0 F ≤ 1184*3^F.V.length := by
  exact stronger F l a
theorem ternary_reduction (F : Frame) (d : Nat) (l : d ≤ F.V.length) :
    ∃ (G : Graph) (H : Frame), OfGraph H G ∧ n G = d ∧ Q0 F ≤ 3^(F.V.length-d)*Q0 H := by
  obtain ⟨G,m,w⟩ := shrink F standard _ F.nd (fun _ u => u) (anyPos F) d l
  exact ⟨G,graphF G,⟨rfl,rfl,rfl⟩,m,w⟩
end StabilizerRigidity
