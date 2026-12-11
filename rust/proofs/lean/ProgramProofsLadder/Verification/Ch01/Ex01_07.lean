import Hax
import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc
open Std.Do

namespace program_proofs_ladder

theorem ch01.ex01_07.max_sum.spec.proof (x y : Std.U32) :
    ch01.ex01_07.max_sum.spec x y := by
  unfold ch01.ex01_07.max_sum.spec
  hax_mvcgen [ch01.ex01_07.max_sum,
    core.cmp.max,
    core.U32.Insts.CoreCmpOrd,
    core.mkUOrd,
    ]
  <;> simp_all only [core.num.U32.MAX, U32.rMax]
  <;> first | scalar_tac | grind

end program_proofs_ladder
