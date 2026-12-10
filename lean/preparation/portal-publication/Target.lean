import Mathlib

open scoped ComplexOrder MatrixOrder

noncomputable def SWYProblem311.matrixPower {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ) (p : ℝ) : Matrix n n ℂ :=
  cfc (fun x : ℝ => x ^ p) A

noncomputable def SWYProblem311.geometricMean {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n ℂ) : Matrix n n ℂ :=
  SWYProblem311.matrixPower A (1 / 2) *
    SWYProblem311.matrixPower
      (SWYProblem311.matrixPower A (-1 / 2) * B *
        SWYProblem311.matrixPower A (-1 / 2)) (1 / 2) *
    SWYProblem311.matrixPower A (1 / 2)

noncomputable def SWYProblem311.spectralGeometricMean {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n ℂ) (t : ℝ) : Matrix n n ℂ :=
  let P := SWYProblem311.matrixPower (SWYProblem311.geometricMean A⁻¹ B) t
  P * A * P

def wishpool_target_prop : Prop :=
  ∀ (t q : ℝ), 0 < t → t < 1 → t ≠ 1 / 2 → 0 < q → q ≤ 1 →
    ∀ (m : ℕ) (A B : Matrix (Fin m) (Fin m) ℂ), A.PosDef → B.PosDef →
      SWYProblem311.spectralGeometricMean A B t ≤ 1 →
      SWYProblem311.spectralGeometricMean
        (SWYProblem311.matrixPower A q) (SWYProblem311.matrixPower B q) t ≤ 1
