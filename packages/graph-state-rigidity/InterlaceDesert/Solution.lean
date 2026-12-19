module
public import InterlaceDesert.Master
public import InterlaceDesert.Family
public import InterlaceDesert.Stairs
public section
namespace InterlaceDesert
set_option maxHeartbeats 1500000

theorem nullity_counts (G : Graph) (s : Vec) :
    (ker G s).length = 2^nul G s ∧ (rad G).length = 2^r G ∧ q G 1 = c G 0 :=
  ⟨ksize G s,rsize G,qzero G⟩

theorem signed_evaluation (G : Graph) (hn : 1 ≤ n G) :
    q G (-1) = (-1)^n G * (-2)^r G ∧
    q G (-1) = total (List.range (n G + 1)) (fun k => (-2)^k * c G k) :=
  ⟨exactEval G hn,coeff G weight⟩

theorem parity_balance (G : Graph) (hn : 1 ≤ n G) :
    spectrum G (fun k => if k%2=0 then 1 else 0) = 2^(n G-1) ∧
    spectrum G (fun k => if k%2=1 then 1 else 0) = 2^(n G-1) := by
  let f := fun k : Nat => if k%2=0 then (1:Int) else 0
  let g := fun k : Nat => if k%2=1 then (1:Int) else 0
  have t := balanced G z (whole G) (nonempty G hn)
  rw [full] at t
  have u (x : Vec) : signN (nul G x) = f (nul G x) - g (nul G x) := by
    rw [pm]; unfold f g; split <;> split <;> omega
  have w (x : Vec) : f (nul G x) + g (nul G x) = 1 := by
    unfold f g; split <;> split <;> omega
  have v := te (l:=cube G.V) (fun x _ => w x)
  rw [tadd,tconst,lenC,Int.natCast_pow,Int.cast_ofNat_Int] at v
  have e : (2:Int)^G.V.length = 2^(n G-1)*2 := by
    rw [← Int.pow_succ,show (n G - 1).succ = n G by omega]; rfl
  rw [e] at v
  unfold spectrum at t
  rw [te (fun x _ => u x),tsub] at t
  change spectrum G f = _ ∧ spectrum G g = _
  unfold spectrum; omega

theorem master_identity (G : Graph) (hn : 1 ≤ n G) :
    c G 0 = B (n G) (r G) -
      total (List.range (n G+1)) (fun k => alpha k * c G k) := by
  rw [← coeff]; exact (master G hn).1

theorem parity_nullity (G : Graph) (hn : 1 ≤ n G) :
    q G 1 % 2 = J (n G) % 2 ↔ r G = 0 := by
  rw [qzero]; exact par G hn

theorem kernel_functionals (G : Graph) (s : Vec) (p : Peak G s) :
    (∀ i ∈ G.V, ∃ x ∈ ker G s, phi G s x i = true) ∧
    (∀ E : Ids, E.Nodup → E ⊆ G.V → E.length % 2 = 0 →
      (∀ i ∈ E, ∀ j ∈ E, Same G s i j) → nul G (mask E ⊕ᵥ s) = nul G s) :=
  ⟨fun _ hi => peakLive G s p hi,fun E d h => evenSwitch G s E p ⟨d,h⟩⟩

theorem even_count (C : Ids) (d : C.Nodup) (ne : C ≠ []) :
    ((cube C).filter (fun x => !(dot C x x))).length = 2^(C.length-1) := by
  obtain ⟨i,hi⟩ := List.exists_mem_of_ne_nil C ne
  have t := half (subC d) (f:=fun x => dot C x x) (diagAdd C)
    ⟨unitV i,(memC d).mpr (su hi),by rw [du d hi]; simp [unitV]⟩
  have h := List.length_pos_of_mem hi
  rw [lenC,show 2^C.length = 2^(C.length-1)*2 by rw [← Nat.pow_succ,show (C.length-1).succ = C.length by omega]] at t
  omega

theorem kernel_mult (G : Graph) (s : Vec) (p : Peak G s) (k : 1 ≤ nul G s) :
    2^(n G+1-2^nul G s) ≤ c G (nul G s) ∧
    2^((n G-1)/(2^nul G s-1)) ≤ c G (nul G s) := by
  have u := multFace G s _ (whole G) (fun x hx => p.2 _ (p.1.add hx))
  have t := shiftF G z (whole G) p.1 (hit (nul G s))
  rw [zz,full] at t
  rw [t] at u
  refine ⟨u,Int.le_trans ?_ u⟩
  have e := Nat.pow_le_pow_right (n:=2) (by decide) k
  have b : (n G-1)/(2^nul G s-1) ≤ n G+1-2^nul G s := by
    apply (Nat.div_le_iff_le_mul (by omega)).mpr
    have g := Nat.mul_le_mul_left (n G+1-2^nul G s) (show 1 ≤ 2^nul G s-1 by omega)
    omega
  rw [int2,int2]
  exact Int.ofNat_le.mpr (Nat.pow_le_pow_right (by decide) b)

