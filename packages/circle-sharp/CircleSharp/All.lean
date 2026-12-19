module
public import CircleSharp.Witness
public import InterlaceDesert.Solution
@[expose] public section
/-! Sharpness of the 5/16 ceiling of `GraphStateRigidity.circle_separation` at every order n ≥ 7.
A true twin (`InterlaceDesert.true_twin_double`) of a vertex u of a circle graph is a circle graph: in a double-occurrence
word for the graph, place an endpoint of the new vertex directly after each endpoint of u (`twinWord`). The definitions
`Tour`, `Interlaces`, `Circle`, `sweep` and `prior` of the GraphStateRigidity package are used unchanged. -/
namespace CircleSharp
open InterlaceDesert GraphStateRigidity
/-- Insert `b` directly after the occurrence of `a`. -/
def insertAfter (a b : Endpt) : List Endpt → List Endpt
  | [] => []
  | h::t => if h = a then h::b::t else h::insertAfter a b t
theorem sweep_cons (e : Endpt) (p : List Endpt) (x : Vec) : sweep (e::p) x = (x e.1 ^^ sweep p x) := rfl
theorem sweep_app (p q : List Endpt) (x : Vec) : sweep (p ++ q) x = (sweep p x ^^ sweep q x) := by
  induction p with
  | nil => simp [sweep]
  | cons h t ih => simp only [List.cons_append, sweep_cons, ih, Bool.xor_assoc]
theorem sweep_plus (p : List Endpt) (x y : Vec) : sweep p (x ⊕ᵥ y) = (sweep p x ^^ sweep p y) := by
  induction p with
  | nil => simp [sweep]
  | cons h t ih =>
    simp only [sweep_cons, ih, plus]
    cases x h.1 <;> cases y h.1 <;> cases sweep t x <;> cases sweep t y <;> rfl
theorem not_mem_tw (e : Endpt) (w : List Endpt) : e ∉ (w).takeWhile (fun y => y != e) := by
  induction w with
  | nil => simp
  | cons h t ih =>
    by_cases he : h = e
    · subst he; simp [List.takeWhile]
    · have hh : (fun y => y != e) h = true := by simpa using he
      rw [List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hh]
      simp [Ne.symm he, ih]
theorem sweep_unit (k : Nat) (p : List Endpt) (hp : p.Nodup) :
    sweep p (unitV k) = (decide ((k,false) ∈ p) ^^ decide ((k,true) ∈ p)) := by
  induction p with
  | nil => simp [sweep]
  | cons h t ih =>
    have nt : t.Nodup := (List.nodup_cons.mp hp).2
    have ht : h ∉ t := (List.nodup_cons.mp hp).1
    rw [sweep_cons, ih nt]
    obtain ⟨i, b⟩ := h
    by_cases e : i = k
    · subst e
      have u1 : unitV i (i, b).1 = true := by simp [unitV]
      rw [u1]
      cases b
      · have : (i,false) ∉ t := ht
        simp only [List.mem_cons, true_or, decide_true, this, decide_false]
        simp
      · have : (i,true) ∉ t := ht
        simp only [List.mem_cons, true_or, decide_true, this, decide_false]
        simp
    · have u1 : unitV k (i, b).1 = false := by simp [unitV]; exact Ne.symm e
      rw [u1]
      have n1 : (k,false) ≠ (i,b) := by intro h; injection h with h; exact e h.symm
      have n2 : (k,true) ≠ (i,b) := by intro h; injection h with h; exact e h.symm
      simp only [List.mem_cons, n1, n2, false_or, Bool.false_xor]
