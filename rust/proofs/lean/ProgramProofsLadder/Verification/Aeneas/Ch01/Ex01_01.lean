import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc

namespace program_proofs_ladder

@[step]
theorem ch01.ex01_01.triple_spec
    (x : Std.U32)
    (h : x.val ≤ U32.max / 3) :
    ch01.ex01_01.triple x
    ⦃ _ => True ⦄ := by
  unfold ch01.ex01_01.triple
  step*

end program_proofs_ladder
