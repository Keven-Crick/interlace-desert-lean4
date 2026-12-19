module
public import InterlaceDesert.Master
public import InterlaceDesert.Twin
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1800000
/-- The two recorded parities are those on the left and on all vertices. -/
structure Stairs (G : Graph) (L : Vec) : Prop where
  alt : ∀ x, dot G.V x (G.A x) = false
  det : ∀ x, dot G.V x L = false → dot G.V x x = false →
    (∀ i ∈ G.V, x i = true → G.A x i = false) → ∀ i ∈ G.V, x i = false
  sides : ∀ x c d, (∀ i ∈ G.V, (G.A x i ^^ x i) = (if L i then c else d)) →
    dot G.V x L = c ∧ dot G.V x x = (c ^^ d) ∧
    (c = false → d = false → ∀ i ∈ G.V, x i = false)
def extendA (G : Graph) (L : Vec) (u v : Nat) (x : Vec) : Vec := fun i =>
  if i = u then dot G.V x L else if i = v then dot G.V x x else
    G.A x i ^^ (x u && L i) ^^ x v
def extendL (L : Vec) (u v : Nat) : Vec :=
  fun i => if i = u then true else if i = v then false else L i
variable (G : Graph) (L : Vec) {u v : Nat}
theorem extlin (u v : Nat) (x y : Vec) :
    extendA G L u v (x ⊕ᵥ y) = extendA G L u v x ⊕ᵥ extendA G L u v y := by
  funext i
  unfold extendA
  rw [dp,diagAdd,G.linear]
  simp only [plus]
  split
  · rfl
  split
  · rfl
  cases L i <;> simp [Bool.xor_comm,Bool.xor_left_comm]
theorem onOld {i : Nat} (hu : u ∉ G.V) (hv : v ∉ G.V) (hi : i ∈ G.V) (x : Vec) :
    extendA G L u v x i = (G.A x i ^^ (x u && L i) ^^ x v) ∧ extendL L u v i = L i := by
  have a : i ≠ u := by rintro rfl; contradiction
  have b : i ≠ v := by rintro rfl; contradiction
  simp [extendA,extendL,a,b]
theorem extAlt (st : Stairs G L) (hu : u ∉ G.V) (hv : v ∉ G.V) (ne : u ≠ v)
    (x : Vec) : dot (u::v::G.V) x (extendA G L u v x) = false := by
  have e (D : Ids) (t : D ⊆ G.V) : dot D x (extendA G L u v x) =
      (dot D x (G.A x) ^^ (x u && dot D x L) ^^ (x v && dot D x x)) := by
    induction D with
    | nil => simp [dot]
    | cons i D ih =>
      simp only [dot,ih (fun _ e => t (by simp [e])),(onOld G L hu hv (t (List.mem_cons_self ..)) x).1]
      cases x i <;> cases x u <;> cases x v <;> simp [Bool.xor_comm,Bool.xor_left_comm]
  rw [dot,dot,e _ (fun _ h => h),st.alt]
  simp [extendA,Ne.symm ne,Bool.xor_left_comm,Bool.xor_comm]
def grow (st : Stairs G L) (hu : u ∉ G.V) (hv : v ∉ G.V) (ne : u ≠ v) : Graph :=
  ⟨u::v::G.V,by simp [ne,hu,hv,G.nd],extendA G L u v,extlin G L u v,fun x _ => extAlt G L st hu hv ne x⟩
