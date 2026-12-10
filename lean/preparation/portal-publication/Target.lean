import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Logic.Function.Iterate
import Mathlib.NumberTheory.Real.Irrational

/-- The Beatty map applies a floor after multiplication. -/
noncomputable def khaniValizadehZareiBeatty (α : ℝ) (k : ℕ) : ℕ :=
  ⌊α * (k : ℝ)⌋₊

/-- Membership in the range of the iterate on positive inputs. -/
def khaniValizadehZareiBeattyRange (α : ℝ) (n x : ℕ) : Prop :=
  ∃ k : ℕ, 1 ≤ k ∧ (khaniValizadehZareiBeatty α)^[n] k = x

/-- The strict fractional-part conditions from the main theorem. -/
def khaniValizadehZareiBeattyTest (α : ℝ) (n x : ℕ) : Prop :=
  (1 - 1 / α < Int.fract ((x : ℝ) / α) ∧ Int.fract ((x : ℝ) / α) < 1) ∧
    ∀ i : ℕ, 2 ≤ i → i ≤ n →
      1 - 2 / α < Int.fract ((x : ℝ) / α ^ i) -
        Int.fract ((x : ℝ) / α ^ (i - 1)) / α ∧
      Int.fract ((x : ℝ) / α ^ i) -
        Int.fract ((x : ℝ) / α ^ (i - 1)) / α < 1 - 1 / α

/-- Question 1 for all irrational moduli in the lower interval. -/
def wishpool_target_prop : Prop :=
  ∀ α : ℝ, Irrational α → 1 < α → α < (3 + Real.sqrt 5) / 2 →
    ∀ n : ℕ, 1 ≤ n → ∀ x : ℕ, 1 ≤ x →
      (khaniValizadehZareiBeattyRange α n x ↔ khaniValizadehZareiBeattyTest α n x)
