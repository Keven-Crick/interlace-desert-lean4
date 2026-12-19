module
public import InterlaceDesert.Linear
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1200000
variable (G : Graph) (s : Vec) {i j : Nat}
def Live (i : Nat) := ∃ x ∈ ker G s, phi G s x i = true
theorem dead (h : ¬Live G s i) {x : Vec} (hx : x ∈ ker G s) : phi G s x i = false :=
  Bool.eq_false_iff.mpr (fun a => h ⟨x,hx,a⟩)
theorem orth {x y : Vec} (hx : x ∈ ker G s) (hy : Supported G.V y) :
    dot G.V (phi G s x) (err G s y) = false := by
  obtain ⟨a,b⟩ := (mk G s x).mp hx
  rw [psym G s a hy]
  exact dz (fun i hi => by simp [b i hi])
theorem dual (y : Vec) (hy : Supported G.V y)
    (h : ∀ x ∈ cube G.V, dot G.V y (err G s x) = false) :
    ∃ w ∈ ker G s, ∀ i ∈ G.V, phi G s w i = y i := by
  let w := fun i => s i && y i
  have hw : Supported G.V w := fun i hi => by simp [w,hy i hi]
  have e (i : Nat) (hi : i ∈ G.V) : G.A w i = (!s i && y i) := by
    let v := fun j => !s j && y j
    have t : dot G.V y (err G s (unitV i)) =
        (dot G.V w (G.A (unitV i)) ^^ dot G.V (unitV i) v) := by
      generalize G.V = l
      induction l with
      | nil => rfl
      | cons j l ih =>
        simp only [dot,ih]
        cases k : s j <;> simp [w,v,err,k,Bool.and_comm,Bool.xor_left_comm]
    rw [h _ ((memC G.nd).mpr (su hi)),symmA G hw (su hi),du G.nd hi,du G.nd hi] at t
    simpa [v] using t.symm
  refine ⟨w,(mk G s w).mpr ⟨hw,?_⟩,?_⟩ <;> intro i hi <;>
    simp only [err,phi,e i hi] <;> cases b : s i <;> simp [w,b]
