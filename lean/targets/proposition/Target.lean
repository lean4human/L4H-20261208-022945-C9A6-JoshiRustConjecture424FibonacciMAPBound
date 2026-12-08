import Mathlib.NumberTheory.Real.GoldenRatio
import Mathlib.Order.ConditionallyCompleteLattice.Basic

/-- Proposition 4.1, with `true` representing 0 and `false` representing 1.
The boundary `2 - τ = τ⁻²` is never reached at a positive rotation index. -/
noncomputable def joshiRustFibonacciLetter (i : ℕ) : Bool :=
  decide (2 - Real.goldenRatio < Int.fract (((i + 1 : ℕ) : ℝ) * Real.goldenRatio))

/-- The maximum positive length at difference `d`, over both letters and all starts. -/
noncomputable def joshiRustMAPMaximum (d : ℕ) : ℕ :=
  sSup {n : ℕ | ∃ i : ℕ, ∃ symbol : Bool,
    0 < n ∧ ∀ k < n, joshiRustFibonacciLetter (i + k * d) = symbol}

/-- Joshi and Rust, Conjecture 4.24. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    ((joshiRustMAPMaximum d - 1 : ℕ) : ℝ) / (d : ℝ) <
      Real.sqrt 5 / Real.goldenRatio
