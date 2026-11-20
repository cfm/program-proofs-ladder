import Hax
import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc
open Std.Do

namespace program_proofs_ladder

theorem ch01.ex01_05.triple.spec.proof (x : Std.U32) :
    ch01.ex01_05.triple.spec x := by
  unfold ch01.ex01_05.triple.spec
  hax_mvcgen [ch01.ex01_05.triple]
  <;> grind

end program_proofs_ladder
