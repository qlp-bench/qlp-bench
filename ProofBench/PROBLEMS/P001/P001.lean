import ProofBench.Mathlib_Problems.Quantum.Hadamard

open Qubit

/-- Correctness of the Deutsch–Jozsa algorithm (Deutsch and Jozsa 1992). Apply `H^{⊗n}`, the
phase oracle of `f` and `H^{⊗n}` to `|0…0⟩`. If `f` is constant, the amplitude of `0…0` has
absolute value one, so `0…0` is measured with certainty; if `f` is balanced, that is, `true` on
exactly half of the inputs, the amplitude is zero. -/
theorem P001 {n : ℕ} (f : BitString n → Bool) :
    ((∀ x y, f x = f y) →
        ‖(hadamard n * phaseOracle f * hadamard n).mulVec (ket (zeros n)) (zeros n)‖ = 1) ∧
      (2 * (Finset.univ.filter fun x => f x = true).card = 2 ^ n →
        (hadamard n * phaseOracle f * hadamard n).mulVec (ket (zeros n)) (zeros n) = 0) := by
  sorry
