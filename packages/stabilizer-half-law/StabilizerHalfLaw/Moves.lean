module
public import StabilizerHalfLaw.Faces
@[expose] public section
namespace StabilizerHalfLaw
open InterlaceDesert StabilizerRigidity
set_option maxHeartbeats 1200000
abbrev Mat := Nat → Nat → Bool
def unpack (x : Nat) : Mat := fun i j => x.testBit (8*i+j)
def ix (d : Ids) (i : Nat) := d.getD i 0
def Fits (G : Graph) (D : Ids) (m : Mat) :=
  ∀ i j, i < D.length → j < D.length → edge G (ix D i) (ix D j) = m i j
def toggle (m : Mat) (v : Nat) : Mat :=
  fun i j => m i j ^^ (m v j && (m i v ^^ (i == j)))
def jump (m : Mat) (path : Ids) := path.foldl toggle m
def agrees (n : Nat) (m : Mat) (path p : Ids) (a : Mat) :=
  path.all (fun i => i < n) && p.isPerm (List.range n) &&
  (List.range n).all fun i => (List.range n).all fun j =>
    jump m path (ix p i) (ix p j) == a i j

/-- The ambient graph can change. Every containing face keeps its free count. -/
structure Move (G : Graph) (D : Ids) (H : Graph) (L : Ids) : Prop where
  sites : H.V = G.V
  perm : L.Perm D
  keep : ∀ S, Valid G S → D ⊆ S → free G S = free H S

variable {G H K : Graph} {D L R : Ids} {m a : Mat} {i j n : Nat}
theorem order_free (d : D.Nodup) (p : L.Perm D) : free G D = free G L := by
  have e := neqperm (ndT standard d) (ndT standard (d.perm p.symm)) (by
    intro x; rw [fixed _ d,fixed _ (d.perm p.symm)]; simp only [p.mem_iff])
  exact tp e _
theorem Move.same (G : Graph) (D : Ids) : Move G D G D :=
  ⟨rfl,.refl _,fun _ _ _ => rfl⟩
theorem Move.valid (r : Move G D H L) (d : Valid G D) : Valid H L :=
  ⟨d.nd.perm r.perm.symm, fun _ h => r.sites.symm ▸ d.sub (r.perm.subset h)⟩
theorem Move.count (r : Move G D H L) (d : Valid G D) : free G D = free H L :=
  (r.keep D d (fun _ e => e)).trans (order_free d.nd r.perm)
theorem Move.trans (r : Move G D H L) (s : Move H L K R) : Move G D K R :=
  ⟨s.sites.trans r.sites,s.perm.trans r.perm,fun S v e => (r.keep S v e).trans
    (s.keep S ⟨v.nd,by rw [r.sites]; exact v.sub⟩ (fun _ h => e (r.perm.subset h)))⟩
theorem Move.cons (r : Move G D H L) (v : Nat) : Move G (v::D) H (v::L) :=
  ⟨r.sites,r.perm.cons _,fun S d h => r.keep S d (fun _ e => h (List.mem_cons_of_mem _ e))⟩
theorem lcMove (d : Valid G D) (u : i ∈ D) : Move G D (LC G i (d.sub u)) D :=
  ⟨rfl,.refl _,fun _ v h => freeLC _ v.nd (h u)⟩

theorem ix_eq (hi : i < D.length) : ix D i = D[i] := by
  simp [ix,List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi]
theorem ix_mem (hi : i < D.length) : ix D i ∈ D := by rw [ix_eq hi]; exact List.getElem_mem _
theorem ix_map (f : Nat → Nat) (hi : i < D.length) :
    ix (D.map f) i = f (ix D i) := by
  rw [ix_eq (by simpa using hi : i < (D.map f).length),List.getElem_map,ix_eq hi]
theorem ix_cons (v i : Nat) (D : Ids) : ix (v::D) (i+1) = ix D i :=
  List.getD_cons_succ
theorem lcFits (d : Valid G D) (f : Fits G D m) (hi : i < D.length) :
    Fits (LC G (ix D i) (d.sub (ix_mem hi))) D (toggle m i) := by
  intro j k hj hk
  have u : (ix D j == ix D k) = (j == k) := by
    rw [Bool.eq_iff_iff,beq_iff_eq,beq_iff_eq,ix_eq hj,ix_eq hk,d.nd.getElem_inj]
  change (edge G (ix D j) (ix D k) ^^ (edge G (ix D i) (ix D k) &&
    (edge G (ix D j) (ix D i) ^^ (ix D j == ix D k)))) = _
  rw [u,f j k hj hk,f i k hi hk,f j i hj hi]; rfl

theorem pathFits (d : Valid G D) (f : Fits G D m) (l : Ids) (h : ∀ i ∈ l, i < D.length) :
    ∃ H, Move G D H D ∧ Fits H D (jump m l) := by
  induction l generalizing G m with
  | nil => exact ⟨G,Move.same G D,f⟩
  | cons i l ih =>
    have hi := h i (by simp)
    have v := lcMove d (ix_mem hi)
    obtain ⟨K,w,g⟩ := ih (v.valid d) (lcFits d f hi) (fun j hj => h j (by simp [hj]))
    exact ⟨K,v.trans w,g⟩
def Maps (n : Nat) (m a : Mat) := ∀ (G : Graph) (D : Ids), Valid G D → D.length = n →
  Fits G D m → ∃ H L, Move G D H L ∧ Fits H L a
theorem certify (n : Nat) (m : Mat) (l p : Ids) (a : Mat)
    (check : agrees n m l p a = true) : Maps n m a := by
  intro G D d hn f
  subst n
  simp only [agrees,Bool.and_eq_true,List.all_eq_true,decide_eq_true_eq,List.isPerm_iff,
    beq_iff_eq] at check
  obtain ⟨⟨u,v⟩,w⟩ := check
  obtain ⟨H,t,g⟩ := pathFits d f l u
  have x : (List.range D.length).map (ix D) = D := by
    apply List.ext_getElem (by simp)
    intro i _ hi
    rw [List.getElem_map,List.getElem_range,ix_eq hi]
  have e := v.map (ix D)
  rw [x] at e
  refine ⟨H,_,t.trans ⟨rfl,e,fun _ _ _ => rfl⟩,?_⟩
  intro i j hi hj
  rw [List.length_map] at hi hj
  have b (k : Nat) (hk : k < p.length) := List.mem_range.mp (v.subset (ix_mem hk))
  rw [ix_map _ hi,ix_map _ hj,g _ _ (b i hi) (b j hj)]
  exact w i (by simp [← e.length_eq];simpa using hi) j (by simp [← e.length_eq];simpa using hj)

def Value (n : Nat) (m : Mat) (k : Int) := ∀ (G : Graph) (D : Ids), Valid G D →
    D.length = n → Fits G D m → free G D = k

theorem Maps.value {k : Int} (r : Maps n m a) (t : Value n a k) : Value n m k := by
  intro G D d hn f
  obtain ⟨H,L,u,v⟩ := r G D d hn f
  exact (u.count d).trans (t H L (u.valid d) (u.perm.length_eq.trans hn) v)
end StabilizerHalfLaw