theorem liftOne (hi : i ∈ G.V) (h : ¬Live G s i) :
    ∃ x, Supported G.V x ∧ ∀ j ∈ G.V, err G s x j = unitV i j := by
  apply Classical.byContradiction
  intro bad
  let F := fun (x y : Vec) => sg (dot G.V y (err G s x ⊕ᵥ unitV i))
  have a : total (cube G.V) (fun x => total (cube G.V) (F x)) = 0 := by
    rw [te (g:=fun _ => 0) ?_,tconst,Int.mul_zero]
    intro x hx
    unfold F
    rw [fourier G.nd,ite_eq_right]
    intro e
    simp at e
    apply bad
    refine ⟨x,(memC G.nd).mp hx,fun j hj => ?_⟩
    simpa [plus] using e j hj
  rw [swapS] at a
  have b (y : Vec) (hy : y ∈ cube G.V) : total (cube G.V) (fun x => F x y) =
      total (cube G.V) (fun x => sg (dot G.V y (err G s x))) := by
    simp only [F,dp',sgx,trscale]
    by_cases t : ∃ x ∈ cube G.V, dot G.V y (err G s x) = true
    · rw [balance (subC G.nd) (f:=fun x => dot G.V y (err G s x))
        (by intro x z; rw [elin,dp']) t,Int.zero_mul]
    obtain ⟨w,hw,he⟩ := dual G s y ((memC G.nd).mp hy) (fun x hx =>
      Bool.eq_false_iff.mpr (fun e => t ⟨x,hx,e⟩))
    rw [dc G.V y (unitV i),du G.nd hi,← he i hi,dead G s h hw]
    exact Int.mul_one _
  rw [te b,swapS (cube G.V) (cube G.V) (fun y x => sg (dot G.V y (err G s x)))] at a
  simp only [fourier G.nd] at a
  rw [← tf _ _ (fun _ => ((cube G.V).length : Int)),tconst] at a
  have hp := List.length_pos_of_mem (sk G s).zero
  change ((ker G s).length : Int) * _ = 0 at a
  have hp' := List.length_pos_of_mem (subC G.nd).zero
  rcases Int.mul_eq_zero.mp a with e|e <;> omega
theorem flipAt (i : Nat) (x : Vec) : err G (unitV i ⊕ᵥ s) x i = phi G s x i ∧
    phi G (unitV i ⊕ᵥ s) x i = err G s x i := by
  cases h : s i <;> simp [err,phi,plus,unitV,h]
theorem flipOff (h : i ≠ j) (x : Vec) :
    err G (unitV i ⊕ᵥ s) x j = err G s x j ∧ phi G (unitV i ⊕ᵥ s) x j = phi G s x j := by
  simp [err,phi,plus,unitV,beq_eq_false_iff_ne.mpr h]
theorem moved {x : Vec} (hx : x ∈ ker G (unitV i ⊕ᵥ s)) :
    ∀ j ∈ G.V, err G s x j = (unitV i j && err G s x i) := by
  intro j hj
  by_cases e : i=j
  · subst j; simp [unitV]
  rw [← (flipOff G s e x).1,((mk G _ _).mp hx).2 j hj]
  simp [unitV,beq_eq_false_iff_ne.mpr e]
theorem liveSwitch (hi : i ∈ G.V) : Live G (unitV i ⊕ᵥ s) i ↔ ¬Live G s i := by
  constructor
  · rintro ⟨x,hx,h⟩ ⟨y,hy,g⟩
    rw [(flipAt G s i x).2] at h
    have a := orth G s hy ((mk G _ _).mp hx).1
    have b : dot G.V (err G s x) (phi G s y) = dot G.V (unitV i) (phi G s y) := by
      have e : ∀ j ∈ G.V, err G s x j = unitV i j := fun j hj => by rw [moved G s hx j hj,h]; simp
      generalize G.V = l at e ⊢
      induction l with
      | nil => rfl
      | cons j l ih => rw [dot,dot,e j (by simp),ih fun k hk => e k (by simp [hk])]
    rw [dc,b,du G.nd hi,g] at a
    contradiction
  intro h
  obtain ⟨x,hx,e⟩ := liftOne G s hi h
  have a := palt G s hx
  have b : dot G.V (err G s x) (phi G s x) = dot G.V (unitV i) (phi G s x) := by
    generalize G.V = l at e ⊢
    induction l with
    | nil => rfl
    | cons j l ih => rw [dot,dot,e j (by simp),ih fun k hk => e k (by simp [hk])]
  rw [dc,b,du G.nd hi] at a
  refine ⟨x,(mk G _ _).mpr ⟨hx,?_⟩,by rw [(flipAt G s i x).2,e i hi]; simp [unitV]⟩
  intro j hj
  by_cases q : i=j
  · subst j; exact (flipAt G s i x).1.trans a
  rw [(flipOff G s q x).1,e j hj]; simp [unitV,beq_eq_false_iff_ne.mpr q]
theorem downKer (hi : i ∈ G.V) (h : Live G s i) {x : Vec} :
    x ∈ ker G (unitV i ⊕ᵥ s) ↔ x ∈ ker G s ∧ phi G s x i = false := by
  constructor
  · intro hx
    have b := dead G _ (fun g => (liveSwitch G s hi).mp g h) hx
    rw [(flipAt G s i x).2] at b
    exact ⟨(mk G s x).mpr ⟨((mk G _ x).mp hx).1,fun j hj => by rw [moved G s hx j hj,b]; simp⟩,
      (flipAt G s i x).1.symm.trans (((mk G _ x).mp hx).2 i hi)⟩
  rintro ⟨hx,b⟩
  obtain ⟨c,d⟩ := (mk G s x).mp hx
  refine (mk G _ x).mpr ⟨c,fun j hj => ?_⟩
  by_cases e : i=j
  · subst j; exact (flipAt G s i x).1.trans b
  exact (flipOff G s e x).1.trans (d j hj)
theorem down (hi : i ∈ G.V) (h : Live G s i) : nul G (unitV i ⊕ᵥ s) + 1 = nul G s := by
  have a := half (sk G s) (f:=fun x => phi G s x i)
    (fun x y => by rw [plin]; rfl) h
  have b := neqperm (sk G (unitV i ⊕ᵥ s)).nd (ndf (sk G s).nd (fun x => !(phi G s x i)))
    (by intro x; simp [downKer G s hi h])
  rw [← b.length_eq,ksize,ksize,Nat.mul_comm,← Nat.pow_succ] at a
  simpa only [Nat.log2_two_pow] using congrArg Nat.log2 a
theorem up (hi : i ∈ G.V) (h : ¬Live G s i) : nul G (unitV i ⊕ᵥ s) = nul G s + 1 := by
  simpa using (down G _ hi ((liveSwitch G s hi).mpr h)).symm
theorem step (hi : i ∈ G.V) : nul G (unitV i ⊕ᵥ s) + 1 = nul G s ∨
    nul G (unitV i ⊕ᵥ s) = nul G s + 1 := by
  by_cases h : Live G s i
  · exact .inl (down G s hi h)
  exact .inr (up G s hi h)
end InterlaceDesert
