module
public import InterlaceDesert.Flip
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 2000000
variable (G : Graph) (u v : Nat)
def expandV (x : Vec) (b : Bool) : Vec := fun i =>
  if i == v then b else if i == u then x u ^^ b else x i
theorem flin (x y : Vec) : foldV u v (x ⊕ᵥ y) = foldV u v x ⊕ᵥ foldV u v y := by
  funext i
  unfold foldV plus
  split <;> simp [*] <;> split <;> simp [Bool.xor_left_comm]
theorem tlin (x y : Vec) : twinMap G u v (x ⊕ᵥ y) = twinMap G u v x ⊕ᵥ twinMap G u v y := by
  funext i
  unfold twinMap
  change (if i == v then G.A (foldV u v (x ⊕ᵥ y)) u ^^ (x ⊕ᵥ y) u else
    if i == u then G.A (foldV u v (x ⊕ᵥ y)) u ^^ (x ⊕ᵥ y) v else G.A (foldV u v (x ⊕ᵥ y)) i) = _
  rw [flin,G.linear]
  simp only [plus]
  split <;> try split
  all_goals simp [Bool.xor_left_comm]
variable {u v}
theorem uv (hu : u ∈ G.V) (hv : v ∉ G.V) : u ≠ v := by rintro rfl; contradiction
theorem fsup (hu : u ∈ G.V) {x : Vec} (h : Supported (v::G.V) x) : Supported G.V (foldV u v x) := by
  intro i hi
  by_cases e : i=v
  · subst i; simp [foldV]
  simp [foldV,e,h i (by simp [e,hi])]
  intro b; subst i; contradiction
theorem talt (hu : u ∈ G.V) (hv : v ∉ G.V) (x : Vec) (hx : Supported (v::G.V) x) :
    dot (v::G.V) x (twinMap G u v x) = false := by
  have ne := uv G hu hv
  let y := foldV u v x
  let w := twinMap G u v x
  have t (l : Ids) (d : l.Nodup) (h : l ⊆ G.V) :
      dot l x w = (dot l y (G.A y) ^^ (decide (u ∈ l) && x v && w v)) := by
    induction l with
    | nil => rfl
    | cons j l ih =>
      obtain ⟨b,d⟩ := List.nodup_cons.mp d
      have jv : j ≠ v := fun e => hv (e ▸ h (List.mem_cons_self ..))
      rw [dot,dot,ih d (fun _ e => h (by simp [e]))]
      by_cases e : j=u
      · subst j
        have yu : y u = (x u ^^ x v) := by simp [y,foldV,beq_eq_false_iff_ne.mpr ne]
        have wu : w u = (G.A y u ^^ x v) := by simp [w,twinMap,y,ne]
        have wv : w v = (G.A y u ^^ x u) := by simp [w,twinMap,y]
        rw [yu,wu,wv]
        simp only [List.mem_cons,b,decide_false,decide_true,or_false]
        cases x u <;> cases x v <;> cases G.A y u <;> simp
      have jy : y j = x j := by simp [y,foldV,beq_eq_false_iff_ne.mpr e,beq_eq_false_iff_ne.mpr jv]
      have jw : w j = G.A y j := by simp [w,twinMap,y,e,jv]
      rw [jy,jw]; simp [Ne.symm e]
  change dot (v::G.V) x w = false
  rw [dot,t G.V G.nd (fun _ h => h),G.alt _ (fsup G hu hx)]
  simp [hu]
def twin (hu : u ∈ G.V) (hv : v ∉ G.V) : Graph :=
  ⟨v::G.V,List.nodup_cons.mpr ⟨hv,G.nd⟩,twinMap G u v,tlin G u v,talt G hu hv⟩
def forced (u v : Nat) (s y : Vec) := s v && (if s u then G.A y u else y u)
theorem tk (hu : u ∈ G.V) (hv : v ∉ G.V) (s x : Vec) :
    x ∈ ker (twin G hu hv) s ↔
    Supported (v::G.V) x ∧ foldV u v x ∈ ker G (foldV u v s) ∧
      x v = forced G u v s (foldV u v x) := by
  have ne := uv G hu hv
  let y := foldV u v x
  let t := foldV u v s
  let H := twin G hu hv
  have eq (i : Nat) (hi : i ∈ G.V) (e : i ≠ u) : err H s x i = err G t y i := by
    have iv : i ≠ v := by rintro rfl; contradiction
    simp [err,H,twin,twinMap,t,y,foldV,e,iv,beq_eq_false_iff_ne.mpr iv,beq_eq_false_iff_ne.mpr e]
  have both : (err H s x v = false ∧ err H s x u = false) ↔
      (err G t y u = false ∧ x v = forced G u v s y) := by
    have a : H.A x v = (G.A y u ^^ x u) := by simp [H,twin,twinMap,y]
    have b : H.A x u = (G.A y u ^^ x v) := by simp [H,twin,twinMap,y,ne]
    have c : y u = (x u ^^ x v) := by simp [y,foldV,beq_eq_false_iff_ne.mpr ne]
    have d : t u = (s u ^^ s v) := by simp [t,foldV,beq_eq_false_iff_ne.mpr ne]
    simp only [err,a,b,c,d,forced]
    cases s u <;> cases s v <;> cases x u <;> cases x v <;> cases G.A y u <;> decide
  rw [mk,mk]
  constructor
  · rintro ⟨p,q⟩
    obtain ⟨b,c⟩ := both.mp ⟨q v (by simp [twin]),q u (by simp [twin,hu])⟩
    refine ⟨p,⟨fsup G hu p,fun i hi => ?_⟩,c⟩
    by_cases e : i=u
    · subst i; exact b
    exact (eq i hi e).symm.trans (q i (by simp [twin,hi]))
  rintro ⟨p,⟨_,q⟩,c⟩
  obtain ⟨b,d⟩ := both.mpr ⟨q u hu,c⟩
  refine ⟨p,fun i hi => ?_⟩
  rcases List.mem_cons.mp hi with rfl|hi
  · exact b
  by_cases e : i=u
  · subst i; exact d
  exact (eq i hi e).trans (q i hi)
