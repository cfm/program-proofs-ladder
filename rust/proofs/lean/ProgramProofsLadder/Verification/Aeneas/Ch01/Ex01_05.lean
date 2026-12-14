import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc

namespace program_proofs_ladder

@[step]
theorem ch01.ex01_05.triple_spec
    (x : Std.U32)
    (h1 : x.val ≤ U32.max / 3)
    (h2 : x.val % 10 = 0) :
    ch01.ex01_05.triple x
    ⦃ res => res.val = 3 * x.val ⦄ := by
  unfold ch01.ex01_05.triple
  step*

end program_proofs_ladder
