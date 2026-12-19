module
public import StabilizerRigidity.Pauli
public import StabilizerRigidity.Ceiling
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

end GraphStateRigidity
namespace StabilizerRigidity
open InterlaceDesert GraphStateRigidity
theorem stamp (G : Graph) (b : Basis) (x : Vec) (hx : Supported G.V x) :
    TCheck G b (K G x) ↔ x ∈ checks (graphF G) b := by
  rw [TCheck,and_iff_right (K_stabilizes G hx),ck,K_form G hx]
  change _ ↔ Supported G.V x ∧ _
  rw [and_iff_right hx]
  apply forall_congr'; intro i; apply forall_congr'; intro hi
  simp [clip,hi,E,graphF]
theorem signedChecks (G : Graph) (b : Basis) (p : Pauli) :
    TCheck G b p ↔ p.x ∈ checks (graphF G) b ∧ p = K G p.x := by
  constructor
  · intro h
    obtain ⟨u,e⟩ := (stabilizer G p).mp h.1
    exact ⟨(stamp G b _ u).mp (e ▸ h),e⟩
  rintro ⟨t,e⟩
  exact e.symm ▸ (stamp G b _ ((ck _ _ _).mp t).1).mpr t
theorem signedRank (G : Graph) (b : Basis) (k : Nat) :
    TIndependent G b k ↔ k ≤ h (graphF G) b := by
  constructor
  · rintro ⟨f,u,t,_⟩
    have d := ndC (List.nodup_range (n:=k))
    have l := (ndmap d (f:=f) (fun x hx y hy => t _ _ ((memC List.nodup_range).mp hx)
      ((memC List.nodup_range).mp hy))).length_le_of_subset (l₂:=(checks (graphF G) b).map (K G)) (by
        intro x hx; obtain ⟨v,hv,rfl⟩ := List.mem_map.mp hx
        obtain ⟨m,e⟩ := (signedChecks G b _).mp (u _ ((memC List.nodup_range).mp hv))
        exact List.mem_map.mpr ⟨_,m,e.symm⟩)
    rw [List.length_map,List.length_map,lenC,List.length_range,dim] at l
    exact Nat.le_of_not_gt (fun e => Nat.not_le_of_gt (Nat.pow_lt_pow_right (by decide : 1<2) e) l)
  intro r
  obtain ⟨f,u,t,w⟩ := (independent _ _ _).mpr r
  have m (a : Vec) (ha : Supported (List.range k) a) : Supported G.V (f a) := ((ck _ _ _).mp (u _ ha)).1
  exact ⟨fun x => K G (f x),fun a ha => (stamp G b _ (m a ha)).mpr (u _ ha),
    fun a c ha hc e => t _ _ ha hc ((faithful G (m a ha) (m c hc)).mp e),
    fun a c _ _ => by simp only [w,K_add]⟩
end StabilizerRigidity
namespace StabilizerRigidity
open InterlaceDesert
theorem cancelLine (F : Frame) (b : Basis) (i : Nat) (hi : i ∈ F.V) :
    sum3 (fun a => (-2)^h F (put b i a)) = 0 := by
  obtain ⟨a,k,t⟩ := triad F b hi
  cases a <;> simp [sum3,t,Int.pow_succ] <;> omega
theorem cancelT (F : Frame) (b : Basis) (D : Ids) (sub : D ⊆ F.V) (ne : D ≠ []) :
    total (axes D b) (fun a => (-2)^h F a) = 0 := by
  induction D generalizing b with
  | nil => contradiction
  | cons i D ih =>
    rw [axes,ta,ta]
    by_cases r : D = []
    · subst D
      simpa only [sum3,axes,tc,tn,Int.add_zero] using cancelLine F b i (sub (by simp))
    have v (a : Axis) := ih (put b i a) (fun _ g => sub (List.mem_cons_of_mem _ g)) r
    rw [v,v,v];decide
end StabilizerRigidity
