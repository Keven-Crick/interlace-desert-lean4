module
public import GraphStateRigidity.Solution
@[expose] public section
/-! A seven-vertex circle graph attaining the 5/16 ceiling of `GraphStateRigidity.circle_separation`.
The circle structure is witnessed by an explicit double-occurrence word (seven chords on fourteen points:
(0,3) (1,5) (2,9) (4,11) (6,10) (7,12) (8,13)), using the definitions `Tour`, `Interlaces` and `Circle`
of the GraphStateRigidity package unchanged. -/
namespace CircleSharp
open InterlaceDesert GraphStateRigidity
set_option maxHeartbeats 4000000
set_option maxRecDepth 8000
def chordA (x : Vec) : Vec
  | 0 => x 1 ^^ x 2
  | 1 => x 0 ^^ x 2 ^^ x 3
  | 2 => x 0 ^^ x 1 ^^ x 3 ^^ x 4 ^^ x 5 ^^ x 6
  | 3 => x 1 ^^ x 2 ^^ x 5 ^^ x 6
  | 4 => x 2 ^^ x 5 ^^ x 6
  | 5 => x 2 ^^ x 3 ^^ x 4 ^^ x 6
  | 6 => x 2 ^^ x 3 ^^ x 4 ^^ x 5
  | _ => false
def g : Graph where
  V := [0,1,2,3,4,5,6]
  nd := by decide
  A := chordA
  linear := by
    intro x y; funext i
    match i with
    | 0 | 1 | 2 | 3 | 4 | 5 | 6 | _+7 => simp [chordA,plus,Bool.xor_left_comm,Bool.xor_comm]
  alt := by
    intro x _
    simp only [dot,chordA]
    generalize x 0 = a, x 1 = b, x 2 = c, x 3 = d, x 4 = e, x 5 = f, x 6 = h
    revert a b c d e f h
    decide +kernel
def word : List Endpt :=
  [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false),
   (5,false),(6,false),(2,true),(4,true),(3,true),(5,true),(6,true)]
theorem tour : Tour g word := by
  refine ⟨by decide,fun i b => ?_⟩
  have hw : ∀ e ∈ word, e.1 < 7 := by decide
  by_cases h : i < 7
  · have : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 := by omega
    rcases this with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> cases b <;> decide
  · constructor
    · intro m; exact absurd (hw _ m) h
    · intro m; simp [g] at m; omega
theorem p0f : prior word (0,false) = [] := by decide
theorem p0t : prior word (0,true) = [(0,false),(1,false),(2,false)] := by decide
theorem p1f : prior word (1,false) = [(0,false)] := by decide
theorem p1t : prior word (1,true) = [(0,false),(1,false),(2,false),(0,true),(3,false)] := by decide
theorem p2f : prior word (2,false) = [(0,false),(1,false)] := by decide
theorem p2t : prior word (2,true) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false),(5,false),(6,false)] := by decide
theorem p3f : prior word (3,false) = [(0,false),(1,false),(2,false),(0,true)] := by decide
theorem p3t : prior word (3,true) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false),(5,false),(6,false),(2,true),(4,true)] := by decide
theorem p4f : prior word (4,false) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true)] := by decide
theorem p4t : prior word (4,true) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false),(5,false),(6,false),(2,true)] := by decide
theorem p5f : prior word (5,false) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false)] := by decide
theorem p5t : prior word (5,true) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false),(5,false),(6,false),(2,true),(4,true),(3,true)] := by decide
theorem p6f : prior word (6,false) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false),(5,false)] := by decide
theorem p6t : prior word (6,true) = [(0,false),(1,false),(2,false),(0,true),(3,false),(1,true),(4,false),(5,false),(6,false),(2,true),(4,true),(3,true),(5,true)] := by decide
theorem interlaces : Interlaces g word := by
  intro x _ i hi
  simp only [g,List.mem_cons,List.not_mem_nil,or_false] at hi
  rcases hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
  · simp only [g,chordA,p0f,p0t,p1f,p1t,p2f,p2t,p3f,p3t,p4f,p4t,p5f,p5t,p6f,p6t,sweep,List.foldr,Bool.xor_false]
    generalize x 0 = a, x 1 = b, x 2 = c, x 3 = d, x 4 = e, x 5 = f, x 6 = h
    revert a b c d e f h
    decide
theorem circle : Circle g := ⟨word,tour,interlaces⟩
def s3 : Vec := mask [0,3,4]
theorem high3 : High g 3 := by
  refine ⟨s3,?_,?_⟩
  · intro i hi
    have h : i ≠ 0 ∧ i ≠ 3 ∧ i ≠ 4 := by simp [g] at hi; omega
    simp only [s3,mask,plus,unitV,z]
    rw [beq_false_of_ne (Ne.symm h.1),beq_false_of_ne (Ne.symm h.2.1),beq_false_of_ne (Ne.symm h.2.2)]
    rfl
  · decide +kernel
theorem count : c g 0 = 40 := by decide +kernel
/-- The 5/16 ceiling `circle_separation` is attained at order seven by a circle graph. -/
theorem circle_sharp_seven : ∃ G : Graph, n G = 7 ∧ Circle G ∧ High G 3 ∧ 16 * c G 0 = 5 * 2^n G :=
  ⟨g,rfl,circle,high3,by rw [count]; decide⟩
end CircleSharp
