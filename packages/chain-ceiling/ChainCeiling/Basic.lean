module
public import StabilizerRigidity.Solution
public import InterlaceDesert.Solution
@[expose] public section
open InterlaceDesert StabilizerRigidity
namespace ChainCeiling

/-- The bound sequence started at order `n0` with value `M`: it equals `M` up to order `n0`,
then grows by `41 * 2^(k-7)` from order `k` to order `k+1` up to order `15`, then doubles. -/
def b (n0 : Nat) (M : Int) : Nat → Int
  | 0 => M
  | k+1 => if k + 1 ≤ n0 then M else if k + 1 ≤ 15 then b n0 M k + 41 * 2^(k-7) else 2 * b n0 M k

theorem pw (a m : Nat) : (2:Int)^(a+m) = 2^a * 2^m := by
  induction m with
  | zero => rw [Nat.add_zero, Int.pow_zero, Int.mul_one]
  | succ m ih => rw [← Nat.add_assoc, Int.pow_succ, Int.pow_succ, ih, Int.mul_assoc]

theorem pos (m : Nat) : (0:Int) < 2^m := by
  induction m with
  | zero => rw [Int.pow_zero]; decide
  | succ m ih => rw [Int.pow_succ]; omega

theorem split7 (k : Nat) (h : 7 ≤ k) : (2:Int)^k = 128 * 2^(k-7) := by
  rw [← (show (2:Int)^7 = 128 by decide), ← pw]
  congr 1
  omega

theorem b_eq_M (n0 : Nat) (M : Int) (k : Nat) (h : k ≤ n0) : b n0 M k = M := by
  cases k with
  | zero => rfl
  | succ k => simp [b, h]

theorem b_step (n0 : Nat) (M : Int) (k : Nat) (h1 : n0 ≤ k) (h2 : k + 1 ≤ 15) :
    b n0 M (k+1) = b n0 M k + 41 * 2^(k-7) := by
  have e : ¬ (k + 1 ≤ n0) := by omega
  simp [b, e, h2]

theorem b_dbl (n0 : Nat) (M : Int) (k : Nat) (h0 : n0 ≤ 15) (h1 : 15 ≤ k) :
    b n0 M (k+1) = 2 * b n0 M k := by
  have e : ¬ (k + 1 ≤ n0) := by omega
  have f : ¬ (k + 1 ≤ 15) := by omega
  simp [b, e, f]

theorem b_nonneg (n0 : Nat) (M : Int) (hM : 0 ≤ M) : ∀ k, 0 ≤ b n0 M k := by
  intro k
  induction k with
  | zero => exact hM
  | succ k ih =>
    have p := pos (k-7)
    simp only [b]
    split
    · exact hM
    · split <;> omega

