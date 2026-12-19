module
public import GraphStateRigidity.Model
public import InterlaceDesert.Solution
@[expose] public section
namespace GraphStateRigidity
open InterlaceDesert
set_option maxHeartbeats 1200000
variable {G : Graph} {w : List Endpt} {s : Vec}
theorem sweep_append (a b : List Endpt) (x : Vec) :
    sweep (a ++ b) x = (sweep a x ^^ sweep b x) := by
  induction a with
  | nil => simp [sweep]
  | cons e a ih => simp [sweep] at *; rw [ih]
theorem prior_eq (hw : w.Nodup) {p l : List Endpt} {e : Endpt} (h : w = p ++ e::l) :
    prior w e = p := by
  subst w
  unfold prior
  rw [List.takeWhile_append_of_pos (by
    intro a ha
    exact bne_iff_ne.mpr ((List.nodup_append.mp hw).2.2 a ha e (by simp)))]
  simp
/-- Both endpoints in either order give the ordinary open-interval crossing rule. -/
theorem interval_rule (t : Tour G w) (a : Interlaces G w) (i : Nat) (b : Bool)
    (p m l : List Endpt) (h : w = p ++ (i,b) :: (m ++ (i,!b)::l))
    (x : Vec) (hx : Supported G.V x) : G.A x i = sweep m x := by
  have hi : i ∈ G.V := (t.2 i b).mp (by rw [h]; simp)
  have e := prior_eq t.1 h
  have f : prior w (i,!b) = p ++ (i,b)::m := prior_eq (l:=l) t.1 (by simp [h])
  rw [a x hx i hi]
  cases b <;> simp only [Bool.not_true,Bool.not_false] at e f ⊢ <;>
    rw [e,f,sweep_append] <;> simp [sweep,Bool.xor_left_comm,Bool.xor_comm]
