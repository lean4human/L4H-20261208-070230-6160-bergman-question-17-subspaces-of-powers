import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-- A product of `k + 1` factors, formed without a multiplicative identity. -/
def BergmanQuestion17.positiveProduct {R : Type*} [Mul R] :
    (k : ℕ) → (Fin (k + 1) → R) → R
  | 0, factors => factors 0
  | k + 1, factors => factors 0 * BergmanQuestion17.positiveProduct k (fun i => factors i.succ)

/-- Bergman's Question 17 in *Thoughts on Eggert's Conjecture*. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type*) [Field F] [IsAlgClosed F]
    (R : Type*) [NonUnitalCommRing R] [Module F R]
    [IsScalarTower F R R] [SMulCommClass F R R] [FiniteDimensional F R],
    (∃ k : ℕ, ∀ factors : Fin (k + 1) → R,
      BergmanQuestion17.positiveProduct k factors = 0) →
    ∀ (W : Submodule F R) (n : ℕ), 0 < n →
      (∀ w ∈ W, ∃ x : R, BergmanQuestion17.positiveProduct (n - 1) (fun _ => x) = w) →
      n * Module.finrank F W ≤ Module.finrank F R