theorem extSt (st : Stairs G L) (hu : u ∉ G.V) (hv : v ∉ G.V) (ne : u ≠ v) :
    Stairs (grow G L st hu hv ne) (extendL L u v) := by
  have a (x : Vec) : dot (u::v::G.V) x (extendL L u v) = (x u ^^ dot G.V x L) := by
    rw [dot,dot,dc G.V,onD (x:=extendL L u v) (y:=L) (D:=G.V)
      (fun i hi => (onOld G L hu hv hi x).2),dc G.V]
    simp [extendL,Ne.symm ne]
  have b (x : Vec) : dot (u::v::G.V) x x = (x u ^^ x v ^^ dot G.V x x) := by simp [dot]
  refine ⟨extAlt G L st hu hv ne,?_,?_⟩
  · intro x c d k
    change ∀ i ∈ u::v::G.V, x i = true → extendA G L u v x i = false at k
    change dot (u::v::G.V) x _ = false at c d
    rw [a] at c
    rw [b] at d
    have i := k u (by simp)
    have j := k v (by simp)
    simp [extendA,Ne.symm ne] at i j
    have t : x u = false ∧ x v = false ∧ dot G.V x L = false ∧ dot G.V x x = false := by
      revert c d i j
      cases x u <;> cases x v <;> cases dot G.V x L <;> cases dot G.V x x <;> decide
    obtain ⟨p,q,r,s⟩ := t
    have e := st.det x r s (by
      intro i hi f
      have h := k i (by simp [hi]) f
      rw [(onOld G L hu hv hi x).1] at h
      simpa [p,q] using h)
    intro i hi
    change i ∈ u::v::G.V at hi
    simp at hi
    rcases hi with rfl|rfl|h
    · exact p
    · exact q
    exact e i h
  intro x c d k
  change ∀ i ∈ u::v::G.V, (extendA G L u v x i ^^ x i) = (if extendL L u v i then c else d) at k
  have i := k u (by simp)
  have j := k v (by simp)
  simp [extendA,extendL,Ne.symm ne] at i j
  have t := st.sides x (c ^^ x u ^^ x v) (d ^^ x v) (by
    intro i hi
    have h := k i (by simp [hi])
    obtain ⟨p,q⟩ := onOld G L hu hv hi x
    rw [p,q] at h
    revert h
    cases L i <;> cases x i <;> cases x u <;> cases x v <;> simp <;> grind)
  obtain ⟨l,r,t⟩ := t
  have side : (x u ^^ dot G.V x L) = c ∧ (x u ^^ x v ^^ dot G.V x x) = (c ^^ d) ∧
      x u = c ∧ x v = false := by
    clear t
    revert i j l r
    cases x u <;> cases x v <;> cases dot G.V x L <;> cases dot G.V x x <;> cases c <;> cases d <;> decide
  refine ⟨(a x).trans side.1,(b x).trans side.2.1,?_⟩
  rintro rfl rfl i hi
  have p := side.2.2.1
  have q := side.2.2.2
  change i ∈ u::v::G.V at hi
  simp at hi
  rcases hi with rfl|rfl|e
  · exact p
  · exact q
  exact t (by simp [p,q]) (by simp [q]) i e
theorem stairBound (st : Stairs G L) : ¬High G 3 ∧ r G = 0 := by
  have det (x : Vec) (h : Supported G.V x) (a : dot G.V x L = false) (b : dot G.V x x = false)
      (c : ∀ i ∈ G.V, x i = true → G.A x i = false) : x = z := by
    funext i; by_cases t : i ∈ G.V
    · exact st.det x a b c i t
    exact h i t
  constructor
  · rintro ⟨s,_,k⟩
    let f := fun x => (dot G.V x L,dot G.V x x)
    have d := ndmap (sk G s).nd (f:=f) (by
      intro x hx y hy e
      have p : dot G.V x L = dot G.V y L := congrArg Prod.fst e
      have q : dot G.V x x = dot G.V y y := congrArg Prod.snd e
      obtain ⟨m,w⟩ := (mk G s _).mp ((sk G s).add hx hy)
      have t := det _ m (by rw [dp,p]; simp) (by rw [diagAdd,q]; simp) (by
        intro i hi u
        specialize w i hi
        cases a : s i <;> simp [err,a,u] at w
        exact w)
      exact (injp x (t.trans (xx x).symm)).symm)
    have t := d.length_le_of_subset (l₂:=[(false,false),(false,true),(true,false),(true,true)]) (by
      intro p _
      rcases p with ⟨p,q⟩
      cases p <;> cases q <;> decide)
    rw [List.length_map,ksize] at t
    have h := Nat.pow_le_pow_right (n:=2) (by decide) k
    change 2^nul G s ≤ 4 at t; omega
  have m : (rad G).Perm [z] := by
    apply neqperm (ndf (ndC G.nd) _) (by simp)
    intro x
    simp only [List.mem_singleton]
    constructor
    · intro hx
      change x ∈ rad G at hx
      simp [rad,memC G.nd] at hx
      have a := st.sides x false false (by
        intro i hi; simp [← hx.2 i hi])
      funext i; by_cases b : i ∈ G.V
      · exact a.2.2 rfl rfl i b
      exact hx.1 i b
    rintro rfl
    exact (radical G).subset (subR G z G.V).zero
  unfold r; rw [m.length_eq]; rfl
