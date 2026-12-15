module

public import SkewHilbert

/-!
# Solution for the paper
Proofs of the advertised statements, with the independent interface restated below.
Definitions adapted from Left to Solve and the accompanying development. See NOTICE.
-/

@[expose] public section
noncomputable section

namespace SkewHilbertClaim
open Filter
open scoped Topology

/-- Zero diagonal, with row minus column in the denominator off the diagonal. -/
def matrix (n : ℕ) : Matrix (Fin n) (Fin n) ℂ :=
  fun j k => if j = k then 0 else 1 / ((j.val : ℂ) - (k.val : ℂ))

/-- Euclidean operator norm on the complex coordinate space. -/
def opNorm (n : ℕ) : ℝ :=
  ‖Matrix.toEuclideanCLM (𝕜 := ℂ) (n := Fin n) (matrix n)‖

/-- Theorem 1.1. The sharp constant in the scaled norm deficit, with natural logarithm. -/
theorem norm_limit :
    Tendsto (fun n : ℕ => (n : ℝ) * (Real.pi - opNorm n) / Real.log n)
      atTop (𝓝 (2 / Real.pi)) := by
  exact HilbertEdge.leading_constant

/-- Theorem 1.1, spectral formulation. The positive imaginary endpoint is attained
and no spectral value has greater imaginary part, including when n is one. -/
theorem spectral_edge (n : ℕ) (hn : 0 < n) :
    (opNorm n : ℂ) * Complex.I ∈ spectrum ℂ (matrix n) ∧
      ∀ w ∈ spectrum ℂ (matrix n), w.im ≤ opNorm n := by
  exact HilbertEdge.top_eigenvalue hn

/-- Theorem 1.1 for the largest imaginary part of the eigenvalues in each positive size. -/
theorem eigenvalue_limit (μ : ℕ → ℝ)
    (h : ∀ n : ℕ, 0 < n → IsGreatest (Complex.im '' spectrum ℂ (matrix n)) (μ n)) :
    Tendsto (fun n : ℕ => (n : ℝ) * (Real.pi - μ n) / Real.log n)
      atTop (𝓝 (2 / Real.pi)) := by
  exact HilbertEdge.eigenvalue_limit μ h

end SkewHilbertClaim
end
