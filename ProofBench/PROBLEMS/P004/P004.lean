import ProofBench.Mathlib_Problems.Quantum.Stabilizer

open Stabilizer

/-- The quantum Singleton bound for stabilizer codes (Knill and Laflamme 1997): a stabilizer code
that encodes `k ≥ 1` logical qubits into `n` physical qubits with distance at least `d` satisfies
`n - k ≥ 2(d - 1)`. -/
theorem P004 {n k d : ℕ} (hk : 1 ≤ k) (S : Submodule (ZMod 2) (PauliVec n))
    (hS : IsStabilizerCode n k d S) : 2 * (d - 1) ≤ n - k := by
  sorry
