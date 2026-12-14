import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc

namespace program_proofs_ladder

@[step]
theorem ch01.ex01_03.triple_spec
    (x : Std.U32)
    (h : x.val ≤ U32.max / 3) :
    ch01.ex01_03.triple x
    ⦃ res => res.val = 3 * x.val ⦄ := by
  unfold ch01.ex01_03.triple
  step*

theorem ch01.ex01_03.caller_spec :
    ch01.ex01_03.caller
    ⦃ _ => True ⦄ := by
  unfold ch01.ex01_03.caller
  step*

end program_proofs_ladder
