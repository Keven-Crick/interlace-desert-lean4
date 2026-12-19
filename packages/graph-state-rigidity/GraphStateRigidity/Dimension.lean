module
public import GraphStateRigidity.Quantum
public import GraphStateRigidity.Circle
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert Classical
set_option maxHeartbeats 1200000

/-- Successively split by a live coordinate. This constructs the injection,
    including the zero-dimensional case, from the size inequality alone. -/
theorem linear_injection (k : Nat) (L : List Vec) (a : Sub L) (c : 2^k ≤ L.length) :
    ∃ F : Vec → Vec, (∀ x, F x ∈ L) ∧
      (∀ x y, F x = F y → ∀ i, i < k → x i = y i) ∧
      (∀ x y, F (x ⊕ᵥ y) = F x ⊕ᵥ F y) := by
  induction k generalizing L with
  | zero => exact ⟨fun _ => z,fun _ => a.zero,by intro x y _ i hi; omega,fun _ _ => (xx z).symm⟩
  | succ k ih =>
    have ex : ∃ i, ∃ u ∈ L, u i = true := by
      apply Classical.byContradiction
      intro t
      have e := a.nd.length_le_of_subset (l₂:=[z]) (by
        intro x hx
        exact List.mem_singleton.mpr (funext fun i =>
          Bool.eq_false_iff.mpr (fun h => t ⟨i,x,hx,h⟩)))
      rw [Nat.pow_succ] at c
      have := Nat.two_pow_pos k
      simp only [List.length_singleton] at e; omega
    obtain ⟨i,u,hu,b⟩ := ex
    let H := L.filter (fun x => !(x i))
    have he : 2 * H.length = L.length := half a (f:=fun x => x i) (fun _ _ => rfl) ⟨u,hu,b⟩
    have hs : Sub H := by
      refine ⟨ndf a.nd _,by simp [H,a.zero,z],?_⟩
      intro v w hv hw
      simp [H] at hv hw
      simp [H,plus,hv.2,hw.2,a.add hv.1 hw.1]
    obtain ⟨F,hF,inj,lin⟩ := ih H hs (by rw [Nat.pow_succ] at c; omega)
    have m (x : Vec) : F x ∈ L ∧ F x i = false := by simpa [H] using hF x
    refine ⟨fun x => (if x k then u else z) ⊕ᵥ F x,?_,?_,?_⟩
    · intro x
      dsimp only
      split <;> exact a.add (by first | exact hu | exact a.zero) (m x).1
    · intro x y h j hj
      dsimp only at h
      have t : x k = y k := by
        have g := congrFun h i
        cases p : x k <;> cases q : y k <;> simp [plus,p,q,b,z,(m x).2,(m y).2] at g ⊢
      by_cases l : j=k
      · exact l.symm ▸ t
      rw [t] at h
      exact inj x y (injp _ h) j (by omega)
    · intro x y
      dsimp only; rw [lin]; funext j
      cases h : x k <;> cases e : y k <;>
        simp [plus,h,e,z,Bool.xor_left_comm,Bool.xor_comm]

theorem independent_iff (G : Graph) (s : Vec) (k : Nat) : Indep G s k ↔ k ≤ nul G s := by
  constructor
  · rintro ⟨F,ok,inj,_⟩
    have nd := ndmap (ndC (List.nodup_range (n:=k))) (f:=fun a => (F a).x) (by
      intro a ha b hb he
      have u := (memC List.nodup_range).mp ha
      have v := (memC List.nodup_range).mp hb
      apply inj _ _ u v
      have e := ((check_bijection G s _).mp (ok _ u)).2
      have d := ((check_bijection G s _).mp (ok _ v)).2
      exact e.trans ((congrArg (K G) he).trans d.symm))
    have le := nd.length_le_of_subset (l₂:=ker G s) (by
      intro x hx
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
      exact ((check_bijection G s _).mp (ok _ ((memC List.nodup_range).mp ha))).1)
    rw [List.length_map,lenC,List.length_range,ksize] at le
    by_cases h : k ≤ nul G s
    · exact h
    have b := Nat.pow_le_pow_right (n:=2) (i:=nul G s + 1) (j:=k) (by decide) (by omega)
    rw [Nat.pow_succ] at b
    have := Nat.two_pow_pos (nul G s)
    omega
  · intro hk
    obtain ⟨F,ok,inj,lin⟩ := linear_injection k (ker G s) (sk G s) (by
      rw [ksize]; exact Nat.pow_le_pow_right (by decide) hk)
    have u (a : Vec) := ((mk G s _).mp (ok a)).1
    refine ⟨fun a => K G (F a),fun a _ => (measurable_iff G s _ (u a)).mpr (ok a),?_,?_⟩
    · intro a b ha hb h
      have t := inj _ _ ((faithful G (u a) (u b)).mp h)
      funext i
      by_cases hi : i < k
      · exact t i hi
      rw [ha i (by simp [hi]),hb i (by simp [hi])]
    · intro a b _ _; dsimp only; rw [lin,K_add]

