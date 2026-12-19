module
public import InterlaceDesert.Signed
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1200000
variable (G : Graph) (s : Vec) {D : Ids} {i j : Nat}
def Alone (D : Ids) := ∀ x, Supported D x → x ≠ z → nul G (s ⊕ᵥ x) < nul G s
structure Sep (D : Ids) : Prop where
  live : ∀ i ∈ D, Live G s i
  diff : ∀ i ∈ D, ∀ j ∈ D, i ≠ j → ¬Same G s i j
theorem pairStep (hi : i ∈ G.V) (hj : j ∈ G.V) (e : i ≠ j)
    (li : Live G s i) (same : Same G s i j) :
    nul G (unitV j ⊕ᵥ (unitV i ⊕ᵥ s)) = nul G s := by
  have h : ¬ Live G (unitV i ⊕ᵥ s) j := by
    rintro ⟨x,hx,h⟩
    obtain ⟨a,b⟩ := (downKer G s hi li).mp hx
    rw [(flipOff G s e x).2,← same x a,b] at h
    contradiction
  rw [up G _ hj h,down G s hi li]
theorem separated (a : Valid G D) (b : Alone G s D) : Sep G s D := by
  have u (i : Nat) (hi : i ∈ D) : Live G s i := by
    apply Classical.byContradiction
    intro h
    have t := b _ (su hi) (by intro e; have := congrFun e i; simp [unitV,z] at this)
    rw [comm,up G _ (a.sub hi) h] at t
    omega
  refine ⟨u,fun i hi j hj e t => ?_⟩
  have p := b _ ((su hj).add (su hi)) (by
    intro eq; have := congrFun eq i; simp [plus,unitV,z,beq_eq_false_iff_ne.mpr (Ne.symm e)] at this)
  rw [comm,assoc,pairStep G s (a.sub hi) (a.sub hj) e (u i hi) t] at p
  omega
theorem peakLive (a : Peak G s) (hi : i ∈ G.V) : Live G s i := by
  apply Classical.byContradiction
  intro h
  have e := a.2 _ ((su hi).add a.1)
  rw [up G s hi h] at e
  omega
