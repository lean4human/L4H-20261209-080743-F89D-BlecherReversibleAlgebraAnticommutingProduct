-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.HilbertOperators.BlecherNoAnticommutingPair

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro necessity
  apply D5.S3.HilbertOperators.BlecherNoAnticommutingPair.result
  intro A closedUnderMul noncommutative transposeIsometric
  refine necessity 16 A closedUnderMul noncommutative ?_
  refine ⟨16, by decide, (Matrix.transposeLinearEquiv (Fin 16) (Fin 16) ℂ ℂ).toLinearMap,
    ?_, transposeIsometric⟩
  intro x _ y _
  exact Matrix.transpose_mul y x
