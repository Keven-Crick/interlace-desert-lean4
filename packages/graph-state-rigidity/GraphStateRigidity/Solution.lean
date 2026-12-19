module
public import GraphStateRigidity.Dimension
public import GraphStateRigidity.Closed
public import GraphStateRigidity.Measurement
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert
set_option maxHeartbeats 1000000

/-- In the allowed parity class these are exact integer quotients. -/
theorem candidate_formula (d t : Nat) (h : t%2 = d%2) (b : t+6 ≤ d) :
    3 * B d t = 2^d - 2^t := by
  obtain ⟨G,hg,hr,_⟩ := desert_attainment d t h b
  have u := (master G (by omega)).2
  change 3 * B (n G) (r G) = 2^n G - signN (n G) * weight (r G) at u
  rw [hg,hr,powW,pm,pm,h] at u
  split at u <;> omega

/-- The open interval contains precisely the enumerated distinct counts.
    The witness in the reverse construction is an actual simple graph. -/
theorem exact_desert (d : Nat) (hd : 7 ≤ d) :
    (candidates d).Nodup ∧ (candidates d).length = d/2-2 ∧
    ∀ m : Int, m ∈ candidates d ↔ 41*2^d < 128*m ∧ 3*m < 2^d ∧
      ∃ G : Graph, n G = d ∧ free G = m := by
  refine ⟨ndmap List.nodup_range ?_,by simp [candidates],?_⟩
  · intro i hi j hj h
    rw [List.mem_range] at hi hj
    have a := candidate_formula d (2*i+d%2) (by omega) (by omega)
    have b := candidate_formula d (2*j+d%2) (by omega) (by omega)
    have t : (2:Int)^(2*i+d%2) = 2^(2*j+d%2) := by omega
    rw [int2,int2] at t
    have u := congrArg Nat.log2 (Int.ofNat_inj.mp t)
    simp only [Nat.log2_two_pow] at u
    omega
  intro m
  unfold candidates
  rw [List.mem_map]
  constructor
  · rintro ⟨j,hj,rfl⟩
    rw [List.mem_range] at hj
    obtain ⟨G,hg,_,e,l,u⟩ := desert_attainment d (2*j+d%2) (by omega) (by omega)
    rw [e] at l u
    exact ⟨l,u,G,hg,by rw [free_eq,← qzero,e]⟩
  rintro ⟨l,u,G,hg,e⟩
  rw [free_eq,← qzero] at e
  obtain ⟨_,eq,p,b⟩ := desert_candidates G (by omega) (by rw [hg,e]; exact l) (by rw [hg,e]; exact u)
  rw [hg] at eq p b
  exact ⟨r G / 2,List.mem_range.mpr (by omega),by rw [show 2*(r G/2)+d%2 = r G by omega,← eq,e]⟩

theorem circle_state (G : Graph) (hd : 7 ≤ n G) (hc : Circle G) (h : Seen G 3) :
    free G ≤ 40 * 2^(n G-7) := by
  have a := circle_separation G hc ((seen_iff G 3).mp h)
  have e : (2:Int)^n G = 2^(n G-7)*128 := by
    rw [← show n G-7+7 = n G by omega,Int.pow_add]; simp [show (2:Int)^7 = 128 by decide]
  rw [e] at a
  rw [free_eq]
  omega

theorem sharp_non_circle (d : Nat) (h : 7 ≤ d) :
    ∃ G : Graph, n G = d ∧ Seen G 3 ∧ free G = 41 * 2^(d-7) ∧ ¬Circle G := by
  obtain ⟨G,e,a,b⟩ := sharp d h
  refine ⟨G,e,a,b,fun c => ?_⟩
  have u := circle_state G (by omega) c a
  rw [e,b] at u
  have := Int.pow_pos (m:=d-7) (by decide : (0:Int)<2)
  omega

theorem closed_parity (G : Graph) : ns G % 2 = 0 ↔
    ∃ y, (Supported G.V y ∧ ∀ i ∈ G.V, G.A y i = false) ∧ y ≠ z := by
  rw [ns_eq]
  exact parity_face (whole G)

theorem correlation_free (G : Graph) (s : Vec) :
    (∀ m a, Supported G.V m → Deterministic G s m a → m = z) ↔ nul G s = 0 := by
  rw [← free_iff]
  constructor
  · intro h p hp
    have u := (y_free G s p hp).2
    have e := h _ _ u.2 ((measurement_iff G s _ _ u.2).mpr (u.1 ▸ hp))
    have hz : p.x = z := by
      have t := congrArg Pauli.x u.1
      rw [e] at t
      exact t.trans (by funext i; simp [observable,z])
    have t := ((check_bijection G s p).mp hp).2
    rw [hz,K_zero] at t
    exact t
  · intro h m a hm d
    have t := congrArg outcomeMask (h _ ((measurement_iff G s m a hm).mp d))
    funext i
    have e := congrFun t i
    cases q : s i <;> simpa [outcomeMask,observable,plus,ident,q,z] using e

theorem check_count (G : Graph) (s : Vec) :
    let L := (ker G s).map (K G)
    L.Nodup ∧ L.length = 2^nul G s ∧ ∀ p, p ∈ L ↔ Check G s p := by
  refine ⟨ndmap (sk G s).nd ?_,by rw [List.length_map,ksize],?_⟩
  · intro x hx y hy; exact (faithful G ((mk G s _).mp hx).1 ((mk G s _).mp hy).1).mp
  intro p
  rw [List.mem_map]
  constructor
  · rintro ⟨x,hx,rfl⟩
    exact (measurable_iff G s x ((mk G s _).mp hx).1).mpr hx
  intro hp
  obtain ⟨hx,e⟩ := (check_bijection G s p).mp hp
  exact ⟨_,hx,e.symm⟩

theorem closed_principal (G : Graph) (s : Vec) (hs : Supported G.V s) :
    ClosedNS G s ↔ ∀ x, Supported G.V x →
      (∀ i ∈ G.V, s i = false → x i = false) →
      (∀ i ∈ G.V, s i = true → G.A x i = x i) → x = z := by
  constructor
  · intro h x hx off on
    apply h x hx
    funext i
    by_cases hi : i ∈ G.V
    · cases e : s i <;> simp [closedRow,z,e,off i hi,on i hi]
    simp [closedRow,z,hs i hi,hx i hi]
  · intro h x hx e
    apply h x hx
    · intro i _ hi
      simpa [closedRow,z,hi] using congrFun e i
    · intro i _ hi
      have t := congrFun e i
      simp [closedRow,z,hi] at t
      grind
end GraphStateRigidity
