module
public import StabilizerHalfLaw.Weights
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
set_option maxHeartbeats 2000000

theorem sliceBit {L : List Vec} (a : InterlaceDesert.Sub L)
    (f : Vec → Bool) (lin : ∀ x y, f (x ⊕ᵥ y) = (f x ^^ f y)) :
    ∃ K, InterlaceDesert.Sub K ∧ L.length ≤ 2*K.length ∧ ∀ x ∈ K, x ∈ L ∧ f x = false := by
  by_cases h : ∃ x ∈ L, f x = true
  · have q : f z = false := by simpa using lin z z
    refine ⟨L.filter (fun x => !(f x)),⟨ndf a.nd _,by simp [a.zero,q],?_⟩,
      Nat.le_of_eq (half a lin h).symm,by simp⟩
    intro x y hx hy
    simp at hx hy
    simp [a.add hx.1 hy.1,lin,hx.2,hy.2]
  exact ⟨L,a,by omega,fun x hx => ⟨hx,Bool.eq_false_iff.mpr fun t => h ⟨x,hx,t⟩⟩⟩

theorem shorten (F : Frame) (D : Ids) :
    ∃ K, InterlaceDesert.Sub K ∧ (cube F.V).length ≤ 4^D.length*K.length ∧
    ∀ x ∈ K, Supported F.V x ∧ ∀ i ∈ D, F.X x i = false ∧ F.Z x i = false := by
  induction D with
  | nil => exact ⟨_,subC F.nd,by simp,fun x hx => ⟨(memC F.nd).mp hx,by simp⟩⟩
  | cons i D ih =>
    obtain ⟨L,l,u,t⟩ := ih
    obtain ⟨M,m,v,r⟩ := sliceBit l (fun x => F.X x i) (fun x y => congrFun (F.lx x y) i)
    obtain ⟨K,k,w,s⟩ := sliceBit m (fun x => F.Z x i) (fun x y => congrFun (F.lz x y) i)
    refine ⟨K,k,?_,?_⟩
    · rw [List.length_cons,Nat.pow_succ,Nat.mul_assoc]
      exact Nat.le_trans u (Nat.mul_le_mul_left _ (by omega))
    intro x hx
    obtain ⟨b,c⟩ := s x hx
    obtain ⟨d,e⟩ := r x b
    refine ⟨(t x d).1,?_⟩
    intro j hj
    rcases List.mem_cons.mp hj with rfl|h
    · exact ⟨e,c⟩
    exact (t x d).2 j h

theorem two_words {L : List Vec} (a : InterlaceDesert.Sub L) (l : 2 < L.length) :
    ∃ x ∈ L, ∃ y ∈ L, x ≠ z ∧ y ≠ z ∧ x ⊕ᵥ y ≠ z := by
  obtain ⟨x,b,c⟩ : ∃ x ∈ L, x ≠ z := by
    apply Classical.byContradiction;intro h
    have e := a.nd.length_le_of_subset (l₂:=[z]) (by
      intro x hx
      exact List.mem_singleton.mpr (Classical.byContradiction fun v => h ⟨x,hx,v⟩))
    simp at e;omega
  refine ⟨x,b,?_⟩
  apply Classical.byContradiction;intro h
  have e := a.nd.length_le_of_subset (l₂:=[x,z]) (by
    intro y hy
    by_cases p : y = x
    · simp [p]
    by_cases q : y = z
    · simp [q]
    exact False.elim (h ⟨y,hy,c,q,fun s => p (by simpa [s] using (cancel x y).symm)⟩))
  simp at e;omega

theorem cross (a b c d : Bool) (u : (a || b) = true) (v : (c || d) = true)
    (w : ((a ^^ c) || (b ^^ d)) = true) : ((a && d) ^^ (c && b)) = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

theorem crossOdd (X Z Y W : Vec) (D : Ids)
    (t : ∀ i ∈ D, ((X i && W i) ^^ (Y i && Z i)) = true) :
    (dot D X W ^^ dot D Y Z) = decide (D.length%2 = 1) := by
  induction D with
  | nil => rfl
  | cons i D ih =>
    have b (x y z w : Bool) : ((x ^^ y) ^^ (z ^^ w)) = ((x ^^ z) ^^ (y ^^ w)) := by
      simp [Bool.xor_left_comm]
    rw [dot,dot,b,t i (by simp),ih (fun j hj => t j (by simp [hj]))]
    rw [Bool.eq_iff_iff]; simp;omega

theorem zero_iff (F : Frame) (x : Vec) (hx : Supported F.V x) : wt F x = 0 ↔ x = z := by
  constructor
  · intro h
    apply F.full x hx
    simpa [wt,List.filter_eq_nil_iff] using h
  rintro rfl
  have a : F.X z = z := by simpa using F.lx z z
  have b : F.Z z = z := by simpa using F.lz z z
  simp [wt,a,b,z]

/-- Killing three sites leaves at least four words. If all nonzero words
    had weight at least five, two independent survivors would anticommute. -/
theorem optimal_distance (F : Frame) (n8 : F.V.length = 8) :
    ∃ x, Supported F.V x ∧ x ≠ z ∧ 1 ≤ wt F x ∧ wt F x ≤ 4 := by
  obtain ⟨a,U,f⟩ := List.exists_cons_of_ne_nil (l:=F.V) (by intro e; simp [e] at n8)
  obtain ⟨b,V,g⟩ := List.exists_cons_of_ne_nil (l:=U) (by intro e; simp [f,e] at n8)
  obtain ⟨c,D,j⟩ := List.exists_cons_of_ne_nil (l:=V) (by intro e; simp [f,g,e] at n8)
  rw [g,j] at f
  have d : D.length = 5 := by simpa [f] using n8
  obtain ⟨K,k,s,r⟩ := shorten F [a,b,c]
  rw [lenC,n8] at s
  change 256 ≤ 64*K.length at s
  obtain ⟨x,hx,y,hy,u,v,w⟩ := two_words k (by omega)
  apply Classical.byContradiction
  intro bad
  have full (t : Vec) (ht : t ∈ K) (ne : t ≠ z) : ∀ i ∈ D, (F.X t i || F.Z t i) = true := by
    obtain ⟨st,p⟩ := r t ht
    have e : wt F t ≠ 0 := fun q => ne ((zero_iff F t st).mp q)
    have h : 5 ≤ wt F t := by
      apply Nat.le_of_not_lt; intro l;exact bad ⟨t,st,ne,by omega,by omega⟩
    have ha := p a (by simp)
    have hb := p b (by simp)
    have hc := p c (by simp)
    simp only [wt,f,List.filter_cons,ha.1,ha.2,hb.1,hb.2,hc.1,hc.2,
      Bool.false_or,Bool.false_eq_true,↓reduceIte] at h
    apply List.length_filter_eq_length_iff.mp
    exact Nat.le_antisymm (List.length_filter_le _ _) (d ▸ h)
  have eq := crossOdd (F.X x) (F.Z x) (F.X y) (F.Z y) D (by
    intro i hi
    apply cross _ _ _ _ (full x hx u i hi) (full y hy v i hi)
    simpa [F.lx,F.lz,plus] using full _ (k.add hx hy) w i hi)
  rw [d] at eq
  have e := F.iso x y (r x hx).1 (r y hy).1
  have p := (r x hx).2
  have ha := p a (by simp)
  have hb := p b (by simp)
  have hc := p c (by simp)
  simp [f,dot,ha.1,ha.2,hb.1,hb.2,hc.1,hc.2] at e
  simp [e] at eq
end StabilizerHalfLaw
