module
public import StabilizerRigidity.Chart
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
set_option maxHeartbeats 1600000
theorem equivalent (F : Frame) : ∃ G : Graph, Local (graphF G) F := by
  obtain ⟨b,z⟩ := freeBasis F standard
  obtain ⟨G,f,p,v,w,_,inj,e⟩ := canonical F b z
  exact ⟨G,v,f,p,by change ((cube G.V).map f).Perm _; rwa [v],inj,fun x _ i hi a => e x i (v ▸ (show i ∈ G.V from hi)) a⟩
theorem normalize (F : Frame) {D : Ids} (d : D.Nodup) (b : Basis)
    {a : Basis} (m : a ∈ axes D b) (u : h F a = 0) :
    ∃ G : Graph, G.V = F.V ∧ ∀ w, weightT F D b w = weightT (graphF G) D standard w := by
  obtain ⟨G,f,p,v,t,g,inj,e⟩ := canonical F a u
  refine ⟨G,v,fun w => ?_⟩
  have P := reperm standard d b p inj
  unfold weightT
  rw [← tp P,tm]
  apply te
  intro x hx
  have j := t.filter (fun y => F.V.all fun i => !(E F (reindex D b p x) y i))
  have z : (fun y => F.V.all fun i => !(E F (reindex D b p x) y i)) ∘ f =
      (fun y => F.V.all fun i => !(E (graphF G) x y i)) := by
    funext y
    simp only [Function.comp_apply]
    rw [Bool.eq_iff_iff,List.all_eq_true,List.all_eq_true]
    apply forall_congr'; intro i; apply forall_congr'; intro hi
    have r : reindex D b p x i = p i (x i) := by
      by_cases l : i ∈ D
      · simp [reindex,l]
      rw [(show reindex D b p x i = b i by simp [reindex,l]),(fixed _ d).mp hx i l]
      exact ((g i).trans ((fixed _ d).mp m i l)).symm
    simp only [E,r,graphF,id_eq,e y i hi]
  rw [List.filter_map,z] at j
  have k := j.length_eq
  rw [List.length_map] at k
  apply congrArg w
  unfold h checks
  change _ = ((cube G.V).filter (fun y => G.V.all fun i => !(E (graphF G) x y i))).length.log2
  rw [v,k]
theorem nonzeroQ (F : Frame) (D : Ids) (_d : D.Nodup) (b : Basis)
    (h0 : ¬∃ a ∈ axes D b, h F a = 0) : weightT F D b (hit 0) = 0 := by
  unfold weightT
  rw [te (f:=fun x => hit 0 (h F x)) (g:=fun _ => 0)
    (fun x hx => ite_eq_right (fun e => h0 ⟨_,hx,e⟩)),tconst,Int.mul_zero]
end StabilizerRigidity
