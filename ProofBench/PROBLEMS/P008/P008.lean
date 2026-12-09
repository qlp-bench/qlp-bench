import ProofBench.Mathlib_Problems.Quantum.BitFlipCode

open QEC QEC.BitFlipCode

/-- The three-qubit bit-flip code (Nielsen and Chuang 2000, Section 10.1.1). Encode a logical
qubit state as `a|000⟩ + b|111⟩`, let every qubit flip independently with probability `p`, then
measure the syndrome and correct. For every normalised logical state, the infidelity of the
result with the encoded state is at most `3p² - 2p³`. -/
theorem P008 (p : ℝ) (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (ψ : Fin 2 → ℂ) (hψ : star ψ ⬝ᵥ ψ = 1) :
    1 - fidelity (encode ψ) (recovery (bitFlipNoise p (ketbra (encode ψ)))) ≤
      3 * p ^ 2 - 2 * p ^ 3 := by
  sorry
