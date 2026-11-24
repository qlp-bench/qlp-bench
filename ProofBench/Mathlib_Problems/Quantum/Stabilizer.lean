import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank

namespace Stabilizer

/-- An `n`-qubit Pauli operator up to phase, in symplectic form `(x | z)`: on qubit `i` it acts
as `X^{x_i} Z^{z_i}`. -/
abbrev PauliVec (n : ℕ) := (Fin n → ZMod 2) × (Fin n → ZMod 2)

/-- The symplectic form; two Pauli operators commute if and only if it vanishes. -/
def symp {n : ℕ} (u v : PauliVec n) : ZMod 2 := ∑ i, (u.1 i * v.2 i + u.2 i * v.1 i)

/-- The weight of a Pauli operator: the number of qubits on which it acts nontrivially. -/
def weight {n : ℕ} (u : PauliVec n) : ℕ := (Finset.univ.filter fun i => u.1 i ≠ 0 ∨ u.2 i ≠ 0).card

/-- `S` is the stabilizer of an `[[n, k, d]]` code, that is, of distance at least `d`: an
isotropic subspace of dimension `n - k` (the stabilizer group up to phases), such that every
Pauli operator that commutes with all of `S` but does not lie in `S` (a nontrivial logical
operator) has weight at least `d`. -/
def IsStabilizerCode (n k d : ℕ) (S : Submodule (ZMod 2) (PauliVec n)) : Prop :=
  k ≤ n ∧ Module.finrank (ZMod 2) S = n - k ∧ (∀ u ∈ S, ∀ v ∈ S, symp u v = 0) ∧
    ∀ v : PauliVec n, (∀ u ∈ S, symp u v = 0) → v ∉ S → d ≤ weight v

end Stabilizer
