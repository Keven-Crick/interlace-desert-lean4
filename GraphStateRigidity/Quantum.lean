module
public import GraphStateRigidity.Pauli
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert
set_option maxHeartbeats 1500000
variable {G : Graph} {x y : Vec}

theorem amplitude (G : Graph) (hx : Supported G.V x) (hy : Supported G.V y) :
    edges G G.V (x ⊕ᵥ y) = (edges G G.V x ^^ dot G.V (clip G.V (G.A x)) y ^^ edges G G.V y) := by
  have e := congrArg Pauli.neg (K_add G x y)
  rw [K_form G (hx.add hy),K_form G hx,K_form G hy] at e
  simpa [mul,Bool.xor_left_comm,Bool.xor_comm] using e
theorem K_stabilizes (G : Graph) (hx : Supported G.V x) : stabilizes G (K G x) := by
  rw [K_form G hx]
  exact ⟨⟨hx,rs _ _⟩,rfl,fun b hb => (amplitude G hx hb).symm⟩

theorem stabilizer (G : Graph) (p : Pauli) :
    stabilizes G p ↔ Supported G.V p.x ∧ p = K G p.x := by
  constructor
  · rintro ⟨⟨hx,hz⟩,l,h⟩
    have edge0 : edges G G.V z = false := by
      have u := congrArg Pauli.neg (K_form G (sz G.V))
      rw [K_zero] at u
      exact u.symm
    have e := h z (sz _)
    rw [z',edge0,dz (y:=z) (by intro i _; simp [z])] at e
    simp only [Bool.xor_false] at e
    refine ⟨hx,?_⟩
    rw [K_form G hx]
    refine extP l e rfl ?_
    funext i
    change p.zz i = clip G.V (G.A p.x) i
    by_cases hi : i ∈ G.V
    · have ht := h (unitV i) (su hi)
      rw [amplitude G hx (su hi),e,dc G.V p.zz,du G.nd hi,
        dc G.V (clip G.V (G.A p.x)),du G.nd hi] at ht
      grind
    simp [hz _ hi,clip,hi]
  · rintro ⟨hx,e⟩
    exact e.symm ▸ K_stabilizes G hx

theorem faithful (G : Graph) (hx : Supported G.V x) (hy : Supported G.V y) :
    K G x = K G y ↔ x = y := by
  refine ⟨fun h => ?_, by rintro rfl; rfl⟩
  rw [K_form G hx,K_form G hy] at h
  exact congrArg Pauli.x h

theorem principal (G : Graph) (s x : Vec) :
    x ∈ ker G s ↔ Supported G.V x ∧
    (∀ i ∈ G.V, s i = false → x i = false) ∧ (∀ i ∈ G.V, s i = true → G.A x i = false) := by
  rw [mk]
  constructor
  · rintro ⟨hx,e⟩
    exact ⟨hx,fun i hi h => by simpa [err,h] using e i hi,
      fun i hi h => by simpa [err,h] using e i hi⟩
  · rintro ⟨hx,e,d⟩
    refine ⟨hx,fun i hi => ?_⟩
    cases t : s i <;> simp [err,t,e i hi,d i hi]

theorem measurable_iff (G : Graph) (s x : Vec) (hx : Supported G.V x) :
    Check G s (K G x) ↔ x ∈ ker G s := by
  rw [Check,and_iff_right (K_stabilizes G hx),mk,and_iff_right hx,K_form G hx]
  unfold compatible
  apply forall_congr'
  intro i
  apply forall_congr'
  intro hi
  cases t : s i <;> simp [err,t,clip,hi]

theorem check_bijection (G : Graph) (s : Vec) (p : Pauli) :
    Check G s p ↔ p.x ∈ ker G s ∧ p = K G p.x := by
  constructor
  · rintro ⟨h,c⟩
    obtain ⟨hs,e⟩ := (stabilizer G p).mp h
    exact ⟨(measurable_iff G s _ hs).mp (e ▸ (show Check G s p from ⟨h,c⟩)),e⟩
  · rintro ⟨h,e⟩
    exact e.symm ▸ (measurable_iff G s _ ((mk G s _).mp h).1).mpr h

theorem y_free (G : Graph) (s : Vec) (p : Pauli) (h : Check G s p) :
    (∀ i, (p.x i && p.zz i) = false) ∧
    p = observable s (outcomeMask p) p.neg ∧ Supported G.V (outcomeMask p) := by
  obtain ⟨⟨⟨hx,hz⟩,lo,_⟩,b⟩ := h
  have step (i : Nat) : (if s i then p.zz i = false else p.x i = false) := by
    by_cases hi : i ∈ G.V
    · exact b i hi
    simp [hx _ hi,hz _ hi]
  refine ⟨?_,?_,hx.add hz⟩
  · intro i; specialize step i; split at step <;> simp [step]
  · refine extP lo rfl ?_ ?_ <;> funext i <;> specialize step i <;>
      cases e : s i <;> simp [e] at step <;> simp [observable,outcomeMask,plus,e,step]

theorem parity_check (G : Graph) (s : Vec) (x : Vec) (hx : Supported G.V x) :
    (∃ m, Supported G.V m ∧ K G x = observable s m (edges G G.V x)) ↔ x ∈ ker G s := by
  rw [← measurable_iff G s x hx]
  constructor
  · rintro ⟨m,_,he⟩
    refine ⟨K_stabilizes G hx,?_⟩
    rw [he]; intro i _; cases t : s i <;> simp [observable,t]
  · intro h
    obtain ⟨_,e,hm⟩ := y_free G s (K G x) h
    exact ⟨_,hm,by simpa [K_form G hx] using e⟩

theorem outcome_faithful (G : Graph) (s : Vec) (p q : Pauli) (hp : Check G s p)
    (hq : Check G s q) (he : outcomeMask p = outcomeMask q) : p = q := by
  have eq : p.x = q.x := by
    have a := congrArg Pauli.x (y_free G s p hp).2.1
    have b := congrArg Pauli.x (y_free G s q hq).2.1
    rw [he] at a
    exact a.trans b.symm
  exact ((check_bijection G s p).mp hp).2.trans
    ((congrArg (K G) eq).trans ((check_bijection G s q).mp hq).2.symm)

theorem check_closed (G : Graph) (s : Vec) (p q : Pauli) (hp : Check G s p)
    (hq : Check G s q) : Check G s (mul G p q) ∧
    outcomeMask (mul G p q) = outcomeMask p ⊕ᵥ outcomeMask q := by
  obtain ⟨a,e⟩ := (check_bijection G s p).mp hp
  obtain ⟨b,d⟩ := (check_bijection G s q).mp hq
  have h := (sk G s).add a b
  constructor
  · have t : mul G p q = K G (p.x ⊕ᵥ q.x) := by
      rw [K_add]; exact (congrArg (fun v => mul G v q) e).trans (congrArg (mul G (K G p.x)) d)
    rw [t]
    exact (measurable_iff G s _ ((mk G s _).mp h).1).mpr h
  · funext i; simp [outcomeMask,mul,plus,Bool.xor_left_comm]
end GraphStateRigidity
