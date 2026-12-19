module
public import InterlaceDesert.Deficit
@[expose] public section
namespace InterlaceDesert
set_option maxHeartbeats 1000000
variable (G : Graph)
theorem whole : Valid G G.V := ⟨G.nd,fun _ h => h⟩
theorem full (w : Nat → Int) : face G z G.V w = spectrum G w := by simp [face,spectrum]
theorem nonempty (h : 1 ≤ n G) : G.V ≠ [] := by unfold n at h; intro e; simp [e] at h
theorem radical : (slice G z G.V false).Perm (rad G) := by
  apply neqperm (subR G z G.V).nd (ndf (ndC G.nd) _)
  intro x
  rw [ms]
  simp +contextual [relation,memC G.nd,err,phi,z]
theorem rsize : (rad G).length = 2^r G := by
  have e := powSub (subR G z G.V)
  rw [(radical G).length_eq] at e; exact e
theorem qzero : q G 1 = c G 0 := by
  unfold q c spectrum
  apply te
  intro x _
  cases nul G x with
  | zero => rfl
  | succ k => simp [Int.pow_succ,hit]
theorem tripleJ (k : Nat) : 3 * J k = 2^k - (-1)^k := by
  have t := modW k
  rw [powW,pm] at t
  change 3 * ((2^k - signN k)/3) = 2^k - signN k
  rw [pm]; split at t <;> split <;> omega
theorem exactEval (hn : 1 ≤ n G) :
    spectrum G weight = (-1)^n G * (-2)^r G := by
  have p := signed G z (whole G) (nonempty G hn)
  rw [full,(radical G).length_eq,rsize,Int.natCast_pow,Int.cast_ofNat_Int] at p
  have t := mass G z (whole G) (nonempty G hn)
  rw [full G weight] at t
  have j := tripleJ (n G)
  have v := modW (r G)
  change spectrum G weight = signN (n G) * weight (r G)
  change 3 * J (n G) = 2^n G - signN (n G) at j
  rw [powW,pm] at v
  rw [powW,pm,pm]
  rw [pm] at j
  unfold n at *
  split <;> split <;> split at j <;> split at v <;> omega
theorem master (hn : 1 ≤ n G) :
    c G 0 = B (n G) (r G) - spectrum G alpha ∧
    3 * B (n G) (r G) = 2^n G - (-1)^n G * (-2)^r G := by
  have e := mass G z (whole G) (nonempty G hn)
  rw [full,full,full,exactEval G hn] at e
  unfold c B n at *
  omega
theorem nulBound (s : Vec) : nul G s ≤ n G := by
  have h : (ker G s).length ≤ (cube G.V).length := List.length_filter_le _ _
  rw [ksize,lenC] at h
  exact Nat.le_of_not_gt (fun t => Nat.not_le_of_lt (Nat.pow_lt_pow_right (by decide) t) h)
theorem coeff (w : Nat → Int) :
    spectrum G w = total (List.range (n G + 1)) (fun i => w i * c G i) := by
  unfold c spectrum
  simp only [← tscale]
  rw [swapS]
  apply te
  intro s _
  rw [single List.nodup_range (List.mem_range.mpr (Nat.lt_succ_of_le (nulBound G s)))]
  · simp [hit]
  intro i _ hi; simp [hit,Ne.symm hi]
theorem alphaEven (k : Nat) : alpha k % 2 = 0 := by
  cases k with
  | zero => rfl
  | succ k =>
    have h := term (k+1)
    rw [powW,pm,Int.pow_succ] at h
    simp only [hit,Nat.succ_ne_zero,↓reduceIte] at h
    split at h <;> simp [Int.neg_mul] at h <;> omega
theorem alphaSumEven : spectrum G alpha % 2 = 0 := by
  unfold spectrum
  generalize cube G.V = L
  induction L with
  | nil => rfl
  | cons x l ih => rw [tc]; have := alphaEven (nul G x); omega
theorem par (hn : 1 ≤ n G) : c G 0 % 2 = J (n G) % 2 ↔ r G = 0 := by
  obtain ⟨e,t⟩ := master G hn
  have v := alphaSumEven G
  have j := tripleJ (n G)
  cases h : r G with
  | zero =>
    rw [h,Int.pow_zero,Int.mul_one] at t
    rw [h] at e
    omega
  | succ k =>
    rw [h,Int.pow_succ,← Int.mul_assoc] at t
    rw [h] at e
    have p := pm (n G)
    unfold signN at p
    split at p <;> omega
theorem highC (k : Nat) : 0 < c G k ↔ ∃ x, Supported G.V x ∧ nul G x = k := by
  constructor
  · intro h
    apply Classical.byContradiction; intro e
    unfold c spectrum at h
    rw [te (f:=fun x => hit k (nul G x)) (g:=fun _ => 0)
      (fun x hx => ite_eq_right (fun r => e ⟨_,(memC G.nd).mp hx,r⟩)),tconst] at h
    omega
  rintro ⟨x,hx,e⟩
  have t := oneTerm (ndC G.nd) ((memC G.nd).mpr hx) (fun y => hit k (nul G y))
    (by intros; unfold hit; split <;> omega)
  rw [e] at t
  exact Int.lt_of_lt_of_le (by decide : (0:Int) < 1) (by simpa [c,spectrum,hit] using t)
theorem noHigh (h : ¬High G 3) : spectrum G alpha = 0 := by
  unfold spectrum
  rw [te (g:=fun _ => 0) ?_,tconst,Int.mul_zero]
  intro x hx
  exact ite_eq_left (Nat.lt_of_not_ge (fun e => h ⟨_,(memC G.nd).mp hx,e⟩))
theorem globalLow (h : High G 3) : 2^n G ≤ 64 * spectrum G alpha := by
  obtain ⟨x,hx,e⟩ := h
  have w := lower G z _ (whole G) (zeroN G) ⟨x,hx,by rw [zz]; exact e⟩
  rw [full] at w
  exact w
theorem globalUpper (h : High G 3) : 128 * c G 0 ≤ 41 * 2^n G := by
  obtain ⟨x,hx,e⟩ := h
  have u := desert G x _ (whole G) e
  have r := shiftF G z (whole G) hx (hit 0)
  rw [zz,full] at r; rw [r] at u
  exact u
theorem cap3 (h : High G 3) (m : ¬High G 4) : 2^(n G - 7) ≤ c G 3 := by
  obtain ⟨x,hx,e⟩ := h
  have k : nul G x = 3 := Nat.le_antisymm (Nat.le_of_not_gt (fun b => m ⟨x,hx,b⟩)) e
  have u := multFace G x _ (whole G) (by
    intro y hy; rw [k]; exact Nat.le_of_not_gt (fun t => m ⟨_,hx.add hy,t⟩))
  have r := shiftF G z (whole G) hx (hit 3)
  rw [zz,full] at r
  rw [k,r,show G.V.length+1-2^3 = n G - 7 by unfold n; omega] at u
  exact u
end InterlaceDesert
