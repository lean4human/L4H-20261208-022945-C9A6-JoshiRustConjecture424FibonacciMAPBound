-- trureturing-ref: ae730907a652f2aa2eabd563a82c9a38e038b9d3
import Target
import D5.S1.Words.FibonacciMapBound

open D5.S1.Dynamics D5.S1.Words D5.S1.Words.Mechanical

private theorem joshiRustFibonacciLetter_eq (i : ℕ) :
    joshiRustFibonacciLetter i = goldenWord i := by
  have hthreshold : 1 - goldenMechanicalSlope = 2 - Real.goldenRatio := by
    rw [goldenMechanicalSlope, Real.inv_goldenRatio, ← Real.one_sub_goldenConj]
    ring
  have hne : Int.fract (((i + 1 : ℕ) : ℝ) * Real.goldenRatio) ≠
      2 - Real.goldenRatio := by
    intro heq
    rw [Int.fract] at heq
    let z : ℤ := ⌊((i + 1 : ℕ) : ℝ) * Real.goldenRatio⌋ + 2
    have hint : ((i + 2 : ℕ) : ℝ) * Real.goldenRatio = (z : ℝ) := by
      dsimp [z]
      push_cast at heq ⊢
      nlinarith
    exact (Real.goldenRatio_irrational.natCast_mul
      (by omega : i + 2 ≠ 0)).ne_int z hint
  rw [Bool.eq_iff_iff, joshiRustFibonacciLetter, decide_eq_true_eq,
    ← lowerMechanicalWord_golden, lowerMechanicalWord_eq_true_iff,
    lowerMechanicalLetter_golden, golden_mechanical_letter_eq_one_iff]
  rw [Set.mem_Ico, goldenFractionalPart, hthreshold, and_iff_left (Int.fract_lt_one _)]
  exact ⟨le_of_lt, fun h => lt_of_le_of_ne h hne.symm⟩

private theorem joshiRustMAPMaximum_eq (d : ℕ) :
    joshiRustMAPMaximum d = goldenMAPMaximum d := by
  simp only [joshiRustMAPMaximum, goldenMAPMaximum, joshiRustFibonacciLetter_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro d hd
  rw [joshiRustMAPMaximum_eq]
  exact D5.S1.Words.result d hd
