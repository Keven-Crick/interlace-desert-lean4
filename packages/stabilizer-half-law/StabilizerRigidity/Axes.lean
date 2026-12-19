module
public import StabilizerRigidity.Space
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1200000
variable {D : Ids} {i : Nat} (b : Basis)
theorem lenT (D : Ids) : (axes D b).length = 3^D.length := by
  induction D generalizing b with
  | nil => rfl
  | cons i l ih => simp only [axes,List.length_append,List.length_cons,ih,Nat.pow_succ]; omega
theorem fixed {c : Basis} (d : D.Nodup) : c ∈ axes D b ↔ ∀ j, j ∉ D → c j = b j := by
  induction D generalizing b with
  | nil => simp [axes,funext_iff]
  | cons i l ih =>
    obtain ⟨e,d⟩ := List.nodup_cons.mp d
    rw [axes,List.mem_append,List.mem_append,ih _ d,ih _ d,ih _ d]
    constructor
    · intro h j hj
      simp at hj
      rcases h with (h|h)|h <;> simpa [put,hj.1] using h j hj.2
    intro h
    have u : ∀ j, j ∉ l → c j = put b i (c i) j := by
      intro j hj
      by_cases t : j=i
      · subst j; simp [put]
      simpa [put,t] using h j (by simp [t,hj])
    cases t : c i <;> rw [t] at u <;> grind
theorem ndT (d : D.Nodup) : (axes D b).Nodup := by
  induction D generalizing b with
  | nil => simp [axes]
  | cons i l ih =>
    obtain ⟨e,d⟩ := List.nodup_cons.mp d
    have eq {t : Basis} {a : Axis} (h : t ∈ axes l (put b i a)) : t i = a := by
      simpa [put] using (fixed _ d).mp h i e
    simp only [axes,List.nodup_append,ih _ d,true_and]
    constructor
    · intro x hx y hy p
      subst y; have := eq hx; have := eq hy; grind
    intro x hx y hy p
    subst y; have j := eq hy
    rcases List.mem_append.mp hx with hx|hx <;> have := eq hx <;> grind
theorem perml {α : Type} {l t : List α} (d : l.Nodup) (e : t.Nodup) (a : l ⊆ t)
    (h : l.length = t.length) : l.Perm t := by
  apply neqperm d e
  intro x
  refine ⟨fun u => a u,fun u => Classical.byContradiction fun g => ?_⟩
  have q := (List.nodup_cons.mpr ⟨g,d⟩).length_le_of_subset (l₂:=t) (by
    intro y hy; rcases List.mem_cons.mp hy with rfl|hy; exact u; exact a hy)
  rw [List.length_cons,h] at q; omega
def reindex (D : Ids) (c : Basis) (p : Nat → Axis → Axis) (t : Basis) : Basis :=
  fun i => if i ∈ D then p i (t i) else c i
theorem reperm (d : D.Nodup) (c : Basis) (p : Nat → Axis → Axis)
    (inj : ∀ i a b, p i a = p i b → a=b) :
    ((axes D b).map (reindex D c p)).Perm (axes D c) := by
  apply perml (ndmap (ndT b d) ?_) (ndT c d)
  · intro t ht; obtain ⟨x,_,rfl⟩ := List.mem_map.mp ht
    exact (fixed c d).mpr (fun i hi => by simp [reindex,hi])
  · simp [lenT]
  intro x hx y hy e
  funext i
  by_cases t : i ∈ D
  · apply inj i; simpa [reindex,t] using congrFun e i
  rw [(fixed _ d).mp hx _ t,(fixed _ d).mp hy _ t]
def weightT (F : Frame) (D : Ids) (b : Basis) (w : Nat → Int) :=
  total (axes D b) fun t => w (h F t)
theorem splitT (F : Frame) (d : D.Nodup) (hi : i ∈ D) (w : Nat → Int) :
    weightT F D b w = weightT F (D.erase i) (put b i .X) w +
      weightT F (D.erase i) (put b i .Y) w + weightT F (D.erase i) (put b i .Z) w := by
  have p := List.perm_cons_erase hi
  have q := neqperm (ndT b d) (ndT b (d.perm p)) (by
    intro t; rw [fixed _ d,fixed _ (d.perm p)]; simp only [p.mem_iff])
  unfold weightT
  rw [tp q,axes,ta,ta]
theorem wtLocal {F H : Frame} (e : Local F H) (w : Nat → Int) : hist F w = hist H w := by
  obtain ⟨v,f,p,u,inj,t⟩ := e
  have g := reperm standard H.nd standard p inj
  unfold hist
  rw [← tp g,tm,← v]
  apply te
  intro a _
  have m := u.filter (fun y => H.V.all fun i => !(E H (reindex F.V standard p a) y i))
  rw [List.filter_map,List.filter_congr (q:=fun x => F.V.all fun i => !(E F a x i)) ?_] at m
  · have u := m.length_eq
    rw [List.length_map] at u
    exact congrArg w (congrArg Nat.log2 u)
  intro x hx
  simp only [Function.comp_apply,← v]
  rw [Bool.eq_iff_iff,List.all_eq_true,List.all_eq_true]
  apply forall_congr'; intro i; apply forall_congr'
  intro hi
  simp [E,reindex,hi,t x ((memC F.nd).mp hx) i hi]
end StabilizerRigidity