/-- A label is a Boolean function of all kernel vectors. -/
abbrev Label (G : Graph) (s : Vec) := {x : Vec // x ∈ ker G s} → Bool
def view (G : Graph) (s : Vec) (p : List Endpt) : Label G s := fun x => sweep p x.val
def entry (G : Graph) (s : Vec) (w : List Endpt) (i : Nat) (b : Bool) : Label G s :=
  view G s (prior w (i,b))
theorem endpoint (a : Interlaces G w) {i : Nat} (hi : i ∈ G.V)
    (x : {x : Vec // x ∈ ker G s}) :
    (entry G s w i false x ^^ entry G s w i true x) = phi G s x.val i := by
  obtain ⟨u,v⟩ := (mk G s _).mp x.property
  specialize v i hi
  have ee := a _ u i hi
  simp only [entry,view,phi,err] at v ⊢
  all_goals cases e : s i <;> simp [e] at v ⊢ <;> grind

theorem crossing (a : Interlaces G w) (i : Nat) (hi : i ∈ G.V) (b : Bool) :
    view G s (prior w (i,b) ++ [(i,b)]) =
    entry G s w i (if s i then !b else b) := by
  funext x
  have g := endpoint (s:=s) a hi x
  have t := ((mk G s _).mp x.property).2 i hi
  unfold view
  rw [sweep_append]
  change (entry G s w i b x ^^ (x.val i ^^ false)) = _
  cases e : s i <;> cases b <;> simp [e,phi,err] at g t ⊢ <;> grind

def recolor (G : Graph) (s : Vec) (w : List Endpt) (f : Label G s → Bool) : Vec :=
  fun i => if i ∈ G.V then
    s i && (f (entry G s w i false) ^^ f (entry G s w i true)) else false

theorem telescope (t : Tour G w) (a : Interlaces G w) (f : Label G s → Bool)
    (p l : List Endpt) (h : w = p ++ l) :
    sweep p (recolor G s w f) = (f (view G s []) ^^ f (view G s p)) := by
  suffices ∀ q r : List Endpt, w = q.reverse ++ r →
      sweep q.reverse (recolor G s w f) = (f (view G s []) ^^ f (view G s q.reverse)) by
    simpa using this p.reverse l (by simpa using h)
  intro q
  induction q with
  | nil => intro r _; simp [sweep]
  | cons e q ih =>
    intro r hw
    obtain ⟨i,b⟩ := e
    rw [List.reverse_cons,List.append_assoc,List.singleton_append] at hw
    have pre := prior_eq t.1 hw
    have hi := (t.2 i b).mp (by rw [hw]; simp)
    rw [List.reverse_cons,sweep_append,ih _ hw,← pre,crossing a i hi b]
    change (f (view G s []) ^^ f (entry G s w i b) ^^ (recolor G s w f i ^^ false)) = _
    cases b <;> cases e : s i <;> simp [recolor,hi,e,Bool.xor_left_comm,Bool.xor_comm]

theorem color_kernel (t : Tour G w) (a : Interlaces G w) (f : Label G s → Bool) :
    recolor G s w f ∈ ker G s ∧ ∀ i ∈ G.V, phi G s (recolor G s w f) i =
      (f (entry G s w i false) ^^ f (entry G s w i true)) := by
  have hs : Supported G.V (recolor G s w f) := by intro i hi; simp [recolor,hi]
  have hh (i : Nat) (hi : i ∈ G.V) (b : Bool) :
      sweep (prior w (i,b)) (recolor G s w f) = (f (view G s []) ^^ f (entry G s w i b)) := by
    obtain ⟨p,l,h⟩ := List.append_of_mem ((t.2 i b).mpr hi)
    unfold entry
    rw [prior_eq t.1 h]
    exact telescope t a f _ _ h
  rw [mk]
  refine ⟨⟨hs,?_⟩,?_⟩ <;> intro i hi <;>
    simp only [err,phi,a _ hs i hi,hh i hi] <;> cases e : s i <;>
    simp [recolor,hi,e,Bool.xor_comm,Bool.xor_left_comm]

private theorem xor_pair {T : Type} [DecidableEq T] {u v a b : T} (h : u ≠ v)
    (hx : (decide (a = u) ^^ decide (b = u)) = true)
    (hy : (decide (a = v) ^^ decide (b = v)) = true) :
    (a=u ∧ b=v) ∨ (a=v ∧ b=u) := by grind

theorem no_seven (hc : Circle G) {D : Ids} (a : Valid G D) (b : Sep G s D)
    (k : nul G s = 3) : D.length ≠ 7 := by
  classical
  intro d
  obtain ⟨w,t,g⟩ := hc
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil D (by intro h; simp [h] at d)
  let u := entry G s w i false
  let v := entry G s w i true
  have ne : u ≠ v := by
    intro he
    obtain ⟨x,hx,ex⟩ := b.live i hi
    have h := endpoint (s:=s) g (a.sub hi) ⟨x,hx⟩
    change (u _ ^^ v _) = phi G s x i at h
    rw [he,ex] at h; simp at h
  obtain ⟨hx,ex⟩ := color_kernel t g (s:=s) (fun q => decide (q=u))
  obtain ⟨hy,ey⟩ := color_kernel t g (s:=s) (fun q => decide (q=v))
  have impossible := self7 G s a b k d hx hy
  let X := phi G s (recolor G s w fun q => decide (q=u))
  let Y := phi G s (recolor G s w fun q => decide (q=v))
  have only (j : Nat) (hj : j ∈ D) (h1 : X j = true) (h2 : Y j = true) : i=j := by
    unfold X at h1; unfold Y at h2
    rw [ex j (a.sub hj)] at h1
    rw [ey j (a.sub hj)] at h2
    have hp := xor_pair ne h1 h2
    apply Classical.byContradiction
    intro h
    apply b.diff i hi j hj h
    intro x hm
    have p := endpoint (s:=s) g (a.sub hi) ⟨x,hm⟩
    have q := endpoint (s:=s) g (a.sub hj) ⟨x,hm⟩
    unfold u v at hp
    rcases hp with ⟨h3,h4⟩|⟨h3,h4⟩ <;> rw [h3,h4] at q <;> exact p.symm.trans (by simpa [Bool.xor_comm] using q)
  have ix : X i = true := by unfold X; rw [ex i (a.sub hi)]; change (decide (u=u) ^^ decide (v=u)) = true; simp [Ne.symm ne]
  have iy : Y i = true := by unfold Y; rw [ey i (a.sub hi)]; change (decide (u=v) ^^ decide (v=v)) = true; simp [ne]
  have eq : dot D X Y = dot D (unitV i) Y := by
    generalize hd : D = l at only ⊢
    clear hd
    induction l with
    | nil => rfl
    | cons j l ih =>
      rw [dot,dot,ih (fun k hk => only k (by simp [hk]))]
      by_cases e : i = j
      · subst j; simp [ix,unitV]
      have h := only j (by simp)
      cases ha : X j <;> cases hb : Y j <;> simp [unitV,beq_eq_false_iff_ne.mpr e] <;> exact False.elim (e (h ha hb))
  change dot D X Y = false at impossible
  rw [eq,du a.nd hi,iy] at impossible
  contradiction
theorem circleFace (G : Graph) (hc : Circle G) (s : Vec) (D : Ids) (a : Valid G D) (k : 3 ≤ nul G s) :
    16 * face G s D (hit 0) ≤ 5 * 2^D.length := by
  by_cases h : HasZero G s D
  case neg =>
    unfold face
    rw [te (f:=fun x => hit 0 (nul G (s ⊕ᵥ x))) (g:=fun _ => 0) (fun x hx => ite_eq_right (fun e => h ⟨_,(memC a.nd).mp hx,e⟩)),tconst,Int.mul_zero,Int.mul_zero]
    exact Int.mul_nonneg (by decide) (Int.pow_nonneg (by decide))
  by_cases u : ∃ x, Supported D x ∧ x ≠ z ∧ 3 ≤ nul G (s ⊕ᵥ x)
  · obtain ⟨x,hx,ne,e⟩ := u
    obtain ⟨i,hi,w⟩ := cutVec hx ne
    have p := cutV G a i
    have l := circleFace G hc s _ p k
    have r := circleFace G hc (s ⊕ᵥ x) _ p e
    rw [← flipCancel s x i,shiftF G _ p w] at r
    rw [splitF G s a hi,cutPow hi]; omega
  have eq : nul G s = 3 := by
    have ne : D ≠ [] := by
      rintro rfl
      obtain ⟨y,hy,t⟩ := h
      have e : y = z := funext fun i => hy _ (by simp)
      rw [e,z'] at t; omega
    obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil D ne
    have l := step G s (a.sub hi)
    have t : ¬3 ≤ nul G (unitV i ⊕ᵥ s) := fun e =>
      u ⟨_,su hi,by intro r; have := congrFun r i; simp [unitV,z] at this,by rw [comm]; exact e⟩
    omega
  have b : Alone G s D := fun x hx ne => by
    rw [eq]; exact Nat.lt_of_not_ge (fun t => u ⟨_,hx,ne,t⟩)
  have small := boundSep G s a (separated G s a b)
  rw [eq] at small
  have low := no_seven hc a (separated G s a b) eq
  have r := uniqueBound G s a eq b h
  have lim : D.length ≤ 6 := by omega
  generalize D.length = l at lim r ⊢
  match l with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 => omega
  | k + 7 => omega
termination_by D.length
decreasing_by all_goals have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega

theorem circle_separation (G : Graph) (hc : Circle G) (h : High G 3) :
    16 * c G 0 ≤ 5 * 2^n G := by
  obtain ⟨x,hx,e⟩ := h
  have u := circleFace G hc x _ (whole G) e
  have r := shiftF G z (whole G) hx (hit 0)
  rw [zz,full] at r; rw [r] at u
  exact u

theorem obstruction (G : Graph) (h : High G 3) (big : 5 * 2^n G < 16 * c G 0) :
    ¬Circle G := fun hc => Int.not_le_of_gt big (circle_separation G hc h)

def reaches (k j : Nat) : Int := if k ≤ j then 1 else 0
theorem manyFace (G : Graph) (s : Vec) (D : Ids) (a : Valid G D) (k : Nat) (m : k ≤ nul G s) :
    (2:Int)^(D.length + 1 - 2^k) ≤ face G s D (reaches k) := by
  by_cases sep : ∃ x, Supported D x ∧ x ≠ z ∧ k ≤ nul G (s ⊕ᵥ x)
  case neg =>
    have size : D.length + 1 ≤ 2^k := by
      by_cases l : k = nul G s
      · rw [l]
        apply boundSep G s a
        apply separated G s a
        intro x hx hn
        exact Nat.lt_of_not_ge (fun t => sep ⟨x,hx,hn,by omega⟩)
      cases he : D with
      | nil => exact Nat.two_pow_pos k
      | cons i is =>
        have hi : i ∈ D := by simp [he]
        have st := step G s (a.sub hi)
        exact False.elim (sep ⟨unitV i,su hi,by
          intro r; have := congrFun r i; simp [unitV,z] at this,by rw [comm]; omega⟩)
    rw [Nat.sub_eq_zero_of_le size,Int.pow_zero]
    have q := oneTerm (ndC a.nd) (subC a.nd).zero (fun x => reaches k (nul G (s ⊕ᵥ x)))
      (by intro x _; unfold reaches; split <;> omega)
    simpa [face,reaches,m] using q
  obtain ⟨x,hx,ne,e⟩ := sep
  obtain ⟨i,hi,h⟩ := cutVec hx ne
  have p := cutV G a i
  have l := manyFace G s _ p k m
  have r := manyFace G (s ⊕ᵥ x) _ p k e
  rw [← flipCancel s x i,shiftF G _ p h] at r
  rw [splitF G s a hi]
  have u : D.length + 1 - 2^k ≤ ((D.erase i).length + 1 - 2^k) + 1 := by
    rw [List.length_erase_of_mem hi]; omega
  have w := Nat.pow_le_pow_right (n:=2) (by decide) u
  rw [Nat.pow_succ] at w
  rw [int2] at r l ⊢
  omega
termination_by D.length
decreasing_by all_goals have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega
end GraphStateRigidity
