import Hax
import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc
open Std.Do

namespace program_proofs_ladder

theorem ch01.ex01_03.triple.spec.proof (x : Std.U32) :
    ch01.ex01_03.triple.spec x := by
  unfold ch01.ex01_03.triple.spec
  hax_mvcgen [ch01.ex01_03.triple]
  <;> grind

-- Make triple.spec visible to hax_mvcgen as a Hoare triple.
@[spec]
theorem ch01.ex01_03.triple.hoare (x : Std.U32)
    (h : (ch01.ex01_03.triple.pre x).holds) :
    ⦃ ⌜ True ⌝ ⦄
    ch01.ex01_03.triple x
    ⦃ ⇓ r => ⌜ (ch01.ex01_03.triple.post x r).holds ⌝ ⦄ :=
  ch01.ex01_03.triple.spec.proof x h

theorem ch01.ex01_03.caller.spec.proof :
    ch01.ex01_03.caller.spec := by
  unfold ch01.ex01_03.caller.spec
  hax_mvcgen [ch01.ex01_03.caller]
  <;> grind [U32.rMax]

end program_proofs_ladder
