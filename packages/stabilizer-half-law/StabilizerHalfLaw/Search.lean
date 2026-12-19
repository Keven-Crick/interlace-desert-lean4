module
public import StabilizerHalfLaw.Moves
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
set_option maxHeartbeats 1200000
variable {G : Graph} {v n j : Nat} {D : Ids} {m : Mat} {x y w : Int}
def trim (a : Mat) : Mat := fun i j => a (i+1) (j+1)
def extend (a : Mat) (u : Nat) : Mat
  | 0,0 => false
  | 0,j+1 | j+1,0 => u.testBit j
  | i+1,j+1 => a i j
theorem value_nil : Value 0 (unpack 0) 1 := by
  intro G D _ h _
  have e : D = [] := List.eq_nil_of_length_eq_zero h
  have t : StabilizerRigidity.h (graphF G) standard = 0 := (xzH G z).trans (zeroN G)
  simp [free,weightT,e,axes,total,t,hit]

theorem tailOK (d : Valid G (v::D)) : Valid G D :=
  ⟨(List.nodup_cons.mp d.nd).2,fun _ h => d.sub (List.mem_cons_of_mem _ h)⟩
theorem trim_ok (f : Fits G (v::D) m) : Fits G D (trim m) := by
  intro i j hi hj
  rw [← ix_cons v i,← ix_cons v j]
  exact f _ _ (by simpa) (by simpa)

theorem value_node (n : Nat) (m : Mat) (j : Nat) (e : j < n ∧ m 0 (j+1) = true)
    (a : Value n (trim m) x) (b : Value n (trim (toggle m 0)) y)
    (c : Value n (trim (toggle (toggle m (j+1)) 0)) w) :
    Value (n+1) m (x+y+w) := by
  intro G S h l f
  cases S with
  | nil => contradiction
  | cons v D =>
    have t : D.length = n := Nat.succ.inj l
    have d := tailOK h
    have u := (List.nodup_cons.mp h.nd).1
    have i : 0 < (v::D).length := by simp
    have k : j+1 < (v::D).length := by omega
    have r := lcFits h f i
    have s := lcFits h f k
    have m1 := ix_mem (show j < D.length by omega)
    have v1 := h.sub (List.mem_cons_self (a:=v) (l:=D))
    have u1 : edge G v (ix D j) = true := (f _ _ i k).trans e.2
    have r1 := lcFits (G:=LC G (ix D j) (d.sub m1)) (D:=v::D) ⟨h.nd,h.sub⟩
      (m:=toggle m (j+1)) s i
    rw [splitFree v1 d.nd u,pivot v1 (d.sub m1) d.nd m1 u u1,
      a G D d t (trim_ok f),b (LC G v v1) D ⟨d.nd,d.sub⟩ t (trim_ok r),c (LC (LC G (ix D j) (d.sub m1)) v v1) D ⟨d.nd,d.sub⟩ t (trim_ok r1)]