/-- Orders at or above `n0`: `one_step_four` up to order `15`, `split_above_fifteen` beyond. -/
theorem above (n0 : Nat) (M : Int) (h7 : 7 ≤ n0) (h15 : n0 ≤ 15) (hM : 0 ≤ M)
    (base : ∀ G : Graph, n G = n0 → High G 4 → c G 0 ≤ M) :
    ∀ k, n0 ≤ k → ∀ G : Graph, n G = k → High G 4 → c G 0 ≤ b n0 M k := by
  intro k
  induction k with
  | zero => intro hk; exact absurd hk (by omega)
  | succ k ih =>
    intro hk G hn a
    by_cases e : k + 1 ≤ n0
    · rw [b_eq_M n0 M (k+1) e]
      exact base G (by omega) a
    · have hk' : n0 ≤ k := by omega
      by_cases f : k + 1 ≤ 15
      · have cut : ∀ H : Graph, n H + 1 = n G → High H 4 → c H 0 ≤ b n0 M k :=
          fun H h1 h2 => ih hk' H (by omega) h2
        have t := one_step_four G a (b n0 M k) (b_nonneg n0 M hM k) cut
        have q : (2:Int)^(n G - 1) = 128 * 2^(k-7) := by
          rw [show n G - 1 = k by omega]; exact split7 k (by omega)
        rw [q] at t
        rw [b_step n0 M k hk' f]
        omega
      · obtain ⟨H, h1, h2, h3⟩ := split_above_fifteen G a (by omega)
        have := ih hk' H (by omega) h2
        rw [b_dbl n0 M k h15 (by omega)]
        omega

theorem fresh (l : List Nat) : ∀ x ∈ l, x < l.foldr (· + ·) 0 + 1 := by
  induction l with
  | nil => intro x hx; cases hx
  | cons y l ih =>
    intro x hx
    simp only [List.foldr]
    cases hx with
    | head => omega
    | tail _ h => have := ih x h; omega

/-- Orders below `n0`: true-twin doubling (`true_twin_double`) up to order `n0`. -/
theorem below (n0 : Nat) (M : Int) (hM : 0 ≤ M)
    (base : ∀ G : Graph, n G = n0 → High G 4 → c G 0 ≤ M) :
    ∀ d, ∀ G : Graph, n G + d = n0 → High G 4 → c G 0 * 2^d ≤ M := by
  intro d
  induction d with
  | zero =>
    intro G hn a
    rw [Int.pow_zero, Int.mul_one]
    exact base G (by omega) a
  | succ d ih =>
    intro G hn a
    by_cases z : n G = 0
    · have t := empty_face_cliff G a
      rw [z, Int.pow_zero, Int.mul_one] at t
      have c0 : c G 0 ≤ 0 := by omega
      have m := Int.mul_le_mul_of_nonneg_right c0 (Int.le_of_lt (pos (d+1)))
      rw [Int.zero_mul] at m
      exact Int.le_trans m hM
    · obtain ⟨u, hu⟩ : ∃ u, u ∈ G.V := by
        cases hV : G.V with
        | nil => exact absurd (show n G = 0 by simp [n, hV]) z
        | cons u l => exact ⟨u, by simp⟩
      obtain ⟨v, hv⟩ : ∃ v, v ∉ G.V :=
        ⟨G.V.foldr (· + ·) 0 + 1, fun h => Nat.lt_irrefl _ (fresh G.V _ h)⟩
      obtain ⟨H, hV, _hA, hnul, hc, _hq⟩ := true_twin_double G u v hu hv
      have hH : High H 4 := by
        obtain ⟨s, hs, hk⟩ := a
        have sv : s v = false := hs v hv
        have hf : foldV u v s = s := by
          funext i
          simp only [foldV]
          by_cases h1 : i = v
          · subst h1; simp [sv]
          · by_cases h2 : i = u
            · subst h2; simp [h1, sv]
            · simp [h1, h2]
        refine ⟨s, ?_, ?_⟩
        · intro i hi
          apply hs
          intro hiG
          apply hi
          rw [hV]
          exact List.mem_cons_of_mem _ hiG
        · rw [hnul s, hf]; exact hk
      have nH : n H = n G + 1 := by simp [n, hV]
      have t := ih H (by omega) hH
      rw [hc 0] at t
      have e : c G 0 * 2^(d+1) = 2 * c G 0 * 2^d := by
        rw [Int.pow_succ, Int.mul_comm (2^d) 2, ← Int.mul_assoc, Int.mul_comm (c G 0) 2]
      rw [e]; exact t

theorem inv (n0 : Nat) (M : Int) (h7 : 7 ≤ n0) (hr : 128 * M ≤ 41 * 2^n0) :
    ∀ k, n0 ≤ k → k ≤ 15 → 128 * b n0 M k ≤ 41 * 2^k := by
  intro k
  induction k with
  | zero => intro h; exact absurd h (by omega)
  | succ k ih =>
    intro h1 h2
    by_cases e : k + 1 ≤ n0
    · have : k + 1 = n0 := by omega
      rw [b_eq_M n0 M (k+1) e, this]; exact hr
    · have hk : n0 ≤ k := by omega
      have t := ih hk (by omega)
      rw [split7 k (by omega)] at t
      rw [b_step n0 M k hk h2, Int.pow_succ, split7 k (by omega)]
      omega

theorem mono (n0 : Nat) (M : Int) (h7 : 7 ≤ n0) (hr : 128 * M ≤ 41 * 2^n0) :
    ∀ j, n0 + j ≤ 15 → b n0 M (15 - j) * 2^j ≤ b n0 M 15 := by
  intro j
  induction j with
  | zero => intro _; rw [Int.pow_zero, Int.mul_one]; exact Int.le_refl _
  | succ j ih =>
    intro h
    have t := ih (by omega)
    have m : 15 - j = (15 - (j+1)) + 1 := by omega
    rw [m, b_step n0 M (15 - (j+1)) (by omega) (by omega)] at t
    have iv := inv n0 M h7 hr (15 - (j+1)) (by omega) (by omega)
    rw [split7 (15 - (j+1)) (by omega)] at iv
    have two : 2 * b n0 M (15 - (j+1)) ≤ b n0 M (15 - (j+1)) + 41 * 2^(15 - (j+1) - 7) := by omega
    have m2 := Int.mul_le_mul_of_nonneg_right two (Int.le_of_lt (pos j))
    have e : b n0 M (15 - (j+1)) * 2^(j+1) = 2 * b n0 M (15 - (j+1)) * 2^j := by
      rw [Int.pow_succ, Int.mul_comm (2^j) 2, ← Int.mul_assoc, Int.mul_comm (b n0 M (15 - (j+1))) 2]
    rw [e]
    exact Int.le_trans m2 t

theorem high (n0 : Nat) (M : Int) (h15 : n0 ≤ 15) : ∀ j, b n0 M (15 + j) = b n0 M 15 * 2^j := by
  intro j
  induction j with
  | zero => rw [Nat.add_zero, Int.pow_zero, Int.mul_one]
  | succ j ih =>
    show b n0 M (15 + j + 1) = b n0 M 15 * 2^(j+1)
    rw [b_dbl n0 M (15 + j) h15 (by omega), ih, Int.pow_succ, ← Int.mul_assoc,
      Int.mul_comm 2 (b n0 M 15), Int.mul_assoc, Int.mul_comm 2 (2^j)]

/-- **Parametric chain ceiling.** If every order-`n0` graph with a principal nullity of at least four has
at most `M` nonsingular principal submatrices (`7 ≤ n0 ≤ 15`, `0 ≤ M`, `128*M ≤ 41*2^n0`), then every such
graph of every order satisfies `32768 * c0 ≤ b n0 M 15 * 2^n`. -/
theorem chain_ceiling (n0 : Nat) (M : Int) (h7 : 7 ≤ n0) (h15 : n0 ≤ 15) (hM : 0 ≤ M)
    (hr : 128 * M ≤ 41 * 2^n0)
    (base : ∀ G : Graph, n G = n0 → High G 4 → c G 0 ≤ M) :
    ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ b n0 M 15 * 2^(n G) := by
  intro G a
  have k32 : (32768:Int) = 2^15 := by decide
  by_cases e1 : 15 ≤ n G
  · have t := above n0 M h7 h15 hM base (n G) (by omega) G rfl a
    have q : n G = 15 + (n G - 15) := by omega
    rw [q, high n0 M h15] at t
    have m := Int.mul_le_mul_of_nonneg_left t (Int.le_of_lt (pos 15))
    rw [← Int.mul_assoc, Int.mul_comm (2^15) (b n0 M 15), Int.mul_assoc, ← pw, ← q] at m
    rw [k32]; exact m
  · by_cases e2 : n0 ≤ n G
    · have t := above n0 M h7 h15 hM base (n G) e2 G rfl a
      have mo := mono n0 M h7 hr (15 - n G) (by omega)
      rw [show 15 - (15 - n G) = n G by omega] at mo
      have m1 := Int.mul_le_mul_of_nonneg_left t (Int.le_of_lt (pos 15))
      have m2 := Int.mul_le_mul_of_nonneg_right mo (Int.le_of_lt (pos (n G)))
      have s : (2:Int)^15 = 2^(15 - n G) * 2^(n G) := by rw [← pw]; congr 1; omega
      rw [k32]
      refine Int.le_trans m1 ?_
      rw [s, Int.mul_comm (2^(15 - n G) * 2^(n G)) (b n0 M (n G)), ← Int.mul_assoc]
      exact m2
    · have t := below n0 M hM base (n0 - n G) G (by omega) a
      have mo := mono n0 M h7 hr (15 - n0) (by omega)
      rw [show 15 - (15 - n0) = n0 by omega, b_eq_M n0 M n0 (Nat.le_refl _)] at mo
      have m1 := Int.mul_le_mul_of_nonneg_right t (Int.le_of_lt (pos (15 - n0)))
      have m2 := Int.le_trans m1 mo
      have m3 := Int.mul_le_mul_of_nonneg_right m2 (Int.le_of_lt (pos (n G)))
      have s : (2:Int)^15 = 2^(n0 - n G) * 2^(15 - n0) * 2^(n G) := by
        rw [← pw, ← pw]; congr 1; omega
      rw [k32, s, Int.mul_comm (2^(n0 - n G) * 2^(15 - n0) * 2^(n G)) (c G 0), ← Int.mul_assoc,
        ← Int.mul_assoc]
      exact m3

/-- Consistency instance: the base `seven_maximum` (`M4(7) ≤ 32`) reproduces the chain value `10487`
of `second_cliff_c4`, here at every order. -/
theorem ceiling_from_seven : ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ 10487 * 2^(n G) := by
  have h := chain_ceiling 7 32 (by decide) (by decide) (by decide) (by decide) seven_maximum.1
  have e : b 7 32 15 = 10487 := by decide
  intro G a
  have t := h G a
  rw [e] at t
  exact t

/-- External base `M4(11) ≤ 604` (a hypothesis, not proved here) gives `T4 ≤ 10444/32768`. -/
theorem ceiling_from_eleven (base : ∀ G : Graph, n G = 11 → High G 4 → c G 0 ≤ 604) :
    ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ 10444 * 2^(n G) := by
  have h := chain_ceiling 11 604 (by decide) (by decide) (by decide) (by decide) base
  have e : b 11 604 15 = 10444 := by decide
  intro G a
  have t := h G a
  rw [e] at t
  exact t

/-- External base `M4(12) ≤ 1208` (a hypothesis, not proved here) gives `T4 ≤ 10392/32768`. -/
theorem ceiling_from_twelve (base : ∀ G : Graph, n G = 12 → High G 4 → c G 0 ≤ 1208) :
    ∀ G : Graph, High G 4 → 32768 * c G 0 ≤ 10392 * 2^(n G) := by
  have h := chain_ceiling 12 1208 (by decide) (by decide) (by decide) (by decide) base
  have e : b 12 1208 15 = 10392 := by decide
  intro G a
  have t := h G a
  rw [e] at t
  exact t

/-- Anti-vacuity: the order-11 base value `604` cannot be lowered, because `witness_604` attains it. -/
theorem base_eleven_tight : ¬ (∀ G : Graph, n G = 11 → High G 4 → c G 0 ≤ 603) := by
  intro h
  obtain ⟨G, hn, hc, ha⟩ := witness_604
  have := h G hn ha
  omega

/-- Anti-vacuity: `witness_604` lies inside the interval `[9664, 10444] / 32768`. -/
theorem witness_in_bracket : ∃ G : Graph, n G = 11 ∧ High G 4 ∧
    9664 * 2^(n G) ≤ 32768 * c G 0 ∧ 32768 * c G 0 ≤ 10444 * 2^(n G) := by
  obtain ⟨G, hn, hc, ha⟩ := witness_604
  exact ⟨G, hn, ha, by rw [hn, hc]; decide, by rw [hn, hc]; decide⟩

end ChainCeiling
