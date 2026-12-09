import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Permanent


/-- Rivin's cycle-geodesic matrix from equation (2) at an interior parameter. -/
noncomputable def RivinCycleGeodesic.gamma (n : ℕ) (t : ℝ) : Matrix (Fin n) (Fin n) ℂ := fun j l =>
  (Complex.exp ((2 * Real.pi * t : ℝ) * Complex.I) - 1) /
    ((n : ℂ) * (Complex.exp (((2 * Real.pi * ((l : ℝ) - (j : ℝ) + t)) / n : ℝ) *
      Complex.I) - 1))

/-- The signed leading term on positive odd dimensions. -/
noncomputable def RivinCycleGeodesic.midpointScale (n : ℕ) : ℂ :=
  (-1 : ℂ) ^ ((n - 1) / 2) * 2 * (Real.exp (-(n : ℝ)) : ℂ)

/-- Open Problem 2 and the even-dimensional assertion of Observation 5. -/
noncomputable def wishpool_target_prop : Prop :=
  (∃ C : ℝ, 0 ≤ C ∧ ∀ n : ℕ, 1 ≤ n → Odd n →
    ‖(RivinCycleGeodesic.gamma n (1 / 2)).permanent /
        RivinCycleGeodesic.midpointScale n - 1 - (1 / (3 * (n : ℂ)))‖ ≤
      C / (n : ℝ) ^ 2) ∧
  (∀ n : ℕ, 1 ≤ n → Even n → (RivinCycleGeodesic.gamma n (1 / 2)).permanent = 0)