theorem sameNext (a : Peak G s) (hi : i ∈ G.V) (hj : j ∈ G.V) (e : i ≠ j)
    (same : Same G s i j) {k : Nat} (hk : k ∈ G.V) (u : i ≠ k) (v : j ≠ k)
    (sk' : Same G s i k) : Same G (unitV j ⊕ᵥ (unitV i ⊕ᵥ s)) j k := by
  let t := unitV i ⊕ᵥ s
  let w := unitV j ⊕ᵥ t
  have live := peakLive G s a hi
  have eq := pairStep G s hi hj e live same
  have peak : Peak G w := ⟨(su hj).add ((su hi).add a.1),fun x hx => eq.symm ▸ a.2 x hx⟩
  have imp (x : Vec) (hx : x ∈ ker G w) (h : phi G w x j = false) :
      phi G w x k = false := by
    have g := (downKer G w hj (peakLive G w peak hj)).mpr ⟨hx,h⟩
    have m : x ∈ ker G (unitV i ⊕ᵥ s) := by simpa only [w,t,cancel] using g
    obtain ⟨b,d⟩ := (downKer G s hi live).mp m
    rw [show w = unitV j ⊕ᵥ (unitV i ⊕ᵥ s) from rfl,(flipOff G _ v x).2,
      (flipOff G _ u x).2,← sk' x b,d]
  obtain ⟨x,hx,b⟩ := peakLive G w peak hk
  have p : phi G w x j = true := by
    cases h : phi G w x j
    · rw [imp _ hx h] at b; contradiction
    rfl
  change Same G w j k
  intro y hy
  cases h : phi G w y j
  · exact (imp _ hy h).symm
  have r := imp _ ((sk G w).add hx hy) (by rw [plin]; simp [plus,p,h])
  rw [plin] at r
  simpa [plus,b] using r
theorem evenSwitch (G : Graph) (s : Vec) (D : Ids) (a : Peak G s) (d : Valid G D) (ev : D.length % 2 = 0)
    (cl : ∀ i ∈ D, ∀ j ∈ D, Same G s i j) : nul G (mask D ⊕ᵥ s) = nul G s := by
  match D with
  | [] => simp [mask]
  | [i] => simp at ev
  | i::j::D =>
    obtain ⟨h,ds⟩ := List.nodup_cons.mp d.nd
    obtain ⟨g,dd⟩ := List.nodup_cons.mp ds
    simp at h
    have hi := d.sub (List.mem_cons_self ..)
    have hj := d.sub (show j ∈ i::j::D by simp)
    have eq := pairStep G s hi hj h.1 (peakLive G s a hi) (cl i (by simp) j (by simp))
    let w := unitV j ⊕ᵥ (unitV i ⊕ᵥ s)
    have b : Peak G w := ⟨(su hj).add ((su hi).add a.1),fun x hx => Nat.le_trans (a.2 x hx) (Nat.le_of_eq eq.symm)⟩
    have dd' : Valid G D := ⟨dd,fun _ hx => d.sub (by simp [hx])⟩
    have f (k : Nat) (hk : k ∈ D) : Same G w j k :=
      sameNext G s a hi hj h.1 (cl i (by simp) j (by simp)) (dd'.sub hk)
        (by rintro rfl; exact h.2 hk) (by rintro rfl; contradiction) (cl i (by simp) k (by simp [hk]))
    have c := evenSwitch G w D b dd' (by simp at ev; omega)
      (fun k hk l hl x hx => (f k hk x hx).symm.trans (f l hl x hx))
    rw [mask,mask,comm _ s,move,move,comm _ (mask D)]
    exact c.trans eq
def traceV (D : Ids) (v : Vec) := total D fun i => sg (v i)
def score (D : Ids) (x : Vec) := 1 + traceV D (phi G s x)
theorem energy (a : Valid G D) (b : Sep G s D) :
    total (ker G s) (fun x => score G s D x * score G s D x) =
      (1 + (D.length : Int)) * (ker G s).length := by
  let f (i : Nat) (x : Vec) := sg (phi G s x i)
  let L := ker G s
  have zero (i : Nat) (hi : i ∈ D) : total L (f i) = 0 :=
    balance (sk G s) (f:=fun x => phi G s x i) (by intro x y; rw [plin]; rfl) (b.live i hi)
  have cross (i : Nat) (hi : i ∈ D) (j : Nat) (hj : j ∈ D) (e : j ≠ i) :
      total L (fun x => f i x * f j x) = 0 := by
    simp only [f,← sgx]
    apply balance (sk G s) (f:=fun x => phi G s x i ^^ phi G s x j)
    · intro x y; rw [plin]; simp [plus,Bool.xor_left_comm]
    apply Classical.byContradiction
    intro h
    apply b.diff i hi j hj (Ne.symm e)
    intro x hx
    have t := Bool.eq_false_iff.mpr (show (phi G s x i ^^ phi G s x j) ≠ true from fun r => h ⟨x,hx,r⟩)
    simpa using t
  have q (i : Nat) (hi : i ∈ D) :
      total L (fun x => f i x * score G s D x) = L.length := by
    unfold score traceV
    simp only [Int.mul_add,Int.mul_one,← tscale,tadd,zero i hi,Int.zero_add]
    rw [swapS L D (fun x j => f i x * f j x), single a.nd hi _ (cross i hi)]
    rw [te (g:=fun _ => 1) (by intro x _; unfold f; cases phi G s x i <;> decide),tconst,Int.mul_one]
  have q0 : total L (score G s D) = L.length := by
    unfold score traceV
    rw [tadd,tconst,swapS L D (fun x i => f i x),te zero,tconst]; omega
  have ee (x : Vec) : score G s D x * score G s D x =
      score G s D x + total D (fun i => f i x * score G s D x) := by
    rw [trscale]; unfold score; rw [Int.add_mul,Int.one_mul]; rfl
  rw [te (fun x _ => ee x),tadd,q0,swapS L D (fun x i => f i x * score G s D x),te q,tconst]
  simp [L,Int.add_mul]
theorem oneTerm {L : List Vec} (_d : L.Nodup) {x : Vec} (hx : x ∈ L) (f : Vec → Int)
    (h : ∀ y ∈ L, 0 ≤ f y) : f x ≤ total L f := by
  classical
  rw [tp (List.perm_cons_erase hx),tc]
  have e := tle (l:=L.erase x) (f:=fun _ => 0) (g:=f) (fun y hy => h y (List.erase_subset hy))
  rw [tconst] at e; omega
theorem sq (a : Int) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  simpa [Int.neg_mul,Int.mul_neg] using Int.mul_nonneg (show 0 ≤ -a by omega) (show 0 ≤ -a by omega)
theorem score0 (D : Ids) : score G s D z = 1 + D.length := by
  unfold score traceV
  simp [z,sg,tconst]
theorem boundSep (a : Valid G D) (b : Sep G s D) : D.length + 1 ≤ 2^nul G s := by
  have e := oneTerm (sk G s).nd (sk G s).zero (fun x => score G s D x * score G s D x) (fun _ _ => sq _)
  rw [energy G s a b,score0,ksize] at e
  have t := Int.le_of_mul_le_mul_left e (by omega)
  omega
end InterlaceDesert
