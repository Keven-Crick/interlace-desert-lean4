module
public import InterlaceDesert.Defs
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 800000
variable {α β : Type}
@[simp] theorem tn (f : α → Int) : total [] f = 0 := rfl
@[simp] theorem tc (a : α) (l : List α) (f : α → Int) :
    total (a::l) f = f a + total l f := by simp [total]
theorem ta (l m : List α) (f : α → Int) : total (l++m) f = total l f + total m f := by
  simp [total]
theorem tm (l : List α) (g : α → β) (f : β → Int) :
    total (l.map g) f = total l (fun x => f (g x)) := by simp [total, Function.comp_def]
theorem te {l : List α} {f g : α → Int} (h : ∀ x ∈ l, f x = g x) :
    total l f = total l g := congrArg List.sum (List.map_inj_left.mpr h)
theorem tle {l : List α} {f g : α → Int} (h : ∀ x ∈ l, f x ≤ g x) :
    total l f ≤ total l g := by
  induction l with
  | nil => exact Int.le_refl _
  | cons a l ih =>
    simp only [tc]
    exact Int.add_le_add (h _ (by simp)) (ih fun x hx => h x (by simp [hx]))
theorem tconst (l : List α) (b : Int) : total l (fun _ => b) = l.length * b := by
  induction l <;> simp [*, Int.add_mul, Int.add_comm]
theorem tadd (l : List α) (f g : α → Int) :
    total l (fun x => f x + g x) = total l f + total l g := by
  induction l <;> simp only [tc, tn, *] <;> omega
theorem tsub (l : List α) (f g : α → Int) :
    total l (fun x => f x - g x) = total l f - total l g := by
  induction l <;> simp only [tc, tn, *] <;> omega
theorem tscale (l : List α) (a : Int) (f : α → Int) :
    total l (fun x => a * f x) = a * total l f := by
  induction l <;> simp [*, Int.mul_add]
theorem trscale (l : List α) (f : α → Int) (a : Int) :
    total l (fun x => f x * a) = total l f * a := by
  induction l <;> simp [*, Int.add_mul]
theorem swapS (l : List α) (m : List β) (f : α → β → Int) :
    total l (fun x => total m (f x)) = total m (fun y => total l (fun x => f x y)) := by
  induction l <;> simp only [tn,tc,tadd, *,tconst,Int.mul_zero]
theorem tp {l m : List α} (p : l.Perm m) (f : α → Int) : total l f = total m f := by
  induction p with
  | nil => rfl
  | cons _ _ ih => simp only [tc, ih]
  | swap => simp only [tc]; omega
  | trans _ _ a b => exact a.trans b
theorem tf (l : List α) (p : α → Bool) (f : α → Int) :
    total (l.filter p) f = total l (fun x => if p x then f x else 0) := by
  induction l with
  | nil => rfl
  | cons a l ih => cases h : p a <;> simp [h,ih]
theorem ndmap {l : List α} (d : l.Nodup) {f : α → β}
    (h : ∀ a ∈ l, ∀ b ∈ l, f a = f b → a = b) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons] at d
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_, ih d.2 (fun x hx y hy => h x (by simp [hx]) y (by simp [hy]))⟩
    intro e
    obtain ⟨x,hx,he⟩ := List.mem_map.mp e
    exact d.1 ((h x (by simp [hx]) a (by simp) he) ▸ hx)
theorem ndf {l : List α} (d : l.Nodup) (p : α → Bool) : (l.filter p).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨h,d⟩ := List.nodup_cons.mp d
    cases e : p a <;> simp [e,ih d,h]
theorem neqperm {l m : List α} (d : l.Nodup) (e : m.Nodup) (h : ∀ x, x ∈ l ↔ x ∈ m) :
    l.Perm m := by
  classical
  induction l generalizing m with
  | nil =>
    cases m with
    | nil => exact .nil
    | cons a m => have := h a; simp at this
  | cons a l ih =>
    obtain ⟨u,d⟩ := List.nodup_cons.mp d
    have p := List.perm_cons_erase ((h a).mp (by simp))
    refine List.Perm.trans (.cons a (ih d (e.erase a) ?_)) p.symm
    intro x
    by_cases b : x = a
    · subst x
      simp [u,e.not_mem_erase (a:=a)]
    rw [List.mem_erase_of_ne b, ← h]
    simp [b]
