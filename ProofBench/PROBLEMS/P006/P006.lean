import ProofBench.Mathlib_Problems.Quantum.ErrorCorrection

open QEC

/-- The quantum error-correction conditions (Knill and Laflamme 1997; Bennett, DiVincenzo, Smolin
and Wootters 1996). Let `P` be the projection onto a quantum code and `E` a family of error
operators. There is a recovery operation that corrects every error of `E` on the code if and
only if `P E_a† E_b P = c_ab P` for some scalars `c_ab`. -/
theorem P006 {ι α : Type*} [Fintype ι] [DecidableEq ι] (P : Matrix ι ι ℂ)
    (hP : IsProjection P)
    (E : α → Matrix ι ι ℂ) :
    (∃ (m : ℕ) (R : Fin m → Matrix ι ι ℂ), IsRecovery R ∧ Corrects R E P) ↔
      ∃ c : α → α → ℂ, ∀ a b, P * (E a).conjTranspose * E b * P = c a b • P := by
  sorry