theorem expand_support (G : Graph) (S : Setting G) : Supported G.V (expand G S) := by
  intro i hi
  unfold expand
  exact dite_eq_right (mt List.idxOf_lt_length_iff.mp hi)
theorem read_expand (G : Graph) (S : Setting G) : readSetting G (expand G S) = S := by
  funext i
  unfold readSetting expand
  have e : G.V.idxOf (G.V.get i) = i.val := G.nd.idxOf_getElem _ i.isLt
  have b : G.V.idxOf (G.V.get i) < G.V.length := e.symm ▸ i.isLt
  rw [dite_eq_left b]
  exact congrArg S (Fin.ext e)
theorem expand_read (G : Graph) (s : Vec) (hs : Supported G.V s) :
    expand G (readSetting G s) = s := by
  funext i; unfold expand
  split
  next hi => exact congrArg s (List.getElem_idxOf hi)
  next hi => exact (hs _ (mt List.idxOf_lt_length_iff.mpr hi)).symm

theorem settings_complete (G : Graph) :
    (settings G).Nodup ∧ (settings G).length = 2^n G ∧ ∀ S, S ∈ settings G := by
  refine ⟨ndmap (ndC G.nd) ?_,by simp [settings,n],?_⟩
  · intro x hx y hy h
    have p := congrArg (expand G) h
    rwa [expand_read G _ ((memC G.nd).mp hx),expand_read G _ ((memC G.nd).mp hy)] at p
  intro S
  exact List.mem_map.mpr ⟨_,(memC G.nd).mpr (expand_support G S),read_expand G S⟩

theorem seen_iff (G : Graph) (k : Nat) : Seen G k ↔ High G k := by
  constructor
  · rintro ⟨S,h⟩
    exact ⟨_,expand_support G S,(independent_iff G _ k).mp h⟩
  · rintro ⟨s,hs,kb⟩
    exact ⟨readSetting G s,by rw [expand_read G s hs,independent_iff]; exact kb⟩

theorem multiplicity (G : Graph) (k : Nat) (h : Seen G k) :
    (2:Int)^(n G - (2^k - 1)) ≤ many G k := by
  obtain ⟨s,hs,hk⟩ := (seen_iff G k).mp h
  have hm := manyFace G s G.V (whole G) k hk
  have e := shiftF G z (whole G) hs (reaches k)
  rw [zz,full] at e
  have count : many G k = spectrum G (reaches k) := by
    unfold many settings spectrum
    rw [tm]
    apply te
    intro x hx
    rw [expand_read G _ ((memC G.nd).mp hx)]
    simp [independent_iff,reaches]
  rw [e] at hm
  rw [count,show n G - (2^k - 1) = n G + 1 - 2^k by have := Nat.two_pow_pos k; omega]
  exact hm

theorem free_iff (G : Graph) (s : Vec) :
    (∀ p, Check G s p → p = ident) ↔ nul G s = 0 := by
  have h0 : (∀ x ∈ ker G s, x=z) ↔ nul G s = 0 := by
    constructor
    · intro h
      have e := neqperm (sk G s).nd (m:=[z]) (by simp) (by
        intro x; rw [List.mem_singleton]; exact ⟨h x,by rintro rfl; exact (sk G s).zero⟩)
      unfold nul; rw [e.length_eq]; rfl
    · intro h x hx
      by_cases e : x=z
      · exact e
      have b := ((List.nodup_cons (l:=[z]) (a:=x)).mpr ⟨by simp [e],by simp⟩).length_le_of_subset
        (l₂:=ker G s) (by
          intro y hy; rcases List.mem_cons.mp hy with rfl|hy
          · exact hx
          rw [List.mem_singleton.mp hy]; exact (sk G s).zero)
      rw [ksize,h] at b; contradiction
  rw [← h0]
  constructor
  · intro h x hx
    have u := ((mk G s _).mp hx).1
    exact (faithful G u (sz _)).mp ((h _ ((measurable_iff G s _ u).mpr hx)).trans (K_zero G).symm)
  · intro h p hp
    obtain ⟨a,e⟩ := (check_bijection G s p).mp hp
    exact e.trans ((congrArg (K G) (h _ a)).trans (K_zero G))

theorem free_eq (G : Graph) : free G = c G 0 := by
  unfold free settings c spectrum
  rw [tm]
  apply te
  intro s hs
  rw [expand_read G _ ((memC G.nd).mp hs)]
  simp [free_iff,hit]

theorem ceiling (G : Graph) (h : Seen G 3) : 128 * free G ≤ 41 * 2^n G := by
  rw [free_eq]; exact globalUpper G ((seen_iff G 3).mp h)
theorem sharp (d : Nat) (h : 7 ≤ d) :
    ∃ G : Graph, n G = d ∧ Seen G 3 ∧ free G = 41 * 2^(d-7) := by
  obtain ⟨G,e,a,b,_⟩ := sharp_41_128 d h
  obtain ⟨x,hx,t⟩ := (highC G 3).mp (by rw [b]; exact Int.pow_pos (by decide))
  rw [qzero] at a
  exact ⟨G,e,(seen_iff G 3).mpr ⟨x,hx,by omega⟩,by rw [free_eq,a]⟩
end GraphStateRigidity
