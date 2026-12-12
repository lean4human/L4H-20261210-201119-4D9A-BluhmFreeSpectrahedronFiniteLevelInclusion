import Mathlib

open scoped BigOperators ComplexOrder

abbrev BluhmSquareMatrix (n : ℕ) (𝕜 : Type) := Matrix (Fin n) (Fin n) 𝕜

/-- The first level of the monic pencil, written in real scalar coordinates. -/
noncomputable def bluhmScalarLevel {g d : ℕ}
    (A : Fin g → BluhmSquareMatrix d ℝ) : Set (Fin g → ℝ) :=
  {x | ((1 : BluhmSquareMatrix d ℝ) - ∑ i : Fin g, x i • A i).PosSemidef}

/-- Definition 2.4 with a real defining pencil and complex Hermitian test matrices. -/
noncomputable def bluhmMatrixLevel {g d : ℕ}
    (A : Fin g → BluhmSquareMatrix d ℝ) (n : ℕ) :
    Set (Fin g → BluhmSquareMatrix n ℂ) :=
  {X | (∀ i, (X i).IsHermitian) ∧
    ((1 : Matrix (Fin d × Fin n) (Fin d × Fin n) ℂ) -
      ∑ i : Fin g, Matrix.of (fun (p q : Fin d × Fin n) =>
        (A i p.1 q.1 : ℂ) * X i p.2 q.2)).PosSemidef}

/-- One operator-norm bound for all coordinates at all positive matrix sizes. -/
def bluhmMatrixBounded {g d : ℕ} (A : Fin g → BluhmSquareMatrix d ℝ) : Prop :=
  ∃ R : ℝ, 0 ≤ R ∧
    ∀ (n : ℕ), 0 < n → ∀ X ∈ bluhmMatrixLevel A n, ∀ i : Fin g,
      ((R : ℂ) • (1 : BluhmSquareMatrix n ℂ) - X i).PosSemidef ∧
      ((R : ℂ) • (1 : BluhmSquareMatrix n ℂ) + X i).PosSemidef

/-- The product V*V for a row V from a matrix convex combination of scalar points. -/
noncomputable def bluhmRowGram {n : ℕ} (v : Fin n → ℂ) : BluhmSquareMatrix n ℂ :=
  fun p q => star (v p) * v q

/-- Definition 2.1 applied to a set at level one, followed by scalar dilation. -/
noncomputable def bluhmScaledMinimalLevel {g : ℕ}
    (C : Set (Fin g → ℝ)) (γ : ℝ) (n : ℕ) :
    Set (Fin g → BluhmSquareMatrix n ℂ) :=
  {X | ∃ (m : ℕ) (x : Fin m → Fin g → ℝ) (v : Fin m → Fin n → ℂ),
    0 < m ∧ (∀ k, x k ∈ C) ∧
    (∑ k : Fin m, bluhmRowGram (v k)) = 1 ∧
    ∀ i : Fin g,
      X i = (γ : ℂ) • (∑ k : Fin m, (x k i : ℂ) • bluhmRowGram (v k))}

/-- Bluhm, Evert, Klep, Magron and Nechita, Question 3.15, first question. -/
def wishpool_target_prop : Prop :=
  ∀ (g d : ℕ), 0 < g → 0 < d →
    ∀ (A : Fin g → BluhmSquareMatrix d ℝ),
      (∀ i, (A i).transpose = A i) →
      bluhmMatrixBounded A →
      ∀ γ : ℝ, 0 ≤ γ →
        bluhmMatrixLevel A (2 ^ (g - 1)) ⊆
          bluhmScaledMinimalLevel (bluhmScalarLevel A) γ (2 ^ (g - 1)) →
        ∀ n : ℕ, 0 < n →
          bluhmMatrixLevel A n ⊆ bluhmScaledMinimalLevel (bluhmScalarLevel A) γ n