theorem true_twin_double (G : Graph) (u v : Nat) (hu : u ∈ G.V) (hv : v ∉ G.V) :
    ∃ H : Graph, H.V = v::G.V ∧ H.A = twinMap G u v ∧
    (∀ s, nul H s = nul G (foldV u v s)) ∧
    (∀ k, c H k = 2 * c G k) ∧ (∀ x, q H x = 2 * q G x) :=
  ⟨twin G hu hv,rfl,rfl,tnul G hu hv,fun k => double G hu hv (hit k),fun x => double G hu hv (fun k => (x-1)^k)⟩

theorem seven_vertex (G : Graph) (v : G.V = [0,1,2,3,4,5,6]) (a : G.A = sevenA) :
    q G 1 = 41 ∧ c G 3 = 1 ∧ ¬High G 4 := by
  have e : G = g7 := by cases G; simp only at v a; subst_vars; rfl
  rw [e,qzero]; exact base

theorem sharp_41_128 (d : Nat) (h : 7 ≤ d) :
    ∃ G : Graph, n G = d ∧ q G 1 = 41*2^(d-7) ∧ c G 3 = 2^(d-7) ∧ ¬High G 4 := by
  obtain ⟨G,l,_,a,b,t⟩ := fam (d-7)
  exact ⟨G,by omega,by rw [qzero,a],b,t⟩

theorem exact_multiplicity (G : Graph) (h : 0 < c G 3) (t : ¬High G 4) :
    2^(n G-7) ≤ c G 3 := by
  obtain ⟨x,hx,e⟩ := (highC G 3).mp h
  exact cap3 G ⟨x,hx,Nat.le_of_eq e.symm⟩ t

theorem four_triples (G : Graph) (hn : 9 ≤ n G) (h : 0 < c G 3) (t : ¬High G 4) :
    4 ≤ c G 3 := by
  have u := exact_multiplicity G h t
  rw [int2] at u
  have b := Nat.pow_le_pow_right (n:=2) (i:=2) (j:=n G-7) (by decide) (by omega)
  omega

theorem exponential_deficit (G : Graph) (hn : 1 ≤ n G) (h : High G 3) :
    2^n G ≤ 64 * delta G := by
  unfold delta; rw [(master G hn).1]; have := globalLow G h; omega

theorem second_hole_unconditional (G : Graph) (hn : 9 ≤ n G) (h : High G 4) :
    8 ≤ delta G := by
  obtain ⟨x,hx,e⟩ := h
  have u := exponential_deficit G (by omega) ⟨x,hx,by omega⟩
  have w := Nat.pow_le_pow_right (n:=2) (by decide) hn
  rw [int2] at u; omega

theorem three_holes (G : Graph) (hn : 9 ≤ n G) :
    q G 1 ≠ J (n G)-2 ∧ q G 1 ≠ J (n G)-4 ∧ q G 1 ≠ J (n G)-6 := by
  have e := parity_nullity G (by omega)
  rw [qzero] at e ⊢
  have b : r G = 0 → c G 0 = J (n G) ∨ c G 0 ≤ J (n G)-8 := by
    intro h
    have t := (master G (by omega)).1
    rw [h,B,Int.pow_zero,Int.mul_one] at t
    change c G 0 = J (n G) - spectrum G alpha at t
    by_cases g : High G 3
    · have u := globalLow G g
      rw [int2] at u
      have w := Nat.pow_le_pow_right (n:=2) (by decide) hn
      omega
    rw [noHigh G g] at t; omega
  omega

theorem spectral_desert_41_128 (G : Graph) (h : 0 < c G 3) :
    128 * q G 1 ≤ 41 * 2^n G := by
  obtain ⟨x,hx,e⟩ := (highC G 3).mp h
  rw [qzero]
  exact globalUpper G ⟨x,hx,Nat.le_of_eq e.symm⟩

theorem desert_candidates (G : Graph) (hn : 7 ≤ n G)
    (l : 41 * 2^n G < 128 * q G 1) (u : 3 * q G 1 < 2^n G) :
    ¬High G 3 ∧ q G 1 = B (n G) (r G) ∧ r G % 2 = n G % 2 ∧ r G + 6 ≤ n G := by
  rw [qzero] at l u ⊢
  have no : ¬High G 3 := fun e => Int.not_le_of_gt l (globalUpper G e)
  obtain ⟨a,b⟩ := master G (by omega)
  rw [noHigh G no,Int.sub_zero] at a
  refine ⟨no,a,?_⟩
  change 3 * B (n G) (r G) = 2^n G - signN (n G) * weight (r G) at b
  rw [powW,pm,pm] at b
  have p := Int.pow_pos (m:=r G) (by decide : (0:Int) < 2)
  have e : r G % 2 = n G % 2 ∧ 128 * (2:Int)^r G < 5 * 2^n G := by
    split at b <;> split at b <;> omega
  refine ⟨e.1,?_⟩
  apply Nat.le_of_not_gt
  intro t
  have m := Nat.pow_le_pow_right (n:=2) (i:=n G) (j:=r G + 4) (by decide) (by omega)
  rw [Nat.pow_add] at m
  rw [int2,int2] at e
  omega

theorem desert_attainment (d t : Nat) (a : t%2 = d%2) (b : t+6 ≤ d) :
    ∃ G : Graph, n G = d ∧ r G = t ∧ q G 1 = B d t ∧
      41 * 2^d < 128 * q G 1 ∧ 3 * q G 1 < 2^d :=
  realize d t a b
end InterlaceDesert
