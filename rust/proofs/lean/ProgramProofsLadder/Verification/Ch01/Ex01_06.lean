import Hax
import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc
open Std.Do

namespace program_proofs_ladder

theorem ch01.ex01_06.min.spec.proof (x y : Std.U32) :
    ch01.ex01_06.min.spec x y := by
  unfold ch01.ex01_06.min.spec
  hax_mvcgen [ch01.ex01_06.min, post]
  <;> grind

end program_proofs_ladder
