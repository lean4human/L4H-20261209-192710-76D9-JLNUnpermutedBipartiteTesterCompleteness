import Mathlib

open scoped BigOperators ComplexOrder TensorProduct
open Matrix

/-- The Schatten 1-norm of a complex matrix. -/
noncomputable def WernerTesterCompleteness.traceNorm {d : ℕ}
    (A : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  open MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- A complex tester is a trace-norm to Euclidean contraction attaining equality
    on a nonzero input. -/
def WernerTesterCompleteness.IsTester {d n : ℕ}
    (e : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] EuclideanSpace ℂ (Fin n)) : Prop :=
  (∀ x, ‖e x‖ ≤ WernerTesterCompleteness.traceNorm x) ∧
    ∃ x, x ≠ 0 ∧ ‖e x‖ = WernerTesterCompleteness.traceNorm x

/-- The pure tensor in the projective tensor product of two Euclidean spaces. -/
noncomputable def WernerTesterCompleteness.tensorPair {n₁ n₂ : ℕ}
    (a : EuclideanSpace ℂ (Fin n₁)) (b : EuclideanSpace ℂ (Fin n₂)) :
    ⨂[ℂ] s : Bool, EuclideanSpace ℂ (Fin (cond s n₂ n₁)) :=
  PiTensorProduct.tprod ℂ (Bool.rec a b)

/-- Apply the local testers to the matrix-unit expansion, without permuting indices. -/
noncomputable def WernerTesterCompleteness.testerImage {d₁ d₂ n₁ n₂ : ℕ}
    (e₁ : Matrix (Fin d₁) (Fin d₁) ℂ →ₗ[ℂ] EuclideanSpace ℂ (Fin n₁))
    (e₂ : Matrix (Fin d₂) (Fin d₂) ℂ →ₗ[ℂ] EuclideanSpace ℂ (Fin n₂))
    (ρ : Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ) :
    ⨂[ℂ] s : Bool, EuclideanSpace ℂ (Fin (cond s n₂ n₁)) :=
  ∑ i, ∑ j, ∑ k, ∑ l,
    ρ (i, j) (k, l) • WernerTesterCompleteness.tensorPair
      (e₁ (Matrix.single i k 1)) (e₂ (Matrix.single j l 1))

/-- Separability is membership in the real convex hull of product density matrices. -/
def WernerTesterCompleteness.Separable {d₁ d₂ : ℕ}
    (ρ : Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ) : Prop :=
  ρ ∈ convexHull ℝ {σ | ∃ (ρ₁ : Matrix (Fin d₁) (Fin d₁) ℂ)
    (ρ₂ : Matrix (Fin d₂) (Fin d₂) ℂ),
    ρ₁.PosSemidef ∧ ρ₁.trace = 1 ∧ ρ₂.PosSemidef ∧ ρ₂.trace = 1 ∧
    σ = Matrix.kroneckerMap (· * ·) ρ₁ ρ₂}

/-- The unpermuted bipartite completeness question in Section 13. -/
def wishpool_target_prop : Prop :=
  ∀ (d₁ d₂ : ℕ) (ρ : Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ),
    ρ.PosSemidef → ρ.trace = 1 → ¬ WernerTesterCompleteness.Separable ρ →
    ∃ (n₁ n₂ : ℕ)
      (e₁ : Matrix (Fin d₁) (Fin d₁) ℂ →ₗ[ℂ] EuclideanSpace ℂ (Fin n₁))
      (e₂ : Matrix (Fin d₂) (Fin d₂) ℂ →ₗ[ℂ] EuclideanSpace ℂ (Fin n₂)),
      WernerTesterCompleteness.IsTester e₁ ∧ WernerTesterCompleteness.IsTester e₂ ∧
        1 < ‖WernerTesterCompleteness.testerImage e₁ e₂ ρ‖
