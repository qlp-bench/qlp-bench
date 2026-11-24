import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Matrix.Diagonal
import Mathlib.Data.Matrix.Mul
import Mathlib.Analysis.Real.Sqrt

namespace Qubit

/-- The computational basis states of `n` qubits: the bit strings of length `n`. -/
abbrev BitString (n : ℕ) := Fin n → Bool

/-- The all-zero bit string `0…0`. -/
def zeros (n : ℕ) : BitString n := fun _ => false

/-- The number of positions in which both bit strings are `1`; its parity is the inner product
of `x` and `y` over `𝔽₂`. -/
def dot {n : ℕ} (x y : BitString n) : ℕ := (Finset.univ.filter fun i => x i && y i).card

/-- The basis state `|x⟩`. -/
def ket {n : ℕ} (x : BitString n) : BitString n → ℂ := fun y => if y = x then 1 else 0

/-- The Hadamard transform `H^{⊗n}` on `n` qubits: its entry at `(x, y)` is
`(-1)^{x·y} / √2^n`. -/
noncomputable def hadamard (n : ℕ) : Matrix (BitString n) (BitString n) ℂ :=
  fun x y => (-1) ^ dot x y / (Real.sqrt 2 : ℂ) ^ n

/-- The phase oracle of a Boolean function `f`: it maps `|x⟩` to `(-1)^{f(x)} |x⟩`. -/
def phaseOracle {n : ℕ} (f : BitString n → Bool) : Matrix (BitString n) (BitString n) ℂ :=
  Matrix.diagonal fun x => if f x then -1 else 1

end Qubit
