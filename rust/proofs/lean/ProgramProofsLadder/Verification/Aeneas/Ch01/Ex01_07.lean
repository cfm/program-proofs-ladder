import ProgramProofsLadder.Extraction
open CoreModels Aeneas
open Aeneas.Std hiding namespace core alloc

namespace program_proofs_ladder

@[step]
theorem ch01.ex01_07.max_sum_spec
    (x y : Std.U32)
    (h : x.val + y.val ≤ U32.max)
    :
    ch01.ex01_07.max_sum x y
    ⦃ res => res.s.val = x.val + y.val ∧
    (x.val ≥ y.val → res.m.val = x.val) ∧
    (x.val < y.val → res.m.val = y.val) ⦄ := by
  unfold ch01.ex01_07.max_sum core.cmp.max core.U32.Insts.CoreCmpOrd core.mkUOrd
  step*
  split <;> simp_all <;> grind

end program_proofs_ladder
