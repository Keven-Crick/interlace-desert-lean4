module
public import StabilizerRigidity.Signed
public import StabilizerRigidity.Cliff
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1800000
def xz (s : Vec) : Basis := fun i => if s i then .X else .Z
theorem xzE (G : Graph) (s x : Vec) : E (graphF G) (xz s) x = err G s x := by
  funext i
  cases t : s i <;> simp [E,graphF,xz,t,row,err]
theorem xzH (G : Graph) (s : Vec) : h (graphF G) (xz s) = nul G s := by
  simp only [h,checks,xzE,nul,ker];rfl
theorem shortDot {D : Ids} (d : D.Nodup) {i : Nat} (hi : i ∈ D) {x : Vec}
    (u : Supported (D.erase i) x) (y : Vec) : dot D x y = dot (D.erase i) x y := by
  have t : ∀ {l r : Ids}, l.Perm r → dot l x y = dot r x y := by
    intro l r e
    induction e with
    | nil => rfl
    | cons i e ih => rw [dot,dot,ih]
    | swap => simp [dot,Bool.xor_left_comm]
    | trans _ _ h g => exact h.trans g
  rw [t (List.perm_cons_erase hi),dot,u i (d.not_mem_erase),Bool.false_and,Bool.false_xor]
theorem paired (G : Graph) (s : Vec) (y : Vec) (l : Ids) :
    dot l (E (graphF G) (xz s) y) (P (graphF G) (xz s) y) = dot l y (G.A y) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    rw [dot,dot,ih]
    cases t : s i <;> simp [E,P,graphF,xz,t,row,other,Bool.and_comm]
