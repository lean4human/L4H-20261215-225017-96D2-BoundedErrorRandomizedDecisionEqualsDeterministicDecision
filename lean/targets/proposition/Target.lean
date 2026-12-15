import Mathlib.Computability.TuringMachine.Tape
import Mathlib.Data.List.OfFn
import Mathlib.Data.Set.Basic
import Mathlib.SetTheory.Cardinal.Finite

/-
The deterministic machine and marked-pair encoding are adapted from the
Lean4Human frozen P versus NP target (DACD), whose machine follows Stephen
Cook's Clay problem description.
https://github.com/lean4human/L4H-20261212-163838-DACD-PolynomialTimeDecisionEqualsVerification/blob/8f3302f093ea876f4b70b9218a816e3d0231733b/lean/targets/proposition/Target.lean

The class equality follows the working hypothesis in Impagliazzo and
Wigderson (STOC 1997 author version, Section 1, PDF p. 2).
https://www.math.ias.edu/~avi/PUBLICATIONS/MYPAPERS/IW97/proc.pdf
The Formal Conjectures authors' declaration is the upstream statement reference.
https://github.com/google-deepmind/formal-conjectures/blob/9bc65daced6ad17f08f3fada894af359ce75c38b/FormalConjectures/Wikipedia/ComplexityClasses.lean
-/

/-- One deterministic tape step. Accepting and rejecting configurations stay fixed. -/
def cookStep {symbolCount stateCount : ℕ} (accept reject : Fin stateCount)
    (transition : Fin stateCount → Option (Fin symbolCount) →
      Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
    (config : Fin stateCount × Turing.Tape (Option (Fin symbolCount))) :
    Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
  if config.1 = accept ∨ config.1 = reject then
    config
  else
    let (nextState, symbol, direction) := transition config.1 config.2.head
    (nextState, Turing.Tape.move direction (Turing.Tape.write symbol config.2))

/-- Cook's deterministic polynomial-time deciders with a single two-way tape. -/
def cookHasPolynomialTimeDecider {α : Type} (L : Set (List α)) : Prop :=
  ∃ (symbolCount stateCount : ℕ) (encode : α → Fin symbolCount)
    (start accept reject : Fin stateCount),
    Function.Injective encode ∧ start ≠ accept ∧ start ≠ reject ∧ accept ≠ reject ∧
      ∃ (transition : Fin stateCount → Option (Fin symbolCount) →
          Fin stateCount × Option (Fin symbolCount) × Turing.Dir)
        (k : ℕ),
        ∀ input : List α,
          let initial : Fin stateCount × Turing.Tape (Option (Fin symbolCount)) :=
            (start, Turing.Tape.mk₁ (input.map fun symbol => some (encode symbol)))
          let final :=
            Nat.rec
              (motive := fun _ => Fin stateCount × Turing.Tape (Option (Fin symbolCount)))
              initial (fun _ config => cookStep accept reject transition config)
              (input.length ^ k + k)
          (final.1 = accept ∨ final.1 = reject) ∧ (final.1 = accept ↔ input ∈ L)

/-- Encode binary input and random-tape pairs, separated by a distinct symbol. -/
def cookCheckingLanguage (R : Set (List Bool × List Bool)) :
    Set (List (Option Bool)) :=
  {s | ∃ input randomTape : List Bool,
    s = input.map some ++ [none] ++ randomTape.map some ∧ (input, randomTape) ∈ R}

/-- Deterministic polynomial-time languages over a binary input alphabet. -/
def cookP : Set (Set (List Bool)) :=
  {L | cookHasPolynomialTimeDecider L}

/-- Binary languages decided with at most one-third error on each input.
For a tape of length m, its 2^m possible words are equally likely. -/
def iwBPP : Set (Set (List Bool)) :=
  {L | ∃ (R : Set (List Bool × List Bool)) (d : ℕ),
    cookHasPolynomialTimeDecider (cookCheckingLanguage R) ∧
      ∀ input : List Bool,
        let m := input.length ^ d + d
        let accepting := Nat.card {tape : Fin m → Bool // (input, List.ofFn tape) ∈ R}
        let rejecting := Nat.card {tape : Fin m → Bool // (input, List.ofFn tape) ∉ R}
        (input ∈ L → 2 * 2 ^ m ≤ 3 * accepting) ∧
          (input ∉ L → 2 * 2 ^ m ≤ 3 * rejecting)}

/-- The unconditional equality of deterministic and bounded-error polynomial time. -/
def wishpool_target_prop : Prop :=
  cookP = iwBPP