theorem sweep_insert (a b e : Endpt) (x : Vec) (w : List Endpt) (hb : b ∉ w) (he : e ≠ b) (hn : w.Nodup) :
    sweep (((insertAfter a b w)).takeWhile (fun y => y != e)) x = (sweep ((w).takeWhile (fun y => y != e)) x ^^ (decide (a ∈ (w).takeWhile (fun y => y != e)) && x b.1)) := by
  induction w with
  | nil => simp [insertAfter, sweep]
  | cons h t ih =>
    have hbt : b ∉ t := fun m => hb (List.mem_cons_of_mem _ m)
    have nt : t.Nodup := (List.nodup_cons.mp hn).2
    have ht : h ∉ t := (List.nodup_cons.mp hn).1
    by_cases hee : h = e
    · subst hee
      by_cases hae : h = a
      · subst hae; simp [insertAfter, List.takeWhile]
      · simp [insertAfter, hae, List.takeWhile]
    · have hhe : (fun y => y != e) h = true := by simpa using hee
      have hbe : (fun y => y != e) b = true := by simpa using (Ne.symm he)
      by_cases hae : h = a
      · subst hae
        have e1 : insertAfter h b (h :: t) = h :: b :: t := by simp [insertAfter]
        rw [e1, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := b) hbe, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe]
        simp only [sweep_cons, List.mem_cons, true_or, decide_true, Bool.true_and]
        cases x h.1 <;> cases x b.1 <;> simp
      · have e1 : insertAfter a b (h :: t) = h :: insertAfter a b t := by simp [insertAfter, hae]
        rw [e1, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe, sweep_cons, sweep_cons, ih hbt nt]
        have : (a ∈ h :: List.takeWhile (fun y => y != e) t) ↔ (a ∈ List.takeWhile (fun y => y != e) t) := by
          simp [List.mem_cons, Ne.symm hae]
        simp only [decide_eq_decide.mpr this]
        cases x h.1 <;> cases decide (a ∈ List.takeWhile (fun y => y != e) t) <;> cases x b.1 <;> simp
theorem mem_insert (a b c : Endpt) (w : List Endpt) : c ∈ insertAfter a b w ↔ c ∈ w ∨ (c = b ∧ a ∈ w) := by
  induction w with
  | nil => simp [insertAfter]
  | cons h t ih =>
    by_cases hae : h = a
    · subst hae; simp only [insertAfter, ↓reduceIte, List.mem_cons]
      constructor
      · rintro (h1 | h1 | h1)
        · exact Or.inl (Or.inl h1)
        · exact Or.inr ⟨h1, Or.inl trivial⟩
        · exact Or.inl (Or.inr h1)
      · rintro ((h1 | h1) | ⟨h1, _⟩)
        · exact Or.inl h1
        · exact Or.inr (Or.inr h1)
        · exact Or.inr (Or.inl h1)
    · simp only [insertAfter, hae, ↓reduceIte, List.mem_cons, ih]
      constructor
      · rintro (h1 | h1 | ⟨h1, h2⟩)
        · exact Or.inl (Or.inl h1)
        · exact Or.inl (Or.inr h1)
        · exact Or.inr ⟨h1, Or.inr h2⟩
      · rintro ((h1 | h1) | ⟨h1, h2 | h2⟩)
        · exact Or.inl h1
        · exact Or.inr (Or.inl h1)
        · exact absurd h2.symm hae
        · exact Or.inr (Or.inr ⟨h1, h2⟩)
theorem nodup_insert (a b : Endpt) (w : List Endpt) (hb : b ∉ w) (hn : w.Nodup) : (insertAfter a b w).Nodup := by
  induction w with
  | nil => simp [insertAfter]
  | cons h t ih =>
    have hbt : b ∉ t := fun m => hb (List.mem_cons_of_mem _ m)
    have nt : t.Nodup := (List.nodup_cons.mp hn).2
    have ht : h ∉ t := (List.nodup_cons.mp hn).1
    have hbh : h ≠ b := fun e => hb (e ▸ List.mem_cons_self)
    by_cases hae : h = a
    · subst hae; simp only [insertAfter, ↓reduceIte]
      exact List.nodup_cons.mpr ⟨by simp [ht]; exact hbh, List.nodup_cons.mpr ⟨hbt, nt⟩⟩
    · simp only [insertAfter, hae, ↓reduceIte]
      refine List.nodup_cons.mpr ⟨?_, ih hbt nt⟩
      rw [mem_insert]; rintro (m | ⟨rfl, _⟩)
      · exact ht m
      · exact hbh rfl