theorem buildStair (m : Nat) : ∃ H : Graph, ∃ T : Vec, n H = 2*(m+1) ∧ Stairs H T := by
  induction m with
  | zero =>
    let B : Graph := ⟨[0,1],by decide,fun _ => z,by simp,by intros; simp [dot,z]⟩
    refine ⟨B,unitV 0,rfl,?_,?_,?_⟩
    · intro x; simp [B,dot,z]
    · intro x a b _ i hi
      simp [B,dot,unitV] at a b
      simp [B] at hi
      rcases hi with rfl|rfl <;> grind
    intro x c d h
    have a := h 0 (by simp [B])
    have b := h 1 (by simp [B])
    simp [B,unitV,z] at a b
    simp [B,dot,unitV,a,b]
    grind
  | succ m ih =>
    obtain ⟨G,L,k,h⟩ := ih
    have ne : G.V ≠ [] := by intro t; unfold n at k; rw [t,List.length_nil] at k; omega
    let a := G.V.max ne
    have u : a+1 ∉ G.V := fun e => Nat.not_succ_le_self _ (List.le_max_of_mem e)
    have v : a+2 ∉ G.V := by intro e; have t : a+2 ≤ a := List.le_max_of_mem e; omega
    exact ⟨grow G L h u v (by omega),_,by simp [n,grow] at k ⊢; omega,extSt G L h u v (by omega)⟩
theorem scaledStair (m t : Nat) : ∃ H : Graph, n H = 2*(m+1) + t ∧ ¬High H 3 ∧
    3 * c H 0 = 2^n H - 2^t := by
  induction t with
  | zero =>
    obtain ⟨H,T,k,h⟩ := buildStair m
    obtain ⟨u,v⟩ := stairBound H T h
    obtain ⟨a,b⟩ := master H (by omega)
    rw [noHigh H u,Int.sub_zero] at a
    rw [← a,v,Int.pow_zero,Int.mul_one] at b
    have e := pm (n H)
    unfold signN at e
    rw [e,ite_eq_right (by omega)] at b
    exact ⟨H,k,u,b⟩
  | succ t ih =>
    obtain ⟨H,k,h,e⟩ := ih
    have ne : H.V ≠ [] := by intro j; unfold n at k; rw [j,List.length_nil] at k; omega
    obtain ⟨u,hu⟩ := List.exists_mem_of_ne_nil H.V ne
    let v := H.V.max ne + 1
    have hv : v ∉ H.V := fun g => Nat.not_succ_le_self _ (List.le_max_of_mem g)
    let W := twin H hu hv
    have l : n W = n H + 1 := rfl
    refine ⟨W,by omega,?_,?_⟩
    · rintro ⟨x,hx,b⟩
      unfold W at b
      rw [tnul] at b
      exact h ⟨_,fsup H hu hx,b⟩
    have f : c W 0 = 2 * c H 0 := double H hu hv _
    rw [f,l,Int.pow_succ,Int.pow_succ]; omega
theorem realize (d t : Nat) (a : t%2 = d%2) (b : t+6 ≤ d) :
    ∃ H : Graph, n H = d ∧ r H = t ∧ q H 1 = B d t ∧ 41 * 2^d < 128 * q H 1 ∧ 3 * q H 1 < 2^d := by
  obtain ⟨H,k,h,e⟩ := scaledStair ((d-t)/2-1) t
  have l : n H = d := by omega
  rw [l] at e
  obtain ⟨i,j⟩ := master H (by omega)
  rw [noHigh H h,Int.sub_zero,l] at i
  rw [l,← i] at j
  have eq : signN d * weight (r H) = 2^t := by
    unfold signN weight; omega
  rw [powW,pm,pm] at eq
  have p := Int.pow_pos (m:=t) (by decide : (0:Int) < 2)
  have f := Int.pow_pos (m:=r H) (by decide : (0:Int) < 2)
  have u : (2:Int)^r H = 2^t := by split at eq <;> split at eq <;> omega
  rw [int2,int2] at u
  have g : r H = t := by simpa [Nat.log2_two_pow] using congrArg Nat.log2 (Int.ofNat_inj.mp u)
  rw [g] at i
  have v := Nat.pow_le_pow_right (n:=2) (by decide) b
  rw [Nat.pow_add] at v
  have pos := Nat.two_pow_pos t
  refine ⟨H,l,g,by rw [qzero,i],?_,?_⟩ <;> rw [qzero] <;> rw [int2,int2] at e <;> rw [int2] <;> omega
end InterlaceDesert
