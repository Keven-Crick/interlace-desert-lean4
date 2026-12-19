module
public import StabilizerRigidity.Lift
@[expose] public section
open InterlaceDesert
namespace StabilizerRigidity
theorem sharpL (m : Nat) (h : 6 ≤ m) :
    ∃ M : Loop, M.V.length = m ∧ LHigh M 2 ∧ lc0 M = 41 * 2^(m-6) := by
  obtain ⟨G,l,_,a,b,_⟩ := fam (m-6)
  obtain ⟨M,v,e⟩ := someLoop G (by omega)
  obtain ⟨s,hs,t⟩ := (highC G 3).mp (by rw [b]; exact Int.pow_pos (by decide))
  rw [orderL e] at l; rw [countE e] at a
  exact ⟨M,by omega,(height e 2).mpr ⟨_,hs,by omega⟩,a⟩
theorem classL (m : Nat) (h : 6 ≤ m) (y : Int) :
    (band m y ∧ ∃ M : Loop, M.V.length = m ∧ lc0 M = y) ↔
    ∃ t, t%2=(m+1)%2 ∧ t+6 ≤ m+1 ∧ y = B (m+1) t := by
  constructor
  · rintro ⟨⟨l,u⟩,M,e,rfl⟩
    obtain ⟨G,v,a⟩ := sourceL M
    have p := desert_candidates G (by rw [orderL a,e]; omega)
    rw [orderL a,e,qzero,countE a,Int.pow_succ] at p
    obtain ⟨_,j,k,b⟩ := p (by omega) (by omega)
    exact ⟨_,k,b,j⟩
  rintro ⟨t,k,b,rfl⟩
  obtain ⟨G,e,_,j,l,u⟩ := desert_attainment (m+1) t k b
  obtain ⟨M,v,a⟩ := someLoop G (by omega)
  rw [j,Int.pow_succ] at l u
  rw [orderL a] at e
  rw [qzero,countE a] at j
  exact ⟨⟨by omega,by omega⟩,M,by omega,j⟩
end StabilizerRigidity
