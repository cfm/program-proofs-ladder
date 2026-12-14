import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc

namespace program_proofs_ladder

@[step]
theorem ch01.ex01_06.min_spec
    (x y : Std.U32) :
    ch01.ex01_06.min x y
    ⦃ res => res.val ≤ x.val ∧ res.val ≤ y.val ⦄ := by
  unfold ch01.ex01_06.min
  step*

end program_proofs_ladder
