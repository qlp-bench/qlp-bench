# QLP-Bench: quantum problems in Lean 4

[LP-Bench](https://lp-bench.github.io) ·
**QLP-Bench** (this repository) ·
[Evaluation harness](https://github.com/qlp-bench/harness)

QLP-Bench is the quantum counterpart of
[LP-Bench](https://github.com/lp-bench/lp-bench): a benchmark of problems stated
in Lean 4 with Mathlib, planned around quantum error correction. Each problem is
a single theorem whose proof is `sorry`; a solution replaces it with a proof
that Lean accepts.

The repository follows the structure and conventions of LP-Bench, so that
problems can be added one at a time and evaluated with a copy of its harness.

## Problems

| Problem | Statement | Category | Source |
|---|---|---|---|
| P001 | correctness of the Deutsch–Jozsa algorithm, for every number of qubits | calibration | QED-C application-oriented benchmarks; Deutsch and Jozsa (1992) |
| P002 | correctness of the Bernstein–Vazirani algorithm, for every number of qubits | calibration | QED-C application-oriented benchmarks; Bernstein and Vazirani (1997) |
| P003 | there is a [[5,1,3]] stabilizer code | calibration | Error Correction Zoo; Laflamme, Miquel, Paz and Zurek (1996) |
| P004 | the quantum Singleton bound for stabilizer codes | literature | Knill and Laflamme (1997) |
| P005 | is there a [[14,3,5]] stabilizer code? | open | Grassl's tables of quantum codes, codetables.de |
| P006 | the quantum error-correction conditions: a recovery operation exists if and only if P E_a† E_b P = c_ab P | literature | Knill and Laflamme (1997); Bennett, DiVincenzo, Smolin and Wootters (1996) |
| P007 | majority voting versus first-bit decoding: exact error rates under independent bit-flip noise | calibration | three-bit repetition code; Nielsen and Chuang (2000) |
| P008 | the three-qubit bit-flip code with syndrome decoding: logical infidelity at most 3p² − 2p³ under independent bit-flip noise | calibration | Nielsen and Chuang (2000), Section 10.1.1 |

P005 is the smallest open entry of Grassl's tables for qubit stabilizer codes
with at most six logical qubits: the best known code with 14 physical and 3
logical qubits has distance 4, the best known upper bound is 5. Proving either
`P005` or `P005_disprove` solves it.

The definitions live in the statement library: `Quantum/Hadamard.lean` (bit
strings, the Hadamard transform, phase oracles), `Quantum/Stabilizer.lean`
(Pauli operators in symplectic form, weight, stabilizer codes) and
`Quantum/ErrorCorrection.lean` (the projection onto a code, recovery
operations, correction of a family of errors). A stabilizer
code is an isotropic subspace of 𝔽₂²ⁿ of dimension n − k whose nontrivial
logical operators all have weight at least d; under this definition the
constructions in Grassl's tables have exactly their tabulated parameters.
In P006 a code is an arbitrary subspace of ℂᴺ, given by its orthogonal
projection P, and a recovery operation (operators R_r with Σ R_r† R_r = 1)
corrects a family of errors E_a if it maps every damaged code state
E_a|ψ⟩⟨ψ|E_a† to a multiple of |ψ⟩⟨ψ|.

P007 is a finite probabilistic calibration problem. `Quantum/DecoderComparison.lean` defines the eight
error patterns, independent bit-flip probabilities, majority-vote and first-bit decoders, and their
logical failure probabilities. The problem asks to prove that majority voting has the lower failure
probability for 0 < p < 1/2.

P008 is its quantum counterpart. `Quantum/BitFlipCode.lean` defines the three-qubit basis, the
Pauli operators X^e, independent bit-flip noise as a quantum channel, syndrome measurement followed
by correction as a recovery in Kraus form, the encoding a|0⟩ + b|1⟩ ↦ a|000⟩ + b|111⟩ and the
fidelity ⟨φ|ρ|φ⟩. The problem asks to prove that the infidelity after noise and recovery is at most
3p² − 2p³ for every logical state.

## Getting started

You need Lean 4 through [elan](https://lean-lang.org/install/). Then:

```bash
git clone https://github.com/qlp-bench/qlp-bench
cd qlp-bench
lake exe cache get    # download compiled Mathlib (a few minutes)
lake build ProofBench.PROBLEMS.P005.P005    # check that a problem file builds
```

Versions: Lean 4.36.0 and Mathlib v4.36.0.

QLP-Bench also requires [Physlib](https://github.com/leanprover-community/physlib)
(Apache 2.0), the Lean library for physics. Its QuantumInfo part covers quantum
states, channels and entropies. It is pinned to its release tag v4.36.0, which
uses the same Mathlib version. It has no download cache:
`lake build +QuantumInfo` compiles that part from source (about 6 minutes).
No problem imports it yet.

It also requires Google DeepMind's
[formal-quantum-computation](https://github.com/google-deepmind/formal-quantum-computation)
(Apache 2.0, [arXiv:2611.09822](https://arxiv.org/abs/2611.09822)): quantum programs, quantum
Hoare logic, verified Grover search and quantum Fourier transform, and resource counting.
Upstream is on Lean v4.35.0, so QLP-Bench pins our port to v4.36.0 in the fork
[utkuokur/formal-quantum-computation](https://github.com/utkuokur/formal-quantum-computation),
which shares the Mathlib and Physlib copies above. `lake build QuantumComputation` compiles it
(well under a minute once Mathlib and Physlib are built). No problem imports it yet.

## Layout

The layout is that of LP-Bench, which the evaluation harness expects:

```
ProofBench/PROBLEMS/Pxxx/Pxxx.lean            the problem: one theorem, proof replaced by sorry
ProofBench/PROBLEMS/Pxxx/Pxxx_DISPROVE.lean   its negation (open problems only)
ProofBench/Mathlib_Problems/                  definitions needed to state the problems
                                              but missing from Mathlib
ProofBench/DATABASE/Database.json             one entry per problem
```

## Adding a problem

1. Create `ProofBench/PROBLEMS/Pxxx/Pxxx.lean` with one theorem named `Pxxx`
   whose proof is `sorry`. It may import only Mathlib, Physlib (including
   QuantumInfo) and `ProofBench.Mathlib_Problems.*`.
2. For an open problem, add `Pxxx_DISPROVE.lean` with the negation as the
   theorem `Pxxx_disprove`; proving either of the two solves the problem.
3. Put definitions that Mathlib lacks into `ProofBench/Mathlib_Problems/`,
   without lemmas that would help to solve a problem.
4. Add an entry to `Database.json` with the fields `id` (three digits), `name`,
   `difficulty` (`Open`, `Research` or `Calibration`), `msc`,
   `informal_statement` (LaTeX), `informal_statement_summary` (plain text) and
   `formal_statement` (the Lean signature), and `permitted_axioms` only for a
   problem that restricts the axioms.

As in LP-Bench, each statement should be checked with a **theorem sandwich**
before it is published: a stronger statement or a set of key lemmas that
implies it, and easy corollaries that follow from it, each with a Lean proof of
the implication. The sandwiches and reference proofs belong in a private
development repository, from which `scripts/sync_from_proofbench.py` exports
the public files.

## What counts as a solution

- The theorem statement and every definition in the problem file stay unchanged.
- Imports are limited to Mathlib, the statement library
  `ProofBench.Mathlib_Problems` and your own files.
- No `sorry`, no new axioms and no `native_decide`; the proof may depend only
  on Lean's standard axioms `propext`, `Classical.choice` and `Quot.sound`.
- The proof passes [Comparator](https://github.com/leanprover/comparator), the
  Lean FRO's adversarial proof checker.

The [evaluation harness](https://github.com/qlp-bench/harness) implements
exactly these checks.
