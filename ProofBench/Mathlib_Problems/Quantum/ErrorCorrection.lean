import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.ConjTranspose

namespace QEC

variable {ι : Type*} [Fintype ι]

/-- An orthogonal projection, `P† = P = P²`. A quantum code is given by the projection onto its
code space: a vector `ψ` is a code vector if `P ψ = ψ`. -/
def IsProjection (P : Matrix ι ι ℂ) : Prop :=
  P.conjTranspose = P ∧ P * P = P

/-- A recovery operation in Kraus form: finitely many operators `R_r` with `Σ_r R_r† R_r = 1`,
that is, the trace-preserving quantum operation `ρ ↦ Σ_r R_r ρ R_r†`. -/
def IsRecovery [DecidableEq ι] {m : ℕ} (R : Fin m → Matrix ι ι ℂ) : Prop :=
  ∑ r, (R r).conjTranspose * R r = 1

/-- The density matrix `|ψ⟩⟨ψ|` of a vector `ψ`, which need not be normalised. -/
def ketbra (ψ : ι → ℂ) : Matrix ι ι ℂ :=
  Matrix.vecMulVec ψ (star ψ)

/-- The recovery `R` corrects the error operators `E` on the code with projection `P`: for every
error `E_a` and every code vector `ψ`, the recovery maps the damaged state `E_a |ψ⟩⟨ψ| E_a†` to a
multiple of `|ψ⟩⟨ψ|`. -/
def Corrects {m : ℕ} {α : Type*} (R : Fin m → Matrix ι ι ℂ) (E : α → Matrix ι ι ℂ)
    (P : Matrix ι ι ℂ) : Prop :=
  ∀ (a : α) (ψ : ι → ℂ), P.mulVec ψ = ψ →
    ∃ c : ℂ, ∑ r, R r * (E a * ketbra ψ * (E a).conjTranspose) * (R r).conjTranspose =
      c • ketbra ψ

end QEC
