module
public import InterlaceDesert.Flip
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1200000
variable {D : Ids} {i : Nat} (G : Graph) (s : Vec)
structure Valid (D : Ids) : Prop where
  nd : D.Nodup
  sub : D ⊆ G.V
def face (D : Ids) (w : Nat → Int) := total (cube D) fun x => w (nul G (s ⊕ᵥ x))
def weight (k : Nat) := (-2:Int)^k
def signN (k : Nat) := (-1:Int)^k
def Low (s : Vec) (D : Ids) (k : Nat) := ∀ x, Supported D x → nul G (s ⊕ᵥ x) ≤ k
theorem move (x y w : Vec) : x ⊕ᵥ (y ⊕ᵥ w) = y ⊕ᵥ x ⊕ᵥ w := by rw [comm y x,assoc]
theorem splitF (a : Valid G D) (hi : i ∈ D) (w : Nat → Int) :
    face G s D w = face G s (D.erase i) w + face G (unitV i ⊕ᵥ s) (D.erase i) w := by
  have p := List.perm_cons_erase hi
  have t := neqperm (ndC a.nd) (ndC (a.nd.perm p)) (by
    intro x; rw [memC a.nd,memC (a.nd.perm p)]
    exact ⟨fun h => h.mono p.subset,fun h => h.mono p.symm.subset⟩)
  unfold face
  rw [tp t,cube,ta,tm]
  simp only [move s (unitV i)]
theorem shiftF (a : Valid G D) {x : Vec} (hx : Supported D x) (w : Nat → Int) :
    face G (s ⊕ᵥ x) D w = face G s D w := by
  have t := tp ((subC a.nd).trans ((memC a.nd).mpr hx)) (fun y => w (nul G (s ⊕ᵥ y)))
  rw [tm] at t
  simpa only [face,assoc] using t
theorem zeroN : nul G z = 0 := by
  have p := neqperm (sk G z).nd (l:=ker G z) (m:=[z]) (by simp) (by
    intro x
    rw [List.mem_singleton]
    refine ⟨fun h => ?_,by rintro rfl; exact (sk G z).zero⟩
    obtain ⟨a,b⟩ := (mk G z x).mp h
    funext i
    by_cases hi : i ∈ G.V
    · exact b i hi
    exact a i hi)
  unfold nul
  rw [p.length_eq]; rfl
theorem signStep (hi : i ∈ G.V) : signN (nul G (unitV i ⊕ᵥ s)) = - signN (nul G s) := by
  unfold signN
  rcases step G s hi with e|e
  · rw [← e,Int.pow_succ]; omega
  rw [e,Int.pow_succ]; omega
theorem balanced (a : Valid G D) (hd : D ≠ []) : face G s D signN = 0 := by
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil D hd
  rw [splitF G s a hi]
  unfold face
  have h := te (l:=cube (D.erase i)) (f:=fun x => signN (nul G (unitV i ⊕ᵥ s ⊕ᵥ x)))
    (g:=fun x => -1 * signN (nul G (s ⊕ᵥ x)))
    (fun x _ => by rw [assoc,signStep G _ (a.sub hi),Int.neg_one_mul])
  rw [h,tscale]; omega
theorem pm (k : Nat) : signN k = (if k%2=1 then -1 else 1) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    unfold signN at *
    rw [Int.pow_succ,ih]
    split <;> split <;> omega
theorem powW (k : Nat) : weight k = signN k * 2^k := by
  unfold weight signN
  rw [← Int.mul_pow]; rfl
theorem modW (k : Nat) : weight k % 3 = 1 := by
  induction k with
  | zero => rfl
  | succ k ih => unfold weight at *; rw [Int.pow_succ]; omega
theorem term (k : Nat) :
    3 * hit 0 k + 3 * alpha k + weight k = 1 + 3 * signN k := by
  by_cases b : k < 3
  · match k with
    | 0 | 1 | 2 => decide
    | k+3 => omega
  have e := modW k
  rw [powW,pm] at e
  rw [powW,pm,alpha,hit]
  split <;> try omega
  split <;> try omega
  all_goals skip <;> rename_i h <;> simp [h] at e ⊢ <;> omega
theorem mass (a : Valid G D) (hd : D ≠ []) :
    3 * face G s D (hit 0) + 3 * face G s D alpha + face G s D weight = 2^D.length := by
  have h := te (l:=cube D) (fun x _ => term (nul G (s ⊕ᵥ x)))
  simp only [tadd,tscale,tconst,lenC,Int.natCast_pow,Int.cast_ofNat_Int,Int.mul_one] at h
  have b := balanced G s a hd
  unfold face at *
  rw [b] at h
  omega
theorem signDot (a : Valid G D) (x : Vec) (hx : Supported D x) :
    signN (nul G (s ⊕ᵥ x)) = signN (nul G s) * sg (dot D x x) := by
  induction D generalizing x with
  | nil =>
    have e : x = z := funext fun i => hx _ (by simp)
    simp [e,dot,sg]
  | cons i D ih =>
    have t := a.sub (List.mem_cons_self ..)
    obtain ⟨b,d⟩ := List.nodup_cons.mp a.nd
    have c : Valid G D := ⟨d,fun _ h => a.sub (by simp [h])⟩
    have e := (memC a.nd).mpr hx
    rw [cube,List.mem_append,List.mem_map] at e
    rcases e with e|⟨y,e,rfl⟩
    · have u := (memC d).mp e
      rw [ih c _ u,dot,u i b]; simp
    have u := (memC d).mp e
    have r : dot D (unitV i ⊕ᵥ y) (unitV i ⊕ᵥ y) = dot D y y := by
      rw [dp,dp' D _ _ y,dz (x:=unitV i) (by
        intro j hj; simp [unitV,show i ≠ j by rintro rfl; contradiction]),dz (y:=unitV i) (by
        intro j hj; simp [unitV,show i ≠ j by rintro rfl; contradiction])]
      simp
    rw [move,assoc,signStep G _ t,ih c _ u,dot,r]
    have v : (unitV i ⊕ᵥ y) i = true := by simp [plus,unitV,u _ b]
    rw [v,sgx]; simp [sg,Int.mul_neg]
end InterlaceDesert
