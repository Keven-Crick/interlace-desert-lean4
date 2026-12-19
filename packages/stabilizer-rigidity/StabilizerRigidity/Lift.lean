module
public import StabilizerRigidity.Border
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1200000
variable {G : Graph} {M : Loop} {v : Nat} {x s : Vec}
theorem ml (M : Loop) (s x : Vec) :
    x ∈ lk M s ↔ Supported M.V x ∧ ∀ i ∈ M.V, (if s i then M.A x i else x i) = false := by
  simp [lk,memC M.nd]
theorem principal (a : Links G v M) (hs : Supported M.V s) (x : Vec) :
    x ∈ lk M s ↔ x ∈ ker G s ∧ G.A x v = false := by
  have h := (gd a.1).1
  constructor
  · intro t
    obtain ⟨hx,e⟩ := (ml M s x).mp t
    have u : dot M.V x (M.A x) = false := by
      apply dz; intro i hi
      specialize e i hi
      split at e <;> simp [e]
    have q := a.2 x (hx.mono (incl a.1)) _ (top a.1)
    rw [diagEq M hx] at u
    simp [lifted,tailE hx,u] at q
    refine ⟨(mk _ _ _).mpr ⟨hx.mono (incl a.1),?_⟩,q⟩
    intro i hi
    rw [a.1] at hi
    rcases List.mem_cons.mp hi with rfl|hi
    · simp [err,hs _ h,hx _ h]
    specialize e i hi
    simpa [err,unlift a hx hi,dropRow,q] using e
  rintro ⟨t,q⟩
  obtain ⟨b,e⟩ := (mk G s x).mp t
  have hx : Supported M.V x := by
    intro i hi
    by_cases u : i=v
    · subst i; simpa [err,hs _ h] using e v (top a.1)
    exact b _ (by simp [a.1,u,hi])
  exact (ml _ _ _).mpr ⟨hx,fun i hi => by
    rw [unlift a hx hi]; simpa [dropRow,q,err] using e i (incl a.1 hi)⟩
theorem pairN (a : Links G v M) (hs : Supported M.V s) :
    (nul G s = lnul M s ∧ nul G (unitV v ⊕ᵥ s) = lnul M s + 1) ∨
    (nul G (unitV v ⊕ᵥ s) = lnul M s ∧ nul G s = lnul M s + 1) := by
  have nd := ndf (ndC M.nd) (fun x => M.V.all fun i => !(if s i then M.A x i else x i))
  have e (x : Vec) : phi G s x v = G.A x v := by simp [phi,hs v (gd a.1).1]
  by_cases h : Live G s v
  · have p := neqperm (sk G (unitV v ⊕ᵥ s)).nd nd (by
      intro x; rw [downKer G s (top a.1) h,e,← principal a hs]; rfl)
    have b : nul G (unitV v ⊕ᵥ s) = lnul M s := congrArg Nat.log2 p.length_eq
    exact .inr ⟨b,by rw [← b,down G s (top a.1) h]⟩
  have p := neqperm (sk G s).nd nd (by
    intro x; change _ ↔ x ∈ lk M s; rw [principal a hs,← e]; exact ⟨fun b => ⟨b,dead G s h b⟩,And.left⟩)
  have b : nul G s = lnul M s := congrArg Nat.log2 p.length_eq
  exact .inl ⟨b,by rw [up G s (top a.1) h,b]⟩
theorem splitSpec (a : Links G v M) (w : Nat → Int) :
    spectrum G w = lspect M (fun k => w k + w (k+1)) := by
  unfold spectrum lspect; rw [a.1,cube,ta,tm,← tadd]
  apply te
  intro x hx
  dsimp only
  rcases pairN a ((memC M.nd).mp hx) with ⟨p,q⟩|⟨p,q⟩ <;> rw [p,q] <;> omega
theorem polynomial (a : Links G v M) (x : Int) : q G x = x*lq M x := by
  unfold q lq; rw [splitSpec a]
  unfold lspect; rw [← tscale]
  apply te
  intro t _
  dsimp only
  rw [Int.pow_succ,Int.mul_sub,Int.mul_one,Int.mul_comm x]; omega
