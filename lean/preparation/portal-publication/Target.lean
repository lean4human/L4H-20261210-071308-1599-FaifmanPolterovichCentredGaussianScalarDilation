import Mathlib

open MeasureTheory ProbabilityTheory Set
open scoped Pointwise

private noncomputable def centredDilationGaussian (n : ℕ) : Measure (Fin n → ℝ) :=
  Measure.pi (fun _ : Fin n => gaussianReal 0 1)

private def centredDilationConvexBody {n : ℕ} (K : Set (Fin n → ℝ)) : Prop :=
  Convex ℝ K ∧ IsCompact K ∧ (interior K).Nonempty

private def centredDilationBarycenterZero {n : ℕ} (K : Set (Fin n → ℝ)) : Prop :=
  ∀ i : Fin n, ∫ z in K, z i = 0

/-- Faifman–Polterovich Question 5.3 for scalar dilations. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (K : Set (Fin n → ℝ)),
    centredDilationConvexBody K → centredDilationBarycenterZero K →
      ConcaveOn ℝ Set.univ
        (fun t : ℝ => Real.log ((centredDilationGaussian n) (Real.exp t • K)).toReal)