theorem value_iso (n : Nat) (m : Mat)
    (e : (List.range n).all (fun j => !(m 0 (j+1))) = true)
    (a : Value n (trim m) x) (b : Value n (trim (toggle m 0)) y) :
    Value (n+1) m (x+y) := by
  intro G S h l f
  cases S with
  | nil => contradiction
  | cons v D =>
    have t : D.length = n := Nat.succ.inj l
    have d := tailOK h
    have u := (List.nodup_cons.mp h.nd).1
    have i : 0 < (v::D).length := by simp
    have r := lcFits h f i
    have v1 := h.sub (List.mem_cons_self (a:=v) (l:=D))
    have no (j : Nat) (hj : j ∈ D) : edge G v j = false := by
      obtain ⟨k,hk,rfl⟩ := List.mem_iff_getElem.mp hj
      rw [← ix_eq hk]
      exact (f 0 (k+1) i (by simpa)).trans
        ((Bool.not_eq_true' _).mp (List.all_eq_true.mp e k (by simp [← t,hk])))
    rw [splitFree v1 d.nd u,isolated v1 d.nd u no,Int.add_zero,
      a G D d t (trim_ok f),b (LC G v v1) D ⟨d.nd,d.sub⟩ t (trim_ok r)]

/-- If a face is above the cutoff, at least one child is above the preceding
    cutoff. Realize that child by changing the graph in the ambient vertex set. -/
theorem heavy (d : Valid G (v::D)) (p : 0 ≤ x) (r : 3*x < free G (v::D)) :
    ∃ H, Move G (v::D) H (v::D) ∧ x < free H D := by
  have a := tailOK d
  have hv : v ∈ v::D := by simp
  have nv := (List.nodup_cons.mp d.nd).1
  rw [splitFree (d.sub hv) a.nd nv] at r
  by_cases e : x < free G D
  · exact ⟨_,Move.same G _,e⟩
  by_cases b : x < free (LC G v (d.sub hv)) D
  · exact ⟨_,lcMove d hv,b⟩
  have k : x < branch G D v .X := by omega
  have g : ∃ j ∈ D, edge G v j = true := by
    apply Classical.byContradiction
    intro z
    rw [isolated (d.sub hv) a.nd nv (fun i hi => Bool.eq_false_iff.mpr (fun t => z ⟨i,hi,t⟩))] at k
    omega
  obtain ⟨j,hj,t⟩ := g
  rw [pivot (d.sub hv) (a.sub hj) a.nd hj nv t] at k
  have m := lcMove d (List.mem_cons_of_mem _ hj)
  exact ⟨_,m.trans (lcMove (m.valid d) hv),k⟩

theorem bits_lt {α : Type} (p : α → Bool) (l : List α) : bits p l < 2^l.length := by
  induction l with
  | nil => simp [bits]
  | cons i l ih => rw [bits,List.length_cons,Nat.pow_succ]; split <;> omega

theorem extendFits (d : Valid G (v::D)) (f : Fits G D m) :
    Fits G (v::D) (extend m (bits (edge G v) D)) := by
  have hv := d.sub (List.mem_cons_self (a:=v) (l:=D))
  intro i j hi hj
  cases i <;> cases j
  · exact azero G hv
  · rename_i j
    have h := Nat.lt_of_succ_lt_succ hj
    rw [ix_cons,ix_eq h]; exact (readBits _ _ j h).symm
  · rename_i i
    have h := Nat.lt_of_succ_lt_succ hi
    rw [ix_cons,ix_eq h]
    exact (col ((tailOK d).sub (List.getElem_mem h)) hv).trans (readBits (edge G v) _ i h).symm
  · rw [ix_cons,ix_cons]; exact f _ _ (Nat.lt_of_succ_lt_succ hi) (Nat.lt_of_succ_lt_succ hj)

def Reps (G : Graph) (D : Ids) (s : Ids) :=
  ∃ k ∈ s, ∃ H E, Move G D H E ∧ Fits H E (unpack k)
def Level (n : Nat) (c : Int) (s : Ids) :=
  ∀ (G : Graph) (D : Ids), Valid G D → D.length = n → c < free G D → Reps G D s
def Case (n : Nat) (c : Int) (s : Ids) (m : Mat) :=
  ∀ (G : Graph) (D : Ids), Valid G D → D.length = n → Fits G D m → c < free G D → Reps G D s
theorem start : Level 0 0 [0] := by
  intro G D _ h _
  refine ⟨0,by simp,G,D,Move.same G D,?_⟩
  intro i _ hi _; omega

variable {s r : Ids} {k : Nat}
theorem low (c : Int) (s : Ids) (v : Value n m x) (e : x ≤ c) : Case n c s m := by
  intro G D d t h u
  rw [v G D d t h] at u; omega
theorem keep (c : Int) (s : Ids) (h : Maps n m (unpack k)) (e : k ∈ s) :
    Case n c s m := fun G D d t f _ => ⟨k,e,h G D d t f⟩
def Block (n : Nat) (c : Int) (r : Ids) (k lo hi : Nat) :=
  ∀ u : Nat, lo ≤ u → u < hi → Case (n+1) c r (extend (unpack k) u)
theorem merge {l i j : Nat}
    (a : Block n x r k l i) (b : Block n x r k i j) : Block n x r k l j := by
  intro u g h
  by_cases t : u < i
  · exact a u g t
  exact b u (by omega) h
theorem singleCase (n : Nat) (k u : Nat)
    (h : Case (n+1) x r (extend (unpack k) u)) : Block n x r k u (u+1) := by
  intro a ha hb
  rwa [show a = u by omega]
theorem advance (old : Level n x s) (c : Int) (r : Ids) (p : 0 ≤ x ∧ 3*x ≤ c)
    (test : ∀ k ∈ s, Block n c r k 0 (2^n)) : Level (n+1) c r := by
  intro G S d e t
  cases S with
  | nil => contradiction
  | cons v D =>
    have q : D.length = n := Nat.succ.inj e
    obtain ⟨H,a,b⟩ := heavy d p.1 (by omega : 3*x < _)
    obtain ⟨k,hk,K,L,u,f⟩ := old H D (tailOK (a.valid d)) q b
    have w := a.trans (u.cons v)
    have len := u.perm.length_eq.trans q
    have m := bits_lt (edge K v) L
    rw [len] at m
    obtain ⟨j,hj,J,T,o,g⟩ := test k hk _ (Nat.zero_le _) m K _ (w.valid d)
      (w.perm.length_eq.trans e) (extendFits (w.valid d) f) (by rw [← w.count d]; exact t)
    exact ⟨j,hj,J,T,w.trans o,g⟩
end StabilizerHalfLaw
