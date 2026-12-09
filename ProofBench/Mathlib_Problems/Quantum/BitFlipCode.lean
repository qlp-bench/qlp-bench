import ProofBench.Mathlib_Problems.Quantum.ErrorCorrection
import Mathlib.Data.Fintype.Pi

/-! Definitions for the three-qubit bit-flip code under independent bit-flip noise, with syndrome
measurement and correction. -/

namespace QEC.BitFlipCode

/-- The computational basis states of three qubits: `x i` is the value of qubit `i`. -/
abbrev Basis := Fin 3 → Bool

/-- The basis state `x` with the qubits in `e` flipped. -/
def flipBits (e x : Basis) : Basis := fun i => xor (x i) (e i)

/-- The Pauli operator `X^e`, which applies `X` to every qubit `i` with `e i = true`. -/
def pauliX (e : Basis) : Matrix Basis Basis ℂ :=
  Matrix.of fun x y => if x = flipBits e y then 1 else 0

/-- The probability of the error pattern `e` when each qubit flips independently with
probability `p`. -/
def patternProbability (p : ℝ) (e : Basis) : ℝ :=
  ∏ i, if e i then p else 1 - p

/-- Independent bit-flip noise on each of the three qubits: `ρ ↦ Σ_e Pr(e) X^e ρ X^e`. -/
def bitFlipNoise (p : ℝ) (ρ : Matrix Basis Basis ℂ) : Matrix Basis Basis ℂ :=
  ∑ e, (patternProbability p e : ℂ) • (pauliX e * ρ * pauliX e)

/-- The syndrome of a basis state: the outcomes of measuring `Z₀Z₁` and `Z₁Z₂`, with `true` for
odd parity. -/
def syndrome (x : Basis) : Bool × Bool :=
  (xor (x 0) (x 1), xor (x 1) (x 2))

/-- The projection onto the basis states with syndrome `s`. -/
def syndromeProjection (s : Bool × Bool) : Matrix Basis Basis ℂ :=
  Matrix.diagonal fun x => if syndrome x = s then 1 else 0

/-- The decoder: for each syndrome, the single bit flip (or no flip) that explains it. -/
def correction : Bool × Bool → Basis
  | (false, false) => fun _ => false
  | (true, false) => fun i => decide (i = 0)
  | (true, true) => fun i => decide (i = 1)
  | (false, true) => fun i => decide (i = 2)

/-- The Kraus operator of the recovery for syndrome `s`: measure `s`, then apply the correction. -/
def recoveryOperator (s : Bool × Bool) : Matrix Basis Basis ℂ :=
  pauliX (correction s) * syndromeProjection s

/-- Syndrome measurement followed by correction: `ρ ↦ Σ_s R_s ρ R_s†`. -/
def recovery (ρ : Matrix Basis Basis ℂ) : Matrix Basis Basis ℂ :=
  ∑ s, recoveryOperator s * ρ * (recoveryOperator s).conjTranspose

/-- The encoding `a|0⟩ + b|1⟩ ↦ a|000⟩ + b|111⟩` of a logical qubit state `ψ = (a, b)`. -/
def encode (ψ : Fin 2 → ℂ) : Basis → ℂ := fun x =>
  if x = (fun _ => false) then ψ 0 else if x = (fun _ => true) then ψ 1 else 0

/-- The fidelity `⟨φ|ρ|φ⟩` of the state `ρ` with the pure state `φ`.

It is irreducible so that Lean does not try to evaluate it: since Mathlib v4.36 the definitions
of `<`, `+` and `*` on `ℝ` are visible in files outside the module system, and elaborating a
strict inequality such as `1 - fidelity φ ρ < p` would otherwise run out of heartbeats.
Unfold it with `rw [fidelity]`, `simp [fidelity]` or `unfold fidelity`. -/
@[irreducible] def fidelity (φ : Basis → ℂ) (ρ : Matrix Basis Basis ℂ) : ℝ :=
  (star φ ⬝ᵥ ρ.mulVec φ).re

end QEC.BitFlipCode
