import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators

/-! Definitions for comparing two decoders of the three-bit repetition code. -/

namespace QEC.RepetitionComparison

/-- The three-bit strings, used as the eight independent bit-flip error patterns. -/
abbrev ErrorPattern := Fin 8

/-- Whether bit `bit` flips in `pattern`; bit `i` is given by `2^i` in the pattern. -/
def flipped (pattern : ErrorPattern) (bit : Fin 3) : Bool :=
  (pattern.val / 2 ^ bit.val) % 2 == 1

/-- The number of flipped bits in an error pattern. -/
def flipCount (pattern : ErrorPattern) : ℕ :=
  (if flipped pattern 0 then 1 else 0) +
    (if flipped pattern 1 then 1 else 0) +
    (if flipped pattern 2 then 1 else 0)

/-- Two simple decoders for a classical bit stored in the three-bit repetition code. -/
inductive Decoder where
  | firstBit : Decoder   -- recover by trusting only the first physical bit
  | majorityVote : Decoder -- recover by majority vote over all three bits
  deriving DecidableEq

/-- Whether a decoder returns the wrong logical bit under an error pattern. -/
def decoderFails (decoder : Decoder) (pattern : ErrorPattern) : Prop :=
  match decoder with
  | .firstBit => flipped pattern 0 = true
  | .majorityVote => 2 ≤ flipCount pattern

instance (decoder : Decoder) (pattern : ErrorPattern) :
    Decidable (decoderFails decoder pattern) := by
  cases decoder <;> simp only [decoderFails] <;> infer_instance

/-- Probability of an error pattern when each bit flips independently with probability `p`. -/
def independentFlipProbability (p : ℝ) (pattern : ErrorPattern) : ℝ :=
  (if flipped pattern 0 then p else 1 - p) *
    (if flipped pattern 1 then p else 1 - p) *
    (if flipped pattern 2 then p else 1 - p)

/-- Exact logical failure probability of a decoder under independent bit-flip noise. -/
def logicalFailureProbability (decoder : Decoder) (p : ℝ) : ℝ :=
  ∑ pattern : ErrorPattern,
    if decoderFails decoder pattern then independentFlipProbability p pattern else 0

end QEC.RepetitionComparison