theorem single {l : List α} (d : l.Nodup) {a : α} (ha : a ∈ l) (f : α → Int)
    (h : ∀ x ∈ l, x ≠ a → f x = 0) : total l f = f a := by
  classical
  rw [tp (List.perm_cons_erase ha), tc, te (g:=fun _ => 0)
    (fun x hx => h x (List.erase_subset hx) (by rintro rfl; exact d.not_mem_erase hx)),tconst]
  simp
variable {l : Ids} {x y : Vec} {i : Nat}
@[simp] theorem zz (x : Vec) : z ⊕ᵥ x = x := by funext i; simp [plus,z]
@[simp] theorem z' (x : Vec) : x ⊕ᵥ z = x := by funext i; simp [plus,z]
@[simp] theorem xx (x : Vec) : x ⊕ᵥ x = z := by funext i; simp [plus,z]
@[simp] theorem cancel (x y : Vec) : x ⊕ᵥ (x ⊕ᵥ y) = y := by
  funext i; simp [plus]
theorem assoc (x y w : Vec) : x ⊕ᵥ y ⊕ᵥ w = x ⊕ᵥ (y ⊕ᵥ w) := by
  funext i; simp [plus]
theorem comm (x y : Vec) : x ⊕ᵥ y = y ⊕ᵥ x := by funext i; simp [plus,Bool.xor_comm]
theorem injp (a : Vec) (h : a ⊕ᵥ x = a ⊕ᵥ y) : x = y := by
  simpa using congrArg (plus a) h
theorem sz (l : Ids) : Supported l z := by intro i _; rfl
theorem su (h : i ∈ l) : Supported l (unitV i) := by
  intro j hj; simp [unitV,show i ≠ j by rintro rfl; contradiction]
theorem Supported.add (h : Supported l x) (g : Supported l y) : Supported l (x ⊕ᵥ y) := by
  intro j hj; simp [plus,h _ hj,g _ hj]
theorem Supported.mono {m : Ids} (h : Supported l x) (g : l ⊆ m) : Supported m x :=
  fun j hj => h j (fun a => hj (g a))
theorem memC (d : l.Nodup) : x ∈ cube l ↔ Supported l x := by
  induction l generalizing x with
  | nil =>
    simp only [cube,List.mem_singleton]
    exact ⟨by rintro rfl; exact sz _,fun h => funext fun i => h _ (by simp)⟩
  | cons i l ih =>
    obtain ⟨e,d⟩ := List.nodup_cons.mp d
    rw [cube,List.mem_append,List.mem_map,ih d]
    constructor
    · rintro (h|⟨a,ha,rfl⟩)
      · exact h.mono (by simp)
      exact (su (by simp)).add (((ih d).mp ha).mono (by simp))
    intro h
    cases b : x i
    · exact .inl (by intro j hj; by_cases k : j=i; subst j; exact b; exact h _ (by simp [k,hj]))
    right
    refine ⟨unitV i ⊕ᵥ x,(ih d).mpr ?_,cancel _ _⟩
    intro j hj
    by_cases k : i=j
    · subst j; simp [plus,unitV,b]
    simp [plus,unitV,k,h j (by simp [Ne.symm k,hj])]
theorem ndC (d : l.Nodup) : (cube l).Nodup := by
  induction l with
  | nil => simp [cube]
  | cons i l ih =>
    obtain ⟨e,d⟩ := List.nodup_cons.mp d
    rw [cube,List.nodup_append]
    refine ⟨ih d,ndmap (ih d) (fun _ _ _ _ => injp _),?_⟩
    intro a ha b hb h
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hb
    have := congrFun h i
    simp [plus,unitV,(memC d |>.mp ha) _ e,(memC d |>.mp hx) _ e] at this
@[simp] theorem lenC (l : Ids) : (cube l).length = 2^l.length := by
  induction l <;> simp [cube, *,Nat.pow_succ,Nat.mul_two]
end InterlaceDesert
