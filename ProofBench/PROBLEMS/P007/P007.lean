import ProofBench.Mathlib_Problems.Quantum.DecoderComparison

open QEC.RepetitionComparison

/-- For the three-bit repetition code under independent bit-flip noise with probability
`0 < p < 1/2`, majority voting has a strictly smaller logical failure probability than
trusting only the first physical bit. Both probabilities are sums over the same eight patterns. -/
theorem P007 (p : ℝ) (hp : 0 < p) (hp_half : p < 1 / 2) :
    logicalFailureProbability .majorityVote p < logicalFailureProbability .firstBit p := by
  sorry
