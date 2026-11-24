import ProofBench.PROBLEMS.P005.P005

open Stabilizer

/-- **Disprove version of P005**: there is no `[[14, 3, 5]]` stabilizer code. -/
theorem P005_disprove : ¬ ∃ S : Submodule (ZMod 2) (PauliVec 14), IsStabilizerCode 14 3 5 S := by
  sorry