theorem mem_tw_insert (a b e c : Endpt) (w : List Endpt) (he : e ≠ b) (hc : c ≠ b) :
    c ∈ ((insertAfter a b w)).takeWhile (fun y => y != e) ↔ c ∈ (w).takeWhile (fun y => y != e) := by
  induction w with
  | nil => simp [insertAfter]
  | cons h t ih =>
    by_cases hee : h = e
    · subst hee
      by_cases hae : h = a
      · subst hae; simp [insertAfter, List.takeWhile]
      · simp [insertAfter, hae, List.takeWhile]
    · have hhe : (fun y => y != e) h = true := by simpa using hee
      have hbe : (fun y => y != e) b = true := by simpa using (Ne.symm he)
      by_cases hae : h = a
      · subst hae
        have e1 : insertAfter h b (h :: t) = h :: b :: t := by simp [insertAfter]
        rw [e1, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := b) hbe, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe]
        simp [hc]
      · have e1 : insertAfter a b (h :: t) = h :: insertAfter a b t := by simp [insertAfter, hae]
        rw [e1, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe, List.takeWhile_cons_of_pos (p := fun y => y != e) (a := h) hhe]
        simp [ih]
theorem tw_insert_b (a b : Endpt) (w : List Endpt) (ha : a ∈ w) (hb : b ∉ w) (hab : a ≠ b) :
    ((insertAfter a b w)).takeWhile (fun y => y != b) = (w).takeWhile (fun y => y != a) ++ [a] := by
  induction w with
  | nil => simp at ha
  | cons h t ih =>
    have hbt : b ∉ t := fun m => hb (List.mem_cons_of_mem _ m)
    have hbh : h ≠ b := fun e => hb (e ▸ List.mem_cons_self)
    by_cases hae : h = a
    · subst hae
      have e1 : insertAfter h b (h :: t) = h :: b :: t := by simp [insertAfter]
      have hb' : (h != b) = true := by simpa using hbh
      rw [e1]; simp [List.takeWhile, hb']
    · have hat : a ∈ t := by simpa [Ne.symm hae] using ha
      have e1 : insertAfter a b (h :: t) = h :: insertAfter a b t := by simp [insertAfter, hae]
      have hhb : (fun y => y != b) h = true := by simpa using hbh
      have hha : (fun y => y != a) h = true := by simpa using hae
      rw [e1, List.takeWhile_cons_of_pos (p := fun y => y != b) (a := h) hhb, List.takeWhile_cons_of_pos (p := fun y => y != a) (a := h) hha, ih hat hbt]
      rfl
theorem fold_eq (u v : Nat) (x : Vec) (huv : u ≠ v) :
    foldV u v x = if x v then x ⊕ᵥ (unitV u ⊕ᵥ unitV v) else x := by
  funext i
  have e1 : (u == v) = false := by simpa using huv
  have e2 : (v == u) = false := by simpa using Ne.symm huv
  by_cases a : i = v
  · rw [a]; cases hx : x v
    · simp only [foldV, beq_self_eq_true, ite_true, hx, Bool.false_eq_true, ite_false]
    · simp only [foldV, beq_self_eq_true, ite_true, plus, unitV, e1, hx, Bool.false_xor, Bool.true_xor, Bool.not_true]
  · have a1 : (i == v) = false := by simpa using a
    have a2 : (v == i) = false := beq_false_of_ne (Ne.symm a)
    by_cases b : i = u
    · rw [b]; rw [b] at a1 a2
      cases hx : x v
      · simp only [foldV, a1, beq_self_eq_true, ite_true, Bool.false_eq_true, ite_false, hx, Bool.xor_false]
      · simp only [foldV, a1, beq_self_eq_true, ite_true, Bool.false_eq_true, ite_false, plus, unitV, a2, hx, Bool.xor_false]
    · have b1 : (i == u) = false := by simpa using b
      have b2 : (u == i) = false := beq_false_of_ne (Ne.symm b)
      cases hx : x v
      · simp only [foldV, a1, b1, Bool.false_eq_true, ite_false, hx]
      · simp only [foldV, a1, b1, Bool.false_eq_true, ite_false, ite_true, plus, unitV, a2, b2, Bool.xor_false]
/-- Sweeping the folded vector over a duplicate-free list without endpoints of v. -/
theorem sweep_fold (u v : Nat) (x : Vec) (huv : u ≠ v) (p : List Endpt) (hp : p.Nodup)
    (nv : ∀ b, (v,b) ∉ p) :
    sweep p (foldV u v x) = (sweep p x ^^ (x v && (decide ((u,false) ∈ p) ^^ decide ((u,true) ∈ p)))) := by
  rw [fold_eq u v x huv]
  cases hx : x v
  · simp
  · simp only [ite_true, sweep_plus, sweep_unit u p hp, sweep_unit v p hp, Bool.true_and]
    have a := nv false; have b := nv true
    simp [a, b]
variable (G : Graph) (u v : Nat)
def twinWord (w : List Endpt) := insertAfter (u,true) (v,true) (insertAfter (u,false) (v,false) w)
theorem twin_tour (w : List Endpt) (hu : u ∈ G.V) (hv : v ∉ G.V) (t : Tour G w) (V' : Ids) (hV : V' = v :: G.V) :
    w.Nodup ∧ (twinWord u v w).Nodup ∧ ∀ i b, (i,b) ∈ twinWord u v w ↔ i ∈ V' := by
  obtain ⟨nd, m⟩ := t
  have nv : ∀ b, (v,b) ∉ w := fun b h => hv ((m v b).mp h)
  have n1 : (insertAfter (u,false) (v,false) w).Nodup := nodup_insert _ _ w (nv false) nd
  have nv1 : (v,true) ∉ insertAfter (u,false) (v,false) w := by
    rw [mem_insert]; rintro (h | ⟨h, _⟩)
    · exact nv true h
    · cases h
  refine ⟨nd, nodup_insert _ _ _ nv1 n1, ?_⟩
  intro i b
  subst hV
  simp only [twinWord, mem_insert, m, List.mem_cons]
  have muF : (u,false) ∈ w := (m u false).mpr hu
  have muT : (u,true) ∈ w := (m u true).mpr hu
  constructor
  · rintro ((h | ⟨h, _⟩) | ⟨h, _⟩)
    · exact Or.inr h
    · cases h; exact Or.inl rfl
    · cases h; exact Or.inl rfl
  · rintro (h | h)
    · subst h
      cases b
      · exact Or.inl (Or.inr ⟨rfl, hu⟩)
      · exact Or.inr ⟨rfl, Or.inl hu⟩
    · exact Or.inl (Or.inl h)
theorem twin_interlaces (w : List Endpt) (hu : u ∈ G.V) (hv : v ∉ G.V) (t : Tour G w) (I : Interlaces G w)
    (H : Graph) (hV : H.V = v :: G.V) (hA : H.A = twinMap G u v) : Interlaces H (twinWord u v w) := by
  intro x hx i hi
  have huv : u ≠ v := fun e => hv (e ▸ hu)
  obtain ⟨nd, m⟩ := t
  have nv : ∀ b, (v,b) ∉ w := fun b h => hv ((m v b).mp h)
  have n1 : (insertAfter (u,false) (v,false) w).Nodup := nodup_insert _ _ w (nv false) nd
  have nv1 : (v,true) ∉ insertAfter (u,false) (v,false) w := by
    rw [mem_insert]; rintro (h | ⟨h, _⟩)
    · exact nv true h
    · cases h
  have hy : Supported G.V (foldV u v x) := by
    intro j hj
    by_cases a : j = v
    · rw [a]; simp [foldV]
    · have b : j ≠ u := fun e => hj (e ▸ hu)
      have a1 : (j == v) = false := by simpa using a
      have b1 : (j == u) = false := by simpa using b
      simp only [foldV, a1, b1, Bool.false_eq_true, ite_false]
      exact hx j (by rw [hV]; simp [List.mem_cons, a, hj])
  have Pnd : ∀ e : Endpt, (w.takeWhile (fun y => y != e)).Nodup := fun e => nd.sublist (List.takeWhile_prefix _).sublist
  have Pnv : ∀ (e : Endpt) b, (v,b) ∉ w.takeWhile (fun y => y != e) := fun e b h => nv b ((List.takeWhile_prefix _).subset h)
  have SF : ∀ e : Endpt, sweep (w.takeWhile (fun y => y != e)) (foldV u v x) =
      (sweep (w.takeWhile (fun y => y != e)) x ^^ (x v && (decide ((u,false) ∈ w.takeWhile (fun y => y != e)) ^^
        decide ((u,true) ∈ w.takeWhile (fun y => y != e))))) := fun e => sweep_fold u v x huv _ (Pnd e) (Pnv e)
  have K : ∀ e : Endpt, e ≠ (v,false) → e ≠ (v,true) →
      sweep ((twinWord u v w).takeWhile (fun y => y != e)) x = sweep (w.takeWhile (fun y => y != e)) (foldV u v x) := by
    intro e h1 h2
    rw [twinWord, sweep_insert (u,true) (v,true) e x _ nv1 h2 n1, sweep_insert (u,false) (v,false) e x w (nv false) h1 nd,
      SF e]
    have mt : (u,true) ∈ (insertAfter (u,false) (v,false) w).takeWhile (fun y => y != e) ↔ (u,true) ∈ w.takeWhile (fun y => y != e) :=
      mem_tw_insert (u,false) (v,false) e (u,true) w h1 (by intro h; cases h)
    simp only [decide_eq_decide.mpr mt]
    cases sweep (w.takeWhile (fun y => y != e)) x <;> cases x v <;> cases decide ((u,false) ∈ w.takeWhile (fun y => y != e)) <;>
      cases decide ((u,true) ∈ w.takeWhile (fun y => y != e)) <;> rfl
  rw [hA]; rw [hV] at hi
  simp only [twinMap, prior]
  by_cases iv : i = v
  · rw [iv]
    have vv : (v == v) = true := beq_self_eq_true v
    simp only [vv, ite_true]
    have Iu := I (foldV u v x) hy u hu
    simp only [prior] at Iu
    rw [Iu, SF, SF]
    have fu : foldV u v x u = (x u ^^ x v) := by
      have : (u == v) = false := by simpa using huv
      simp [foldV, this]
    rw [fu, twinWord]
    have nFT : (v,false) ≠ (v,true) := by intro h; cases h
    rw [sweep_insert (u,true) (v,true) (v,false) x _ nv1 nFT n1,
      tw_insert_b (u,false) (v,false) w ((m u false).mpr hu) (nv false) (by intro h; cases h; exact huv rfl),
      tw_insert_b (u,true) (v,true) _ ((mem_insert _ _ _ _).mpr (Or.inl ((m u true).mpr hu))) nv1 (by intro h; cases h; exact huv rfl),
      sweep_app, sweep_app,
      sweep_insert (u,false) (v,false) (u,true) x w (nv false) (by intro h; cases h) nd]
    have z1 : (u,false) ∉ w.takeWhile (fun y => y != (u,false)) := not_mem_tw _ _
    have z2 : (u,true) ∉ w.takeWhile (fun y => y != (u,true)) := not_mem_tw _ _
    have mm : (u,true) ∈ w.takeWhile (fun y => y != (u,false)) ++ [(u,false)] ↔ (u,true) ∈ w.takeWhile (fun y => y != (u,false)) := by
      simp [List.mem_append]
    simp only [decide_eq_decide.mpr mm, z1, z2, decide_false, sweep]
    simp only [List.foldr]
    cases List.foldr (fun e b => x e.1 ^^ b) false (w.takeWhile (fun y => y != (u,false))) <;>
      cases List.foldr (fun e b => x e.1 ^^ b) false (w.takeWhile (fun y => y != (u,true))) <;>
      cases x v <;> cases x u <;> cases decide ((u,true) ∈ w.takeWhile (fun y => y != (u,false))) <;>
      cases decide ((u,false) ∈ w.takeWhile (fun y => y != (u,true))) <;> rfl
  · have hiV : i ∈ G.V := by simpa [List.mem_cons, iv] using hi
    have i1 : (i == v) = false := by simpa using iv
    simp only [i1, Bool.false_eq_true, ite_false]
    have Ii := I (foldV u v x) hy i hiV
    have kF := K (i,false) (by intro h; cases h; exact iv rfl) (by intro h; cases h)
    have kT := K (i,true) (by intro h; cases h) (by intro h; cases h; exact iv rfl)
    rw [kF, kT]
    by_cases iu : i = u
    · subst iu
      simp only [beq_self_eq_true, ite_true]
      simp only [prior] at Ii
      rw [Ii]
      have fu : foldV i v x i = (x i ^^ x v) := by simp [foldV, i1]
      rw [fu]
      cases sweep (w.takeWhile (fun y => y != (i,false))) (foldV i v x) <;>
        cases sweep (w.takeWhile (fun y => y != (i,true))) (foldV i v x) <;> cases x i <;> cases x v <;> rfl
    · have i2 : (i == u) = false := by simpa using iu
      simp only [i2, Bool.false_eq_true, ite_false]
      simp only [prior] at Ii
      rw [Ii]
      have fi : foldV u v x i = x i := by simp [foldV, i1, i2]
      rw [fi]
omit u v in
/-- A true twin of a vertex of a circle graph is again a circle graph, with the count doubled and a 3-check setting kept. -/
theorem circle_twin (G : Graph) (u v : Nat) (hu : u ∈ G.V) (hv : v ∉ G.V) (hc : Circle G) :
    ∃ H : Graph, H.V = v :: G.V ∧ Circle H ∧ (High G 3 → High H 3) ∧ c H 0 = 2 * c G 0 := by
  obtain ⟨H, hV, hA, hn, hcc, _⟩ := true_twin_double G u v hu hv
  obtain ⟨w, t, I⟩ := hc
  refine ⟨H, hV, ⟨twinWord u v w, ?_, twin_interlaces G u v w hu hv t I H hV hA⟩, ?_, hcc 0⟩
  · obtain ⟨_, n2, m2⟩ := twin_tour G u v w hu hv t H.V hV
    exact ⟨n2, m2⟩
  · rintro ⟨s, hs, k⟩
    have sv : s v = false := hs v hv
    have fs : foldV u v s = s := by
      funext i
      by_cases a : i = v
      · rw [a]; simp [foldV, sv]
      · have a1 : (i == v) = false := by simpa using a
        by_cases b : i = u
        · rw [b]; have b1 : (u == v) = false := by rw [← b]; exact a1
          simp [foldV, b1, sv]
        · have b1 : (i == u) = false := by simpa using b
          simp [foldV, a1, b1]
    refine ⟨s, ?_, ?_⟩
    · intro i hi; rw [hV] at hi; exact hs i (fun h => hi (List.mem_cons_of_mem _ h))
    · rw [hn, fs]; exact k
/-- Equality in `GraphStateRigidity.circle_separation`, under exactly its hypotheses, at every order m ≥ 7:
the seven-vertex witness of `circle_sharp_seven`, extended by true twins of vertex 0. -/
theorem circle_sharp_all (m : Nat) (hm : 7 ≤ m) :
    ∃ G : Graph, n G = m ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G := by
  have aux : ∀ k, ∃ G : Graph, n G = 7 + k ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^(7+k) ∧
      0 ∈ G.V ∧ ∀ i ∈ G.V, i < 7 + k := by
    intro k
    induction k with
    | zero =>
      refine ⟨g, by decide, circle, high3, ?_, by decide, ?_⟩
      · rw [count]; decide
      · intro i hi; have : g.V = [0,1,2,3,4,5,6] := rfl
        rw [this] at hi; simp at hi; omega
    | succ k ih =>
      obtain ⟨G, hn, hc, hh, he, h0, hb⟩ := ih
      have hv : 7 + k ∉ G.V := fun h => Nat.lt_irrefl _ (hb _ h)
      obtain ⟨H, hV, hC, hH, hc0⟩ := circle_twin G 0 (7 + k) h0 hv hc
      refine ⟨H, ?_, hC, hH hh, ?_, ?_, ?_⟩
      · simp only [n, hV, List.length_cons]; simp only [n] at hn; omega
      · rw [hc0, show 7 + (k + 1) = (7 + k) + 1 by omega, Int.pow_succ]
        generalize (2:Int)^(7+k) = P at he ⊢
        omega
      · rw [hV]; exact List.mem_cons_of_mem _ h0
      · intro i hi; rw [hV] at hi
        rcases List.mem_cons.mp hi with h | h
        · omega
        · have := hb i h; omega
  obtain ⟨G, hn, hc, hh, he, _, _⟩ := aux (m - 7)
  refine ⟨G, by omega, hc, hh, ?_⟩
  rw [hn]; exact he
end CircleSharp