theorem binaryMinor (G : Graph) (s : Vec) (u : nul G s = 0) {i : Nat} (hi : i ∈ G.V) :
    ∃ H : Graph, H.V = G.V.erase i ∧ ∀ t, Supported H.V t → nul H t = nul G (s ⊕ᵥ t) := by
  obtain ⟨f,p,m,l,g⟩ := invertE (graphF G) (xz s) ((xzH _ _).trans u)
  let A := fun x => P (graphF G) (xz s) (f x)
  have alt (x : Vec) (hx : Supported (G.V.erase i) x) : dot (G.V.erase i) x (A x) = false := by
    rw [← shortDot G.nd hi hx,← onD (D:=G.V) (g x),paired G s (f x),G.alt _ (m _)]
  let H : Graph := ⟨G.V.erase i,G.nd.erase i,A,by intro x y; unfold A; rw [l,linP],alt⟩
  refine ⟨H,rfl,fun t ht => ?_⟩
  have a : Valid G H.V := cutV G (whole G) i
  have e (x : Vec) (j : Nat) (hj : j ∈ G.V) : err G (s ⊕ᵥ t) (f x) j = err H t x j := by
    change _ = if t j then P (graphF G) (xz s) (f x) j else x j
    rw [← g x j hj]
    cases b : s j <;> cases c : t j <;> simp [E,P,graphF,xz,b,c,row,other,err,plus]
  have q : (ker H t).Perm ((cube G.V).filter (fun x =>
       G.V.all (fun j => !(err G (s ⊕ᵥ t) (f x) j)))) := by
    apply neqperm (sk H t).nd (ndf (ndC G.nd) _)
    intro x; rw [mk,List.mem_filter,memC G.nd]
    simp only [List.all_eq_true,Bool.not_eq_true']
    constructor
    · rintro ⟨r,w⟩
      refine ⟨r.mono a.sub,fun j hj => ?_⟩
      rw [e _ _ hj]
      by_cases b : j ∈ H.V
      · exact w _ b
      simp [err,ht j b,r j b]
    rintro ⟨r,w⟩
    refine ⟨fun j hj => ?_,fun j hj => (e _ _ (a.sub hj)).symm.trans (w _ (a.sub hj))⟩
    by_cases c : j ∈ G.V
    · have z := w _ c; rw [e _ _ c] at z; simpa [err,ht j hj] using z
    exact r _ c
  have w := p.filter (fun x => G.V.all fun j => !(err G (s ⊕ᵥ t) x j))
  rw [List.filter_map] at w
  have y := w.length_eq; rw [List.length_map] at y
  exact congrArg Nat.log2 (q.length_eq.trans y)
theorem realize (G : Graph) (s : Vec) (k : 4 ≤ nul G s) {i : Nat} (hi : i ∈ G.V)
    (h : HasZero G s (G.V.erase i)) :
    ∃ H : Graph, n H + 1 = n G ∧ High H 4 ∧ face G s (G.V.erase i) (hit 0) = c H 0 := by
  have v := cutV G (whole G) i
  obtain ⟨x,hx,r⟩ := h
  obtain ⟨H,w,b⟩ := binaryMinor G _ r hi
  have d : n H + 1 = n G := by
    have := List.length_pos_of_mem hi
    rw [n,n,w,List.length_erase_of_mem hi];omega
  have m : High H 4 := by
    have hx' : Supported H.V x := w.symm ▸ hx
    refine ⟨x,hx',?_⟩
    rw [b _ hx',assoc,xx,z'];exact k
  refine ⟨H,d,m,?_⟩
  rw [← shiftF G s v hx]
  unfold c spectrum; rw [w]
  apply te; intro t ht
  exact congrArg _ (b t (w.symm ▸ (memC v.nd).mp ht)).symm
theorem recur (G : Graph) (a : High G 4) (U : Int) (pos : 0 ≤ U)
    (cut : ∀ H : Graph, n H + 1 = n G → High H 4 → c H 0 ≤ U) :
    128*c G 0 ≤ 128*U + 41*2^(n G - 1) := by
  obtain ⟨s,hs,k⟩ := a
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil (l:=G.V) (by
    intro g
    have t : s = z := funext fun i => hs i (by simp [g])
    rw [t,zeroN] at k; contradiction)
  have v := cutV G (whole G) i
  have y := shiftF G z (whole G) hs (hit 0)
  rw [zz,full,splitF G s (whole G) hi] at y
  have q := desert G (unitV i ⊕ᵥ s) _ v (by have := step G s hi;omega)
  have u : face G s (G.V.erase i) (hit 0) ≤ U := by
    by_cases h : HasZero G s (G.V.erase i)
    · obtain ⟨x,hx,r⟩ := h
      obtain ⟨H,d,m,e⟩ := realize G s k hi ⟨x,hx,r⟩
      rw [e];exact cut H d m
    rw [vanish G s v h];exact pos
  rw [List.length_erase_of_mem hi] at q
  unfold c n;omega
theorem global4 (G : Graph) (a : High G 4) :
    32768*c G 0 ≤ 10455*2^n G ∧ (n G ≤ 7 → 4*c G 0 ≤ 2^n G) := by
  obtain ⟨s,hs,k⟩ := a
  have t := bound4 G s _ (whole G) k
  have u := shiftF G z (whole G) hs (hit 0)
  rw [zz,full] at u; rw [u] at t; exact t
theorem reduce4 (G : Graph) (a : High G 4) (l : 15 < n G) :
    ∃ H : Graph, n H + 1 = n G ∧ High H 4 ∧ c G 0 ≤ 2*c H 0 := by
  obtain ⟨s,hs,k⟩ := a
  obtain ⟨x,hx,ne,b⟩ : ∃ x, Supported G.V x ∧ x ≠ z ∧ 4 ≤ nul G (s ⊕ᵥ x) := by
    apply Classical.byContradiction; intro w
    have p : Alone G s G.V := by
      intro x hx ne; have t : ¬4 ≤ nul G (s ⊕ᵥ x) := fun t => w ⟨_,hx,ne,t⟩;omega
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil (l:=G.V) (by unfold n at l; rintro e; simp [e] at l)
    have u : ¬4 ≤ nul G (s ⊕ᵥ unitV i) := fun t => w ⟨_,su hi,by intro e; have := congrFun e i; simp [unitV,z] at this,t⟩
    rw [comm] at u
    have t := step G s hi
    have g := InterlaceDesert.boundSep G s (whole G) (separated G s (whole G) p)
    rw [show nul G s = 4 by omega] at g;unfold n at l;omega
  obtain ⟨i,hi,t⟩ := cutVec hx ne
  have y := shiftF G z (whole G) hs (hit 0)
  rw [zz,full,splitF G s (whole G) hi,← shiftF G (unitV i ⊕ᵥ s) (cutV G (whole G) i) t,flipCancel] at y
  have pos : 1 ≤ spectrum G (hit 0) := by
    have zt := oneTerm (ndC G.nd) (subC G.nd).zero (fun x => hit 0 (nul G x)) (by
      intro _ _;unfold hit;split <;> omega)
    rw [zeroN] at zt;exact zt
  have take (r : Vec) (g : 4 ≤ nul G r) (q : spectrum G (hit 0) ≤ 2*face G r (G.V.erase i) (hit 0)) :
      ∃ H : Graph, n H + 1 = n G ∧ High H 4 ∧ c G 0 ≤ 2*c H 0 := by
    have ex : HasZero G r (G.V.erase i) := by
      apply Classical.byContradiction; intro e
      rw [vanish G r (cutV G (whole G) i) e] at q;omega
    obtain ⟨H,d,m,e⟩ := realize G r g hi ex
    rw [e] at q; exact ⟨H,d,m,q⟩
  by_cases e : spectrum G (hit 0) ≤ 2*face G s (G.V.erase i) (hit 0)
  · exact take s k e
  exact take _ b (by omega)
def capA (x : Vec) : Vec
| 0 => x 4 ^^ x 5 ^^ x 6
| 1 => x 4 ^^ x 5
| 2 => x 4 ^^ x 6
| 3 => x 5 ^^ x 6
| 4 => x 0 ^^ x 1 ^^ x 2 ^^ x 6
| 5 => x 0 ^^ x 1 ^^ x 3
| 6 => x 0 ^^ x 2 ^^ x 3 ^^ x 4
| _ => false
theorem capLin (x y : Vec) : capA (x ⊕ᵥ y) = capA x ⊕ᵥ capA y := by
  funext i
  match i with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | _+7 =>
    simp only [capA,plus]
    all_goals repeat' first | rfl | apply linMix
def capG : Graph where
  V := [0,1,2,3,4,5,6]
  nd := by decide
  A := capA
  linear := capLin
  alt := alternating _ (by decide) _ capLin (by decide +kernel) (by decide +kernel)
theorem capWitness : n capG = 7 ∧ High capG 4 ∧ c capG 0 = 32 := by
  refine ⟨rfl,⟨mask four,?_,?_⟩,?_⟩
  · intro i h; have : i ∉ four := by simp [capG] at h; simp [four];omega
    simp [diagMask (by decide : four.Nodup),this]
  · decide +kernel
  rw [fast];decide +kernel
end StabilizerRigidity