theorem inverse (hu : u ∈ G.V) (hv : v ∉ G.V) {y : Vec} (hy : Supported G.V y) (b : Bool) :
    foldV u v (expandV u v y b) = y := by
  have ne := uv G hu hv
  funext i
  by_cases e : i=v
  · subst i; simp [foldV,hy v hv]
  by_cases g : i=u
  · subst i; simp [foldV,expandV,beq_eq_false_iff_ne.mpr ne]
  simp [foldV,expandV,beq_eq_false_iff_ne.mpr e,beq_eq_false_iff_ne.mpr g]
theorem tnul (hu : u ∈ G.V) (hv : v ∉ G.V) (s : Vec) :
    nul (twin G hu hv) s = nul G (foldV u v s) := by
  let f := fun y => expandV u v y (forced G u v s y)
  let L := ker G (foldV u v s)
  have inv (y : Vec) (hy : y ∈ L) : foldV u v (f y) = y :=
    inverse G hu hv ((mk G _ _).mp hy).1 _
  have p : (L.map f).Perm (ker (twin G hu hv) s) := by
    apply neqperm (ndmap (sk G _).nd (fun x hx y hy e =>
      (inv x hx).symm.trans ((congrArg (foldV u v) e).trans (inv y hy)))) (sk _ _).nd
    intro x
    rw [List.mem_map,tk G hu hv]
    constructor
    · rintro ⟨y,hy,rfl⟩
      rw [inv y hy]
      refine ⟨?_,hy,by simp [f,expandV]⟩
      intro i hi
      simp at hi
      have e : i ≠ u := by rintro rfl; exact hi.2 hu
      simp [f,expandV,beq_eq_false_iff_ne.mpr hi.1,beq_eq_false_iff_ne.mpr e,((mk G _ _).mp hy).1 i hi.2]
    rintro ⟨_,hy,e⟩
    refine ⟨_,hy,?_⟩
    unfold f
    rw [← e]
    funext i
    have ne := uv G hu hv
    by_cases a : i=v
    · subst i; simp [expandV]
    by_cases b : i=u
    · subst i; simp [expandV,foldV,beq_eq_false_iff_ne.mpr ne]
    simp [expandV,foldV,beq_eq_false_iff_ne.mpr a,beq_eq_false_iff_ne.mpr b]
  unfold nul
  rw [← p.length_eq,List.length_map]
theorem double (hu : u ∈ G.V) (hv : v ∉ G.V) (w : Nat → Int) :
    spectrum (twin G hu hv) w = 2 * spectrum G w := by
  have ne := uv G hu hv
  have e (s : Vec) (hs : s ∈ cube G.V) : foldV u v s = s ∧
      foldV u v (unitV v ⊕ᵥ s) = unitV u ⊕ᵥ s := by
    have a := ((memC G.nd).mp hs) v hv
    constructor <;> funext i
    all_goals
      by_cases b : i=v
      · subst i; simp [foldV,a,plus,unitV,beq_eq_false_iff_ne.mpr ne]
      by_cases c : i=u
      · subst i; simp [foldV,a,plus,unitV,beq_eq_false_iff_ne.mpr ne,beq_eq_false_iff_ne.mpr (Ne.symm ne)]
      simp [foldV,plus,unitV,beq_eq_false_iff_ne.mpr b,beq_eq_false_iff_ne.mpr c,
        beq_eq_false_iff_ne.mpr (Ne.symm b),beq_eq_false_iff_ne.mpr (Ne.symm c)]
  unfold spectrum
  change total (cube (v::G.V)) _ = _
  rw [cube,ta,tm,te (fun s hs => congrArg w ((tnul G hu hv s).trans (congrArg (nul G) (e s hs).1))),
      te (fun s hs => congrArg w ((tnul G hu hv (unitV v ⊕ᵥ s)).trans (congrArg (nul G) (e s hs).2)))]
  have p := tp ((subC G.nd).trans ((memC G.nd).mpr (su hu))) (fun s => w (nul G s))
  rw [tm] at p
  rw [p]; omega
end InterlaceDesert
