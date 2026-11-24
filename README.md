# QLP-Bench: quantum problems in Lean 4

[LP-Bench](https://lp-bench.github.io) ·
**QLP-Bench** (this repository) ·
[Evaluation harness](https://github.com/lp-bench/QEDRank)

QLP-Bench is the quantum counterpart of
[LP-Bench](https://github.com/lp-bench/lp-bench): a benchmark of problems stated
in Lean 4 with Mathlib, planned around quantum error correction. Each problem is
a single theorem whose proof is `sorry`; a solution replaces it with a proof
that Lean accepts.

**The benchmark currently contains no problems.** This repository holds the
structure, toolchain and conventions of LP-Bench, so that problems can be added
one at a time and evaluated with the same harness.

## Getting started

You need Lean 4 through [elan](https://lean-lang.org/install/). Then:

```bash
git clone https://github.com/lp-bench/qlp-bench
cd qlp-bench
lake exe cache get    # download compiled Mathlib (a few minutes)
lake build            # builds the (still empty) library
```

Versions: Lean 4.34.1 and Mathlib v4.34.1, as in LP-Bench. The project also
requires Peter Nelson's [Matroid](https://github.com/apnelson1/Matroid) library,
so that the evaluation harness can build one image for both benchmarks; drop it
from `lakefile.toml` if it is not wanted.

## Layout

The layout is that of LP-Bench, which the evaluation harness expects:

```
ProofBench/PROBLEMS/Pxxx/Pxxx.lean            the problem: one theorem, proof replaced by sorry
ProofBench/PROBLEMS/Pxxx/Pxxx_DISPROVE.lean   its negation (open problems only)
ProofBench/Mathlib_Problems/                  definitions needed to state the problems
                                              but missing from Mathlib
ProofBench/DATABASE/Database.json             one entry per problem (empty for now)
```

## Adding a problem

1. Create `ProofBench/PROBLEMS/Pxxx/Pxxx.lean` with one theorem named `Pxxx`
   whose proof is `sorry`. It may import only Mathlib and
   `ProofBench.Mathlib_Problems.*`.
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

The [evaluation harness](https://github.com/lp-bench/QEDRank) implements
exactly these checks.
