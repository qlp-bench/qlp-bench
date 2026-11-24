import ProofBench.Mathlib_Problems.Quantum.Hadamard

open Qubit

/-- Correctness of the Bernstein–Vazirani algorithm (Bernstein and Vazirani 1997). For a hidden
bit string `s`, applying `H^{⊗n}`, the phase oracle of `x ↦ s·x mod 2` and `H^{⊗n}` to `|0…0⟩`
gives exactly `|s⟩`, so one query reveals `s`. -/
theorem P002 {n : ℕ} (s : BitString n) :
    (hadamard n * phaseOracle (fun x => decide (dot s x % 2 = 1)) * hadamard n).mulVec
      (ket (zeros n)) = ket s := by
  sorry