theorem countE (a : Links G v M) : c G 0 = lc0 M := by
  unfold c lc0; rw [splitSpec a]; simp [hit]; rfl
theorem sizeE (a : Links G v M) (s : Vec) (h : Supported M.V s) :
    (lk M s).length = 2^lnul M s := by
  have nd := ndf (ndC M.nd) (fun x => M.V.all fun i => !(if s i then M.A x i else x i))
  apply powSub
  refine ⟨nd,(principal a h _).mpr ⟨(sk G s).zero,by simp [z]⟩,?_⟩
  intro x y hx hy
  obtain ⟨p,q⟩ := (principal a h _).mp hx
  obtain ⟨e,u⟩ := (principal a h _).mp hy
  exact (principal a h _).mpr ⟨(sk G s).add p e,by simp [G.linear,plus,q,u]⟩
theorem height (a : Links G v M) (k : Nat) : LHigh M k ↔ High G (k+1) := by
  constructor
  · rintro ⟨s,hs,h⟩
    have p := hs.mono (incl a.1)
    rcases pairN a hs with b|b
    · exact ⟨_,(su (top a.1)).add p,by omega⟩
    exact ⟨_,p,by omega⟩
  rintro ⟨s,hs,h⟩
  have u := (memC G.nd).mpr hs
  rw [a.1,cube,List.mem_append,List.mem_map] at u
  rcases u with b|⟨s,b,rfl⟩ <;> have p := (memC M.nd).mp b <;>
    exact ⟨_,p,by have := pairN a p; omega⟩
theorem maxRule (L : List Nat) (b k : Nat) : k ≤ L.foldl max b ↔ k ≤ b ∨ ∃ i ∈ L, k ≤ i := by
  induction L generalizing b with
  | nil => simp
  | cons i l ih => rw [List.foldl_cons,ih]; simp; grind
theorem maxE (a : Links G v M) : MaxN G = MaxL M + 1 := by
  have t (k : Nat) : k ≤ MaxL M ↔ LHigh M k := by
    unfold MaxL LHigh
    rw [maxRule]
    simp only [Nat.le_zero,List.mem_map,memC M.nd]
    have := sz M.V
    grind
  have u (k : Nat) : k+1 ≤ MaxN G ↔ High G (k+1) := by
    simp [MaxN,maxRule,High,memC G.nd]; grind
  have p (k : Nat) := (t k).trans ((height a k).trans (u k).symm)
  have w := p (MaxL M)
  have q := p (MaxL M+1)
  omega
theorem upperL (M : Loop) (h : LHigh M 2) : 64 * lc0 M ≤ 41*2^M.V.length := by
  obtain ⟨v,hv⟩ : ∃ v, v ∉ M.V := by
    by_cases t : M.V = []
    · exact ⟨0,by simp [t]⟩
    exact ⟨M.V.max t+1,fun e => Nat.not_succ_le_self _ (List.le_max_of_mem e)⟩
  have a : Links (lift M v hv) v M := ⟨rfl,fun _ _ _ _ => rfl⟩
  have y := globalUpper _ ((height a 2).mp h)
  rw [countE a,n,a.1,List.length_cons,Int.pow_succ] at y; omega
theorem someLoop (G : Graph) (h : 1 ≤ n G) : ∃ M v, Links G v M := by
  cases e : G.V with
  | nil => exact False.elim (nonempty G h e)
  | cons i l => exact ⟨_,_,contractSpec e⟩
theorem fresh (M : Loop) : ∃ v, v ∉ M.V := by
  by_cases t : M.V = []
  · exact ⟨0,by simp [t]⟩
  exact ⟨M.V.max t+1,fun e => Nat.not_succ_le_self _ (List.le_max_of_mem e)⟩
theorem sourceL (M : Loop) : ∃ G v, Links G v M := by
  obtain ⟨v,hv⟩ := fresh M
  exact ⟨lift M v hv,v,rfl,fun _ _ _ _ => rfl⟩
theorem orderL (a : Links G v M) : n G = M.V.length + 1 := by simp [n,a.1]
end StabilizerRigidity
