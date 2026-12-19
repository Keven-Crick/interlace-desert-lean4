module
public import StabilizerRigidity.Needle
@[expose] public section
open InterlaceDesert Classical
namespace StabilizerRigidity
set_option maxHeartbeats 1800000
variable {D : Ids} (G : Graph) (s : Vec)
theorem small (a : Valid G D) (p : Alone G s D) (k : nul G s = 4)
    (h : HasZero G s D) (d : D.length ≤ 7) :
    4 * face G s D (hit 0) ≤ 2^D.length := by
  have b := capacity G s a h
  rw [k] at b
  have e : 4 ≤ D.length := by
    apply Classical.byContradiction; intro g
    have u := Nat.pow_le_pow_right (n:=2) (j:=3) (by decide) (show D.length ≤ 3 by omega)
    omega
  have ne : D ≠ [] := by intro l; simp [l] at e
  have f := mass G s a ne
  have v : face G s D alpha = 2*(threes G s D).length - 4 := by
    have t : face G s D (hit 4) = 1 := by
      unfold face; rw [single (ndC a.nd) (subC a.nd).zero,z',k]; rfl
      intro x hx xn
      have := p x ((memC a.nd).mp hx) xn
      unfold hit; split <;> omega
    have u : face G s D (hit 3) = (threes G s D).length := by
      have eq := tconst (threes G s D) 1
      rw [threes,tf,Int.mul_one] at eq
      simpa [face,hit,threes] using eq
    rw [← u,← Int.mul_one 4,← t]
    unfold face
    rw [← tscale,← tscale,← tsub]
    apply te
    intro x hx
    by_cases g : x=z
    · subst x; rw [z',k]; rfl
    have w := p x ((memC a.nd).mp hx) g
    generalize nul G (s ⊕ᵥ x) = j at *
    match j with
    | 0 | 1 | 2 | 3 => decide
    | j+4 => omega
  rw [v] at f
  obtain ⟨nd,sub⟩ := spokes G s a p k
  have l := nd.length_le_of_subset sub
  rw [List.length_map] at l
  have casesD : D.length=4 ∨ D.length=5 ∨ D.length=6 ∨ D.length=7 := by omega
  by_cases o : ∃ x ∈ ker G s, ∀ i ∈ D, phi G s x i = true
  · obtain ⟨x,hx,t⟩ := o
    have := nonnegW G s a k hx t
    rcases casesD with b|b|b|b <;> rw [b] at f l ⊢ <;> omega
  have no : ∀ x ∈ ker G s, ¬∀ i ∈ D, phi G s x i = true := fun x hx t => o ⟨_,hx,t⟩
  have u := poolFour G s a h k (fun _ => no)
  have w := inPool G s a h
  have r := signed G s a ne
  have extra := mustGrow G s a p k
  have t : D.length=7 → D.length < (threes G s D).length := fun z => extra z no
  rcases casesD with j|j|j|j <;> rw [j] at f l u t ⊢ <;> omega

def blank (D : Ids) (x : Vec) := D.filter fun i => !(phi G s x i)
theorem blanks (a : Valid G D) (p : Alone G s D) (k : nul G s = 4) :
    ∃ x ∈ ker G s, x ≠ z ∧ 7*D.length ≤ 15*(blank G s D x).length := by
  have v (x : Vec) : ((blank G s D x).length : Int) =
      total D (fun i => if !(phi G s x i) then 1 else 0) := by
    have t := tconst (blank G s D x) 1
    rw [blank,tf,Int.mul_one] at t; exact t.symm
  have w (i : Nat) (hi : i ∈ D) :
      total (ker G s) (fun x => if !(phi G s x i) then 1 else 0) = 8 := by
    have t := half (sk G s) (f:=fun x => phi G s x i)
      (fun x y => by rw [plin]; rfl) ((separated G s a p).live i hi)
    rw [ksize,k] at t
    rw [← tf _ _ (fun _ => 1),tconst]; omega
  have m : total (ker G s) (fun x => ((blank G s D x).length : Int)) = D.length*8 := by
    rw [te (fun x _ => v x),swapS _ D (fun x i => if !(phi G s x i) then 1 else 0),te w,tconst]
  have c := sk G s
  rw [tp (List.perm_cons_erase c.zero),tc,show blank G s D z = D by simp [blank,z]] at m
  apply Classical.byContradiction
  intro g
  have u := tle (l:=(ker G s).erase z) (f:=fun x => 15*((blank G s D x).length:Int))
    (g:=fun _ => 7*D.length-1) (by
      intro x hx
      have ne : x ≠ z := by rintro rfl; exact c.nd.not_mem_erase hx
      have : ¬ 7*D.length ≤ 15*(blank G s D x).length := fun b => g ⟨_,List.erase_subset hx,ne,b⟩
      omega)
  rw [tscale,tconst,List.length_erase_of_mem c.zero,ksize,k] at u
  omega
theorem vanish (a : Valid G D) (h : ¬HasZero G s D) : face G s D (hit 0) = 0 := by
  unfold face
  rw [te (f:=fun x => hit 0 (nul G (s ⊕ᵥ x))) (g:=fun _ => 0) (fun x hx => ite_eq_right
    (show nul G (s ⊕ᵥ x) ≠ 0 from fun e => h ⟨_,(memC a.nd).mp hx,e⟩)),tconst,Int.mul_zero]
theorem savings (G : Graph) (s : Vec) (D : Ids) (a : Valid G D) (k : 4 ≤ nul G s)
    (F : Ids) (nd : F.Nodup) (sub : F ⊆ D) (h : ¬HasZero G s F) :
    128*face G s D (hit 0) ≤ 41*(2^D.length - 2^F.length) := by
  by_cases e : D ⊆ F
  · rw [vanish G s a (by rintro ⟨x,hx,u⟩; exact h ⟨_,hx.mono e,u⟩),
        (neqperm a.nd nd (fun _ => ⟨fun b => e b,fun b => sub b⟩)).length_eq]; omega
  obtain ⟨i,hi,t⟩ : ∃ i ∈ D, i ∉ F := by
    apply Classical.byContradiction; intro g
    exact e (fun i u => Classical.byContradiction (fun w => g ⟨_,u,w⟩))
  have q := cutV G a i
  have l := savings G s _ q k F nd (fun j hj =>
    (List.mem_erase_of_ne (by rintro rfl; contradiction : j ≠ i)).mpr (sub hj)) h
  have w := step G s (a.sub hi)
  have r := desert G (unitV i ⊕ᵥ s) _ q (by omega)
  rw [splitF G s a hi,cutPow hi]; omega
termination_by D.length
decreasing_by have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega
theorem centered (a : Valid G D) (p : Alone G s D) (k : nul G s = 4) :
    32768 * face G s D (hit 0) ≤ 10455*2^D.length := by
  have t := boundSep G s a (separated G s a p)
  rw [k] at t
  obtain ⟨x,hx,ne,q⟩ := blanks G s a p k
  have h : ¬HasZero G s (blank G s D x) := by
    intro h
    apply ne
    apply detect G s ⟨ndf a.nd _,fun _ g => a.sub (List.mem_filter.mp g).1⟩ h ((mk G s x).mp hx).1
    · exact fun i hi _ => ((mk G s x).mp hx).2 i hi
    exact fun i hi => ⟨((mk G s x).mp hx).2 i (a.sub (List.mem_filter.mp hi).1),
      by simpa using (List.mem_filter.mp hi).2⟩
  have w := savings G s D a (by omega) (blank G s D x) (ndf a.nd _) (fun _ b => (List.mem_filter.mp b).1) h
  have b := Nat.pow_le_pow_right (n:=2) (i:=D.length) (j:=(blank G s D x).length+8) (by decide) (by omega)
  rw [Nat.pow_add] at b
  rw [int2,int2] at w
  rw [int2]; omega
theorem bound4 (G : Graph) (s : Vec) (D : Ids) (a : Valid G D) (k : 4 ≤ nul G s) :
    32768*face G s D (hit 0) ≤ 10455*2^D.length ∧
    (D.length ≤ 7 → 4*face G s D (hit 0) ≤ 2^D.length) := by
  by_cases h : HasZero G s D
  case neg =>
    rw [vanish G s a h]
    have := Int.pow_nonneg (m:=D.length) (by decide : (0:Int) ≤ 2)
    constructor <;> intros <;> omega
  by_cases g : ∃ x, Supported D x ∧ x ≠ z ∧ 4 ≤ nul G (s ⊕ᵥ x)
  · obtain ⟨x,hx,ne,b⟩ := g
    obtain ⟨i,hi,t⟩ := cutVec hx ne
    have q := cutV G a i
    have l := bound4 G s _ q k
    have r := bound4 G (s ⊕ᵥ x) _ q b
    rw [← flipCancel s x i,shiftF G _ q t] at r
    rw [splitF G s a hi,cutPow hi]
    have w := List.length_erase_of_mem hi
    constructor <;> intros <;> omega
  have p : Alone G s D := by
    intro x hx ne
    have : ¬ 4 ≤ nul G (s ⊕ᵥ x) := fun t => g ⟨_,hx,ne,t⟩
    omega
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil (l:=D) (by
    rintro rfl
    obtain ⟨x,hx,e⟩ := h
    have b : x = z := funext fun j => hx _ (by simp)
    rw [b,z'] at e; omega)
  have b := step G s (a.sub hi)
  have q : ¬ 4 ≤ nul G (unitV i ⊕ᵥ s) := by
    rw [comm]; exact fun e => g ⟨_,su hi,by intro r; have := congrFun r i; simp [unitV,z] at this,e⟩
  exact ⟨centered G s a p (by omega),small G s a p (by omega) h⟩
termination_by D.length
decreasing_by all_goals have := List.length_pos_of_mem hi; rw [List.length_erase_of_mem hi]; omega
end StabilizerRigidity
