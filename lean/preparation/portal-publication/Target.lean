import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.MetricSpace.Bounded

/-- The feasible set `{f : ‖P f‖ ≤ ε, ‖y − Λ f‖ ≤ η}`. -/
def FoucartLiaoQ2.feasible {n m : ℕ} (P : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] EuclideanSpace ℝ (Fin n))
    (Λ : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] EuclideanSpace ℝ (Fin m))
    (y : EuclideanSpace ℝ (Fin m)) (ε η : ℝ) : Set (EuclideanSpace ℝ (Fin n)) :=
  {f | ‖P f‖ ≤ ε ∧ ‖y - Λ f‖ ≤ η}

/-- `c` is a Chebyshev center of `C`: its worst-case distance is no larger than any other point's. -/
def FoucartLiaoQ2.IsChebyshevCenter {E : Type*} [NormedAddCommGroup E] (C : Set E) (c : E) : Prop :=
  ∀ c' : E, ∀ M : ℝ, (∀ f ∈ C, ‖f - c'‖ ≤ M) → ∀ f ∈ C, ‖f - c‖ ≤ M

/-- `c` minimizes `(1 − τ)‖P f‖² + τ‖y − Λ f‖²`. -/
def FoucartLiaoQ2.IsRegularizer {n m : ℕ} (P : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] EuclideanSpace ℝ (Fin n))
    (Λ : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] EuclideanSpace ℝ (Fin m))
    (y : EuclideanSpace ℝ (Fin m)) (τ : ℝ) (c : EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ f, (1 - τ) * ‖P c‖ ^ 2 + τ * ‖y - Λ c‖ ^ 2 ≤
    (1 - τ) * ‖P f‖ ^ 2 + τ * ‖y - Λ f‖ ^ 2

/-- The affirmative assertion in Foucart–Liao, Section 5, Question 2. -/
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ) (P : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] EuclideanSpace ℝ (Fin n))
    (Λ : EuclideanSpace ℝ (Fin n) →ₗ[ℝ] EuclideanSpace ℝ (Fin m))
    (y : EuclideanSpace ℝ (Fin m)) (ε η : ℝ), 0 < ε → 0 < η →
    (FoucartLiaoQ2.feasible P Λ y ε η).Nonempty → Bornology.IsBounded (FoucartLiaoQ2.feasible P Λ y ε η) →
    ∀ c, FoucartLiaoQ2.IsChebyshevCenter (FoucartLiaoQ2.feasible P Λ y ε η) c →
      ∃ τ ∈ Set.Ioo (0 : ℝ) 1, FoucartLiaoQ2.IsRegularizer P Λ y τ c
